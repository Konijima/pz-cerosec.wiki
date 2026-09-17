# The Debug Window

A one-screen view of everything the mod is doing: every computer the server
holds, a selected machine's filesystem and `/dev`, the wire, the scheduler,
and the mod's own log. It is a developer's tool, not a player's, and it
never ships open.

## Opening it

A right-click on a computer shows a **CeroSec (dev)** submenu, last on the
menu, holding the three manual volumes and then **Debug window**. It is
there when any of three things is true:

1. `CeroSec.DEV_DEBUG_MENU` is `true` in
   `42/media/lua/shared/CeroSec/CeroSecDefs.lua` (a plain constant, `false`
   in every shipped build, flipped only on a developer's own tree).
2. You started the game with the game's own `-debug` flag (`isDebugEnabled()`
   on `zombie.Lua.LuaManager$GlobalObject`).
3. You are an admin on a multiplayer server, checked by the game's own
   `getAccessLevel()`/`isAccessLevel()` on your character.

<!-- src: 42/media/lua/shared/CeroSec/CeroSecDefs.lua:66-142 -->

The window opens with the right-clicked computer already selected.

## The tabs

`42/media/lua/client/CeroSec/CeroSecDebugUI.lua` builds an
`ISCollapsableWindow` with six tabs:

| tab | what it shows |
| --- | --- |
| **Machines** | every machine the server holds, on or off, loaded chunk or not: position, facing, power, chunk, wire, host, address, phone, callsign, jobs, windows |
| **Files** | the selected machine's whole filesystem, depth first, the way `ls` prints it |
| **Devices** | `/dev` on the selected machine, as the server itself builds it |
| **Network** | five sections in one list: ethernet segments, telephone, radio, live remote sessions, and the last fifty things the wire was asked |
| **Scheduler** | every job on every machine, plus the selected machine's crontab |
| **Log** | the mod's own log lines, filterable to All, Warnings or Errors |

<!-- src: 42/media/lua/client/CeroSec/CeroSecDebugUI.lua:165-198 -->

Files, Devices and Scheduler are the three tabs about **one** machine: a
banner over their list names it, and a combo box in that banner switches
which machine you are looking at without leaving the tab. Machines is the
county, not a machine, and it is where you select one; Log is the client's
own ring and is not about any machine at all.

<!-- src: 42/media/lua/client/CeroSec/CeroSecDebugUI.lua:200-208 -->

The Machines tab shows only **used** machines by default (switched on, or
carrying a disk of their own) because a save an hour old holds a dark,
unused machine for every computer sprite a survivor has merely walked past.
A button under the list toggles **Show all machines** / **Show used only**.
On Files, `/bin` starts folded, since eighty-odd shipped commands are
eighty-odd rows nobody opened the tab to look at; click it to open or close
it. Both tabs also have a filter box that keeps only the rows whose first
cell contains what you type, taken literally and never as a pattern.

It refreshes itself every two seconds while open, and the handler comes off
the moment it closes: a debug window left ticking after it is shut is
exactly what `tests/debug_ui_test.lua` fails on.

<!-- src: 42/media/lua/client/CeroSec/CeroSecDebugUI.lua:1994,1999 -->

## The buttons, and the reset

Under the list: **Turn on**/**Turn off**, **Teleport to it**, **Open
terminal**, **Reset machine**, **Self-test**, **Give diagnostics disk**, and
on the Machines tab a second row for a server admin: giving a root or staff
note, showing accounts in plaintext, clearing a password, logging in as
root, running cron immediately, and forcing an unwired premises to wire
itself. Every button that cannot currently act is greyed, with the reason on
the line under the list, a refusal from the server included.

<!-- src: 42/media/lua/server/CeroSec/SCeroSecDebug.lua:458-479 -->

**Reset machine** is the one act that cannot be undone: it throws away the
selected machine's whole state so its very first power-on can happen again,
which is the only way to retry a prefill that crashed halfway. It needs two
clicks (the first arms it for five seconds), is refused on any machine that
is not off, and leaves a disk in the drive exactly where it was.

<!-- src: 42/media/lua/client/CeroSec/CeroSecDebugUI.lua:72,1611; 42/media/lua/server/CeroSec/SCeroSecDebug.lua:224; 42/media/lua/server/CeroSec/SCeroSecObject.lua:1046-1081 -->

## The self-test

**Self-test** runs `CeroSecSelfTest.runAll` on the selected machine: every
vector of `CeroSecSelfTest.vectors` evaluated on the real Kahlua the game is
running right now, weighed against the answers `lua5.1` gives (generated and
committed as `CeroSecSelfTestVectors.lua`), plus a check of that machine's
own save path. It needs a machine whose chunk is loaded (teleport to it
first if the Machines tab's `chunk` column does not say `here`). The verdict
lands under the list, in the Log tab at warn for any failing line, and in
`console.txt`. See [[Self-Test and Diagnostics]] for what it actually
checks and why there are two Kahlua checks (this one, and the
`selftest.sh` script off the diagnostics floppy that **Give diagnostics
disk** hands you).

<!-- src: 42/media/lua/shared/CeroSec/CeroSecSelfTest.lua:542,781 -->

## Development flags

Two plain booleans in `42/media/lua/shared/CeroSec/CeroSecDefs.lua`:
`CeroSec.DEV_DEBUG_MENU` (this window) and `CeroSec.DEV_MANUAL_MENU` (the
manual volumes on the same submenu, for reading them without finding one in
the world). Both are `false` in every shipped build; a release turns them
off as one of the last steps before publishing, and a grep across
`42/media/lua` checks neither crept back on. See [[Release Process]].

<!-- src: 42/media/lua/shared/CeroSec/CeroSecDefs.lua:66-79 -->

## Not verified yet

The exact key or menu action that puts the game itself into `-debug` mode is
not pinned to a line here; only `CeroSec.debugAllowed()`'s reading of
`isDebugEnabled()` is.

## See Also

- [[Self-Test and Diagnostics]]
- [[Running the Tests]]
- [[Release Process]]
