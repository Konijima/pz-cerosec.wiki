# Sandbox Options

The four settings CeroSec adds to the sandbox screen, and what each one
actually changes in the running game.

All four live under the sandbox page **CeroSec**.
The name a player reads on that screen is `Sandbox_CeroSec_<name>`, translated in
`Translate/EN/Sandbox.json`.

<!-- src: 42/media/sandbox-options.txt:24,48,77,101; 42/media/sandbox-options.txt:3-16 -->

## Hardware modules required

**`CeroSec.HardwareRequired`**, boolean, default **on**.

<!-- src: 42/media/sandbox-options.txt:18-30 -->

- **On** (the default): a computer only reaches a door, window, lock or
  light that somebody has physically fitted a CeroSec module to (a
  magnetic contact, a relay, an electric strike, or a door operator), and
  the right-click **CeroSec: <thing>** submenu that installs and removes
  those modules is offered on doors, windows and light switches. <!-- src: 42/media/lua/shared/CeroSec/CeroSecModules.lua:526,655-658; 42/media/lua/client/CeroSec/CeroSecModuleMenu.lua:28-30 -->
- **Off**: every door, window, lock and light in the building is already
  in `/dev`, wired or not, and the hardware submenu does not appear at
  all: fitting a module to a device that already works would buy nothing. <!-- src: 42/media/lua/client/CeroSec/CeroSecModuleMenu.lua:28-30 -->

It **fails closed**: `CeroSecModules.required()` treats anything that is
not the literal value `false` as "required", so a sandbox group that
failed to load or a save from before this option existed both come up
requiring hardware, not the other way around.

<!-- src: 42/media/lua/shared/CeroSec/CeroSecModules.lua:650-658 -->

## Prefilled machines

**`CeroSec.PrefilledMachines`**, boolean, default **on**.

<!-- src: 42/media/sandbox-options.txt:32-54 -->

- **On** (the default): the first time a computer nobody has switched on
  before is turned on, the server fills it with somebody's accounts, files,
  a motd, a week of login history, and sometimes a password lying around
  the building; a floppy taken off a shelf sometimes has a program and a
  README on it. <!-- src: 42/media/lua/server/CeroSec/SCeroSecObject.lua:813-874 -->
  This is read by both the machines themselves (at first power-on) and by
  the paper notes CeroSec scatters through the world, off the same check. <!-- src: 42/media/lua/shared/CeroSec/CeroSecContent.lua:76-85 -->
- **Off**: a computer nobody has been to yet comes up bare: the two
  factory accounts, `root` and `admin`, both with an empty password, and
  an otherwise empty disk. <!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSUsers.lua:487-496 -->

It changes a world in **one direction only**: a machine somebody has
already switched on is that somebody's and this option never touches it
again, because the fill happens at first power-on and nowhere else.
It fails **open** (missing or unloaded sandbox data still gives a prefilled
world), the opposite failure direction from `HardwareRequired`, because
this option's declared default is `true`.

<!-- src: 42/media/lua/server/CeroSec/SCeroSecObject.lua:966-972; 42/media/lua/shared/CeroSec/CeroSecContent.lua:70-85 -->

## Safehouse modules

**`CeroSec.SafehouseModules`**, boolean, default **off**.

<!-- src: 42/media/sandbox-options.txt:56-83 -->

- **Off** (the default): anybody with the right item, tool and skill may
  fit or remove a module on any fixture, including one standing inside
  somebody else's safehouse. This is the world as it was before the
  option existed.
- **On**: a fixture standing inside a safehouse only accepts a module from
  people that safehouse allows in, the same people vanilla's own
  `CanGoInsideSafehouses` capability covers: the owner, the safehouse's
  members, and an admin. <!-- src: 42/media/lua/shared/CeroSec/CeroSecModules.lua:1243-1274,1285-1298 -->

It has **no effect in single player**, because there are no safehouses
there to stand a fixture inside.
It also does not touch vanilla's own looting rule for a safehouse:
fitting or removing a module takes nothing out of a container and carries
nothing out of the building, so this sandbox option is the only gate
either way.
Unlike `HardwareRequired`, this one **fails open**: a sandbox group that failed
to load leaves the gate off, because a new option's failure must never be
the reason nobody can touch his own hardware.

<!-- src: 42/media/lua/shared/CeroSec/CeroSecModules.lua:1254-1274; 42/media/lua/shared/CeroSec/CeroSecModules.lua:1255-1258; 42/media/lua/shared/CeroSec/CeroSecModules.lua:1287-1298 -->

## Log the mod to the server console

**`CeroSec.ServerLog`**, boolean, default **off**.

<!-- src: 42/media/sandbox-options.txt:85-107 -->

- **Off** (the default): the mod keeps the lines it says about itself in a
  short list in memory (the last 200) and prints none of them. A dedicated
  server loses that list at every restart, so a server owner who has to find
  out why something went wrong has nothing to read.
- **On**: every one of those lines is also printed to the game's console (the
  server console on a dedicated server), each as `CeroSec: <line>`. In a quiet
  world that is little: every saved job that was dropped or refused when the
  world loaded, how many of each machine's saved jobs came back, a saved book
  ignored because its machine was off, and every machine switched off for
  lack of power. It is safe to leave on while you hunt a bug, and turning it
  off changes nothing else.

<!-- src: 42/media/lua/shared/CeroSec/CeroSecDefs.lua:35-63; 42/media/lua/server/CeroSec/SCeroSecJobs.lua:2191-2250; 42/media/lua/server/CeroSec/SCeroSecObject.lua:406-411 -->

It is read each time a line is written, so changing it takes effect at once.
Only the literal value `true` turns it on: a sandbox group that failed to
load, a missing key or anything else leaves it off, so it **fails off**, the
same as its default. What the lines mean, for a job that is missing after a
restart, is on [[Troubleshooting Saves and Mod]].

<!-- src: 42/media/lua/shared/CeroSec/CeroSecDefs.lua:41-53; 42/media/sandbox-options.txt:96-99 -->

## Summary

| Option | Default | Fails |
| --- | --- | --- |
| `HardwareRequired` | on | closed (missing data = required) |
| `PrefilledMachines` | on | open (missing data = prefilled) |
| `SafehouseModules` | off | open (missing data = ungated) |
| `ServerLog` | off | off (only `true` turns it on) |

## See Also
- [[Your First Computer]]
- [[Hardware Modules]]
- [[Prefilled Machines]]
- [[Troubleshooting Saves and Mod]]
