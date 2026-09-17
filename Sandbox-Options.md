# Sandbox Options

The three settings CeroSec adds to the sandbox screen, and what each one
actually changes in the running game.

All three live under the sandbox page **CeroSec**
<!-- src: 42/media/sandbox-options.txt:24,52,80 -->. The name a player reads
on that screen is `Sandbox_CeroSec_<name>`, translated in
`Translate/EN/Sandbox.json`
<!-- src: 42/media/sandbox-options.txt:16 -->.

## Hardware modules required

**`CeroSec.HardwareRequired`**, boolean, default **on**
<!-- src: 42/media/sandbox-options.txt:26-31 -->.

- **On** (the default): a computer only reaches a door, window, lock or
  light that somebody has physically fitted a CeroSec module to (a
  magnetic contact, a relay, an electric strike, or a door operator), and
  the right-click **CeroSec hardware** submenu that installs and removes
  those modules is offered on doors, windows and light switches
  <!-- src: 42/media/lua/shared/CeroSec/CeroSecModules.lua:434,563-566; 42/media/lua/client/CeroSec/CeroSecModuleMenu.lua:20-22 -->.
- **Off**: every door, window, lock and light in the building is already
  in `/dev`, wired or not, and the hardware submenu does not appear at
  all: fitting a module to a device that already works would buy nothing
  <!-- src: 42/media/lua/client/CeroSec/CeroSecModuleMenu.lua:20-22 -->.

It **fails closed**: `CeroSecModules.required()` treats anything that is
not the literal value `false` as "required", so a sandbox group that
failed to load or a save from before this option existed both come up
requiring hardware, not the other way around
<!-- src: 42/media/lua/shared/CeroSec/CeroSecModules.lua:558-566 -->.

## Prefilled machines

**`CeroSec.PrefilledMachines`**, boolean, default **on**
<!-- src: 42/media/sandbox-options.txt:33-48 -->.

- **On** (the default): the first time a computer nobody has switched on
  before is turned on, the server fills it with somebody's accounts, files,
  a motd, a week of login history, and sometimes a password lying around
  the building; a floppy taken off a shelf sometimes has a program and a
  README on it
  <!-- src: 42/media/lua/server/CeroSec/SCeroSecObject.lua:924,946-952 -->.
  This is read by both the machines themselves (at first power-on) and by
  the paper notes CeroSec scatters through the world, off the same check
  <!-- src: 42/media/lua/shared/CeroSec/CeroSecContent.lua:76-85 -->.
- **Off**: a computer nobody has been to yet comes up bare: the two
  factory accounts, `root` and `admin`, both with an empty password, and
  an otherwise empty disk
  <!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSUsers.lua:487-496 -->.

It changes a world in **one direction only**: a machine somebody has
already switched on is that somebody's and this option never touches it
again, because the fill happens at first power-on and nowhere else
<!-- src: 42/media/lua/server/CeroSec/SCeroSecObject.lua:946-952 -->. It
fails **open** (missing or unloaded sandbox data still gives a prefilled
world), the opposite failure direction from `HardwareRequired`, because
this option's declared default is `true`
<!-- src: 42/media/lua/shared/CeroSec/CeroSecContent.lua:70-85 -->.

## Safehouse modules

**`CeroSec.SafehouseModules`**, boolean, default **off**
<!-- src: 42/media/sandbox-options.txt:59-79 -->.

- **Off** (the default): anybody with the right item, tool and skill may
  fit or remove a module on any fixture, including one standing inside
  somebody else's safehouse. This is the world as it was before the
  option existed.
- **On**: a fixture standing inside a safehouse only accepts a module from
  people that safehouse allows in, the same people vanilla's own
  `CanGoInsideSafehouses` capability covers: the owner, the safehouse's
  members, and an admin
  <!-- src: 42/media/lua/shared/CeroSec/CeroSecModules.lua:1046-1077,1088-1101 -->.

It has **no effect in single player**, because there are no safehouses
there to stand a fixture inside
<!-- src: 42/media/lua/shared/CeroSec/CeroSecModules.lua:1057-1077 -->.
It also does not touch vanilla's own looting rule for a safehouse:
fitting or removing a module takes nothing out of a container and carries
nothing out of the building, so this sandbox option is the only gate
either way
<!-- src: 42/media/lua/shared/CeroSec/CeroSecModules.lua:1058-1061 -->.
Unlike the other two, this one **fails open**: a sandbox group that failed
to load leaves the gate off, because a new option's failure must never be
the reason nobody can touch his own hardware
<!-- src: 42/media/lua/shared/CeroSec/CeroSecModules.lua:1090-1101 -->.

## Summary

| Option | Default | Fails |
| --- | --- | --- |
| `HardwareRequired` | on | closed (missing data = required) |
| `PrefilledMachines` | on | open (missing data = prefilled) |
| `SafehouseModules` | off | open (missing data = ungated) |

## See Also
- [[Your First Computer]]
- [[Hardware Modules]]
- [[Prefilled Machines]]
