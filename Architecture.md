# Architecture

One sentence: how the three layers of CeroSec fit together, and where to make a given kind of change.

## The Three Layers

CeroSec is Lua files under `media/lua/{shared,client,server}/CeroSec/`, loaded by the game itself, alphabetically, with no `require`.

| Layer | Runs on | Allowed to touch |
|---|---|---|
| `shared/CeroSec/OS/*` | Both, but only ever called from server code | Nothing but its own tables. No game API, no `os`/`io`, no `require`, no coroutines, no metatables |
| `shared/CeroSec/*` (outside `OS/`) | Both | Definitions, manuals, content generation: read by both sides, changed by neither at runtime |
| `client/CeroSec/*` | Client only | The terminal window, menus, sprites, sound: never the filesystem or accounts directly |
| `server/CeroSec/*` | Server (or the singleplayer host, which is also a server) | `IsoObject`, `GlobalObject`, players, squares; the only layer allowed to call into the OS engine |

<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOS.lua:1-13 -->

## The Engine Touches No Game API

`shared/CeroSec/OS/` (`CeroSecOS`, `CeroSecOSVM`, `CeroSecOSShell`, `CeroSecOSFS`, `CeroSecOSUsers`, `CeroSecOSCron`, `CeroSecOSDisk`, `CeroSecOSSystem`, `CeroSecOSState`, `CeroSecOSNet`, `CeroSecOSRadio`, `CeroSecOSDev`, `CeroSecOSPath`, `CeroSecOSComplete`) is the simulated Unix: the shell, the filesystem, users, cron, the disk. It is pure Lua on plain tables.

Proof: none of these 15 files contain `require(`, and none reference `getPlayer`, `IsoObject`, `getSpecificPlayer`, `getCore()` or `ZombRand`. The header of `CeroSecOS.lua` states the rule directly: "no game API, no os/io/require, no coroutines, no metatables." <!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOS.lua:9-12 -->

This is why the engine can be driven outside the game entirely: `_verify/vmrun.lua` on this wiki, and the mod's own `tests/os_test.lua`, load these files under plain `lua5.1` and call `CeroSecOS.exec` on a bare table, no `ProjectZomboid.jar` involved.

## Where State Lives

Every machine's state is one plain table (filesystem tree, `/etc/passwd`, sessions, floppy drive) stored as `self.os` on the server-side `SCeroSecObject`, which is saved to disk as the `os` key of the `IsoObject`'s modData (`isoObject:getModData()`), listed in `CeroSec.OBJECT_SAVE_KEYS`. <!-- src: server/CeroSec/SCeroSecObject.lua:432-434; shared/CeroSec/CeroSecDefs.lua:235 -->

The client never receives it: `CeroSec.SYSTEM_SAVE_KEYS`/the object's network keys deliberately leave `os` and `console` out, so the client only ever sees the lines the server answers with, never the filesystem itself. <!-- src: server/CeroSec/SCeroSecSystem.lua:88-93 -->

See [[State and Migrations]] for what is inside that table.

## A Keystroke to the Screen

1. Player types in the terminal's input box; every change fires `CeroSecTerminal:onKeystroke` (a sound and typing-indicator only, nothing sent yet; the sound is also played for the players standing near, at most one click in a fifth of a second sent to them). <!-- src: 42/media/lua/client/CeroSec/CeroSecTerminal.lua:284;725 -->
2. Player presses Enter: `CeroSecTerminal:onCommandEntered` reads the line and, in shell mode, calls `self:send("exec", { line = text })`. <!-- src: 42/media/lua/client/CeroSec/CeroSecTerminal.lua:280;856-884 -->
3. `CeroSecTerminal:send` hands it to `CCeroSecSystem.instance:sendCommand(self.playerObj, command, args)`, the vanilla `CGlobalObjectSystem` method that packages and ships the packet. <!-- src: 42/media/lua/client/CeroSec/CeroSecTerminal.lua:314-317 -->
4. The engine calls `SCeroSecSystem:OnClientCommand` on the server, which looks `"exec"` up in its `Commands` table and dispatches to `Commands.exec`. <!-- src: 42/media/lua/server/CeroSec/SCeroSecSystem.lua:3146-3159;2153 -->
5. `Commands.exec` re-checks the player is next to the machine and it is on (`consoleFor`/`targetFor`), then hands the typed line to the pure Lua shell engine (`CeroSecOS` in `shared/CeroSec/OS/`) -- the only step that ever touches the filesystem. <!-- src: 42/media/lua/server/CeroSec/SCeroSecSystem.lua:2153-2172 -->
6. The server builds the new screen (`self:screenArgs`) and answers with `self:reply(playerObj, "opened"/"screen"/..., args)`, which on a dedicated server unicasts with `sendServerCommand` and in singleplayer broadcasts on the object channel instead (see [[Client Server Protocol]]). <!-- src: 42/media/lua/server/CeroSec/SCeroSecSystem.lua:280-294 -->
7. The client's `Events.OnServerCommand` handler forwards the packet to `CeroSecTerminal.onServerAnswer`, which finds the matching window and calls `CeroSecTerminal:showScreen(args)`. <!-- src: 42/media/lua/client/CeroSec/CCeroSecSystem.lua:78-84; 42/media/lua/client/CeroSec/CeroSecTerminal.lua:1645 -->
8. `showScreen` sets `self.lines`/`self.prompt` from the packet, and `CeroSecTerminal:render()` draws those lines to the window every frame. <!-- src: 42/media/lua/client/CeroSec/CeroSecTerminal.lua:468-501;1409 -->

## I Want To Change X

| I want to... | Look at |
|---|---|
| Add a shell command | `commands.<name> = function(state, session, args, env)` in `shared/CeroSec/OS/CeroSecOSShell.lua` |
| Add a hardware/device module (e.g. a new peripheral) | `shared/CeroSec/CeroSecModules.lua` (`CeroSecModules.MIGRATIONS`, module data shape) |
| Add a device driver under `/dev` | `shared/CeroSec/OS/CeroSecOSDev.lua` |
| Add a machine profile / prefilled content | `shared/CeroSec/CeroSecContent.lua` (`CeroSecContent.NAMES`, `.WORDS`, the deterministic `derive`/`pick` helpers) |
| Add a page to an in-game manual | `shared/CeroSec/CeroSecManualUser.lua`, `CeroSecManualAdmin.lua` or `CeroSecManualProgrammer.lua` |
| Add a sandbox option | `42/media/sandbox-options.txt`, plus its label in `shared/Translate/EN/Sandbox.json` (and `FR/Sandbox.json`) |
| Add a UI translation string | `shared/Translate/EN/*.json`, mirrored in `shared/Translate/FR/*.json` |
| Add a right-click menu action | `client/CeroSec/CeroSecContextMenu.lua` (`context:addOption(...)`) |
| Add a client→server or server→client command | See the tables in [[Client Server Protocol]]; register in `Commands`/`PlayerCommands` (`server/CeroSec/SCeroSecSystem.lua`) and send from `client/CeroSec/*` |
| Add a cron/at behaviour | `shared/CeroSec/OS/CeroSecOSCron.lua` |
| Change what a fresh machine ships with in `/bin` or `/etc` | `CeroSecOS.fillBin`/`newState` in `shared/CeroSec/OS/CeroSecOSState.lua`, and bump `SYSTEM_VERSION` (see [[State and Migrations]]) |
| Change the shape of saved state | Add a step to `CeroSecOS.MIGRATIONS` in `CeroSecOSState.lua` and bump `STATE_VERSION` |
| Add radio/TNC behaviour | `shared/CeroSec/OS/CeroSecOSRadio.lua` |
| Add a floppy/loot spawn | `server/CeroSec/CeroSecFloppyLoot.lua` |

<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSShell.lua:1098;1152;1172; 42/media/lua/shared/CeroSec/CeroSecModules.lua:66;136;149; 42/media/lua/shared/CeroSec/CeroSecContent.lua:60;79;198;270; 42/media/sandbox-options.txt; 42/media/lua/shared/Translate/EN; 42/media/lua/client/CeroSec/CeroSecContextMenu.lua:422-424; 42/media/lua/server/CeroSec/SCeroSecSystem.lua -->

## Not Verified Yet

- Whether module registration for a brand-new hardware type needs anything beyond `CeroSecModules.lua` (e.g. a sprite entry, an item definition) was not traced end to end for this page; a modder adding real hardware should also check `client/CeroSec/CCeroSecDevices.lua` and `server/CeroSec/SCeroSecDevices.lua`.

## See Also

- [[State and Migrations]]
- [[Client Server Protocol]]
