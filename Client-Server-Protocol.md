# Client Server Protocol

One sentence: the packets a terminal window and the server actually exchange, and what each side checks before it acts.

CeroSec rides on the vanilla `CGlobalObjectSystem`/`SGlobalObjectSystem` channel (`require "Map/CGlobalObjectSystem"`), module name `"CeroSec"`, not the engine's generic `Events.OnClientCommand`. <!-- src: 42/media/lua/client/CeroSec/CCeroSecSystem.lua:1;9-13; 42/media/lua/shared/CeroSec/CeroSecDefs.lua:1626 -->

## Client to Server

Sent with `CCeroSecSystem.instance:sendCommand(playerObj, command, args)`, received on the server by `SCeroSecSystem:OnClientCommand(command, playerObj, args)`, which looks the command up in one of two tables. <!-- src: 42/media/lua/server/CeroSec/SCeroSecSystem.lua:3146-3159 -->

`Commands.*` need a computer's coordinates (`args.x/y/z`) and a window token; `PlayerCommands.*` are not about any square.

| Command | Table | Payload | Server-side guard |
|---|---|---|---|
| `open` | Commands | `token` | rate limit (`mayOpen`), reach, machine exists & on |
| `input` | Commands | `text` | reach, on, valid console |
| `exec` | Commands | `line` | reach, on, OS state must validate |
| `histtail` | Commands | (none) | reach, on |
| `complete` | Commands | tab-completion args | reach, on |
| `editbuf` | Commands | editor buffer edit | reach, on, editing this file |
| `editsave` | Commands | (save current edit) | reach, on |
| `editexit` | Commands | (leave editor) | reach, on |
| `interrupt` | Commands | (Ctrl+C) | reach, on |
| `close` | Commands | (none) | reach |
| `toggle` | Commands | (power switch) | reach |
| `insertfloppy` | Commands | floppy item ref | reach, on |
| `ejectfloppy` | Commands | (none) | reach, on |
| `installmodule` | Commands | module type | reach, on |
| `uninstallmodule` | Commands | module slot | reach, on |
| `linkmodule` | Commands | far machine ref | reach, on |
| `unlinkmodule` | Commands | link ref | reach, on |
| `debug` | Commands | debug window request | reach (developer tool) |
| `debugact` | Commands | debug action | reach (developer tool) |
| `phonebook` | PlayerCommands | `rx, ry` (a phone exchange region, not a coordinate) | numeric region only, floored |

<!-- src: 42/media/lua/server/CeroSec/SCeroSecSystem.lua:1250;1317;1422;1587;1620;1747;1803;1973;2027;2147;2153;2257;2395;2415;2466;2483;2553;2586;2742;3104-3119;3130-3145 -->

Every `Commands.*` handler re-derives the machine and re-checks it through `computerFor`/`biosConsoleFor`/`consoleFor`, never trusts what the client claims: "every command re-checks the three things a terminal depends on: the computer exists, the player is next to it, and it is on." <!-- src: 42/media/lua/server/CeroSec/SCeroSecSystem.lua:381-409 -->

### The guards, precisely

- **Distance**: `isAdjacent(playerObj, x, y, z)` -- same z-level, within 1.6 tiles of the square's centre on both axes. Fails closed with a `closed`/`"reach"` reply. <!-- src: 42/media/lua/server/CeroSec/SCeroSecSystem.lua:243-249;385-387 -->
- **On/off**: `luaObject.on` must be true, or the reply is `closed`/`"off"`. <!-- src: 42/media/lua/server/CeroSec/SCeroSecSystem.lua:404-407 -->
- **OS validity**: `luaObject:osState()` must return a state that passes `CeroSecOS.validate`, or the reply is `closed`/`"broken"`. <!-- src: 42/media/lua/server/CeroSec/SCeroSecSystem.lua:432-443 -->
- **Flood/rate limit**: `open` is capped per player per second and per window via `SCeroSecSystem:mayOpen` (an in-memory token-bucket book keyed on `getOnlineID()`), refused silently past the cap -- this guards the packet itself, before a machine is even looked up. <!-- src: 42/media/lua/server/CeroSec/SCeroSecSystem.lua:1891-1918;1973-1976 -->
- **Token match**: a window's every command carries its own token; an answer for a token that no longer matches the live console is dropped by the client (`CeroSecTerminal:isMine`). <!-- src: 42/media/lua/client/CeroSec/CeroSecTerminal.lua:322-325 -->

`installmodule`, `uninstallmodule`, `linkmodule` and `unlinkmodule` also route through `CeroSecModules.fittingRefusal`/`unlinkRefusal`, which check `SandboxVars.CeroSec.SafehouseModules` (safehouse ownership) before anything else: tested against the fixture's own square, and for a door, window or curtain also against the opposite square (`getOppositeSquare()`), since a south or east exterior wall stands on the outside tile. <!-- src: 42/media/lua/server/CeroSec/SCeroSecSystem.lua:1554-1571; 42/media/lua/shared/CeroSec/CeroSecModules.lua:1118-1132;1290-1291 -->

No ownership or safehouse check exists for the other commands in this table: `open`/`input`/`exec`/`histtail`/`complete`/`editbuf`/`editsave`/`editexit`/`interrupt`/`close`/`toggle`/`insertfloppy`/`ejectfloppy`/`debug`/`debugact` are gated only by reach, power, and OS validity, not by who owns the building or the tile.

## Server to Client

Sent with `SCeroSecSystem:reply(playerObj, command, args)`, which on a dedicated server unicasts (`sendServerCommand(playerObj, "CeroSec", command, args)`) and in singleplayer broadcasts on the object channel instead, because `sendServerCommand` is a no-op without a `GameServer`. <!-- src: 42/media/lua/server/CeroSec/SCeroSecSystem.lua:276-294 -->

| Command | Meaning | Who validates |
|---|---|---|
| `opened` | Full screen for a window that just opened | client matches token, then renders |
| `reopened` | Screen for a window regaining focus | same |
| `screen` | An unsolicited screen refresh pushed to a watcher | client matches token |
| `closed` | The window must close; `reason` is `"reach"`, `"gone"`, `"off"`, or `"broken"` | client acts on `reason` |
| `history` | Command history for the shell (`histtail` answer) | client only |
| `completed` | Tab-completion result | client only |
| `debug` | Debug window snapshot | developer tool only |
| `listings` | Phonebook directory entries for a region | client only |
| `device` | World-wide broadcast that a device's state changed (not addressed to any window) | every client, filtered by module name |

<!-- src: 42/media/lua/server/CeroSec/SCeroSecSystem.lua:299;997;1016;1156;2017;2292;2606;3137; 42/media/lua/server/CeroSec/SCeroSecDevices.lua:2013;2029 -->

`device` is the one exception to "addressed to a window": it exists because the engine does not sync a television or radio set's state on its own, so the server pushes it to every client as a broadcast that changes the world rather than a screen. <!-- src: 42/media/lua/client/CeroSec/CCeroSecSystem.lua:71-77 -->

## What Happens In Solo

The same command names and the same server-side handlers run: singleplayer is still a server internally, it is just also the only client. The one difference is the *transport* `reply` picks -- `sendServerCommand` does nothing at all without a `GameServer`, so singleplayer always takes the broadcast branch (`self:sendCommand`), which reaches the single player present exactly as a unicast would on a dedicated server. Both carry the window's token, and the terminal only ever acts on an answer addressed to it. <!-- src: 42/media/lua/server/CeroSec/SCeroSecSystem.lua:276-294; 42/media/lua/client/CCeroSecSystem.lua:58-65 -->

## Not Verified Yet

- The exact shape of the `args` payload for `installmodule`/`linkmodule`/`debugact` (which fields are required vs. optional) was not fully enumerated line by line; a modder relying on these should read the handler body directly in `SCeroSecSystem.lua`.
- Split-screen behaviour beyond the one comment noting "split screen puts several players on a connection" was not traced further.

## See Also

- [[Architecture]]
- [[State and Migrations]]
