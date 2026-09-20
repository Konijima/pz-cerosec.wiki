# Multiplayer and Servers

What actually runs on a server, what two players see when they use the same machine, and what CeroSec's dedicated-server support has and hasn't been proven to do.

## Who's really in charge

The server holds the entire real operating system for every machine: the filesystem, the accounts, the shell, everything a `cat` or an `ls` could show you. A client is a dumb terminal. It never runs any of the OS engine itself; it only sends what you type and draws whatever lines the server sends back. Nothing about the filesystem or the on-screen text is treated as something worth keeping the client's own copy in sync with; only the machine's power state, facing, and whether a disk is in the drive are shared that way.

<!-- src: 42/media/lua/server/CeroSec/SCeroSecSystem.lua:36-99; 42/media/lua/client/CeroSec/CCeroSecSystem.lua:1-7 -->

## Two players, one machine

There is no lock on a terminal. Walking up to a machine someone else is already logged into does not refuse you, and does not start you a session of your own: you simply join as another set of eyes on the exact same screen, live, the same login and the same shell someone else is already running. Up to eight players can watch one machine at once; past that, the oldest watcher is dropped to make room.

The in-game text editor is the one exception, and only a soft one: the first player to open it holds the keyboard, and everyone else watching sees the buffer update but cannot type into it. If that first player walks away or disconnects, editing ownership quietly passes to whoever's still watching, rather than locking the file or ending the session.

<!-- src: 42/media/lua/server/CeroSec/SCeroSecObject.lua:656-763; 42/media/lua/server/CeroSec/SCeroSecSystem.lua:864-1020,1993-2029 -->

## The conversation between client and server

| Client sends | Purpose |
| --- | --- |
| `toggle` | Flip the power switch. |
| `open` / `close` | Open or close a terminal window on a machine. |
| `input` | Answer a prompt (username, password, any interactive line). |
| `exec` | Run a typed shell command. |
| `complete` | Ask for Tab-completion. |
| `histtail` | Ask for your scrollback history. |
| `editbuf` / `editsave` / `editexit` | Work the in-game editor. |
| `interrupt` | Escape / Ctrl-C. |
| `insertfloppy` / `ejectfloppy` | Work the floppy drive. |
| `installmodule` / `uninstallmodule` | Fit or remove a hardware module on a door, window, or switch. |

| Server sends | Purpose |
| --- | --- |
| `opened` / `screen` | The current screen, in full or as an update, to every watcher. |
| `closed` | Tell one window to shut, with a reason (out of reach, machine gone, powered off, session ended, and so on). |
| `history` | Answer to `histtail`. |
| `drive` | Result of a floppy-drive action. |
| `completed` | Answer to a Tab-completion request. |
| `reopened` | Bring a watcher's window back after a reboot. |

<!-- src: 42/media/lua/server/CeroSec/SCeroSecSystem.lua:304-376,1004-1020,1960-2029; 42/media/lua/client/CeroSec/CCeroSecSystem.lua:57-84 -->

## Safehouses and hardware modules

The `SafehouseModules` sandbox option (boolean, default **off**) decides who may fit or remove a hardware module, like a door strike or a window motor, on a fixture that stands inside a safehouse. Off, anyone with the right tool and skill can, the same as always. On, only that safehouse's owner, its members, or a player with admin rights over safehouses may. It has no effect on ordinary looting, only on fitting and removing modules, and it does nothing at all in singleplayer, where safehouses don't exist.

<!-- src: 42/media/sandbox-options.txt:59-83; 42/media/lua/shared/CeroSec/CeroSecModules.lua:1284-1476 -->

## What's saved, and where

Everything persists in the same save file the rest of the map's objects use, `gos_cerosec.bin`: every machine that has ever been switched on, whether its area is currently loaded or not. A machine's filesystem and screen contents are saved this way but never sent to a client as part of keeping machines in sync; the save's own per-save secret (see [[Prefilled Machines]]) is kept the same way and never reaches a client at all.

<!-- src: 42/media/lua/server/CeroSec/SCeroSecSystem.lua:36-99 -->

## Scripts across a server restart

A dedicated server writes every machine's running jobs onto its state every
five seconds, since it has no save event to hook. With the "pause when empty"
server option (`PauseEmpty`) on there is no tick, and so no write, while nobody
is connected: a job book that came back at load therefore stays on the state
until the next write, so a server started and stopped with nobody on it keeps
its running jobs and its `@reboot` daemons. See [[Machines and Power]] for what
is kept and what is dropped.

<!-- src: 42/media/lua/shared/CeroSec/CeroSecDefs.lua:821-829; 42/media/lua/server/CeroSec/SCeroSecJobs.lua:1229-1240,2258-2276 -->

If a job is missing after a restart anyway, turn on the sandbox option
`CeroSec.ServerLog` (see [[Sandbox Options]]): the server console then names,
machine by machine, how many saved jobs came back and why any did not. See
[[Troubleshooting Saves and Mod]].

<!-- src: 42/media/lua/server/CeroSec/SCeroSecJobs.lua:2191-2250; 42/media/lua/shared/CeroSec/CeroSecDefs.lua:41-63 -->

## Not verified yet

Everything above describes what the code does and what it's written to do; the mod's own team has not yet run this on an actual dedicated server. The code itself is written defensively for that case (a cap on how many players can watch one machine, throttling on how fast a window can be reopened), which suggests it was designed with a real multiplayer session in mind, but that is different from having proven it out in one. One specific open question flagged in the code itself: whether split-screen play on one client actually gives each player his own server identity, since nothing in a purely local game ever puts that to the test.

## See Also

- [[Client Server Protocol]]
- [[Hardware Modules]]
- [[Machines and Power]]
