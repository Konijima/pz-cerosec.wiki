# Troubleshooting: Devices and Network

Symptom, cause, what to do, for missing devices and phone problems. See [[Troubleshooting]] for the full symptom index.

## A device is missing from `/dev`

**Cause:** `/dev` is rebuilt each time by walking the building the computer
stands in, or, if it is not in a building, a ten-tile radius around it that
skips anything already inside a room or on a wall facing one; a device is
missing when:

- the machine's own area is not currently loaded; <!-- src: 42/media/lua/server/CeroSec/SCeroSecDevices.lua:1437 -->
- the machine stands outside, near a building, and the device is inside that
  building or on one of its room-facing walls: proximity alone no longer
  reaches it, only being inside the same building or a cable does; <!-- src: 42/media/lua/server/CeroSec/SCeroSecDevices.lua:1400-1412 -->
- the fixture has no cable run to it, or the run is broken partway; <!-- src: 42/media/lua/server/CeroSec/SCeroSecDevices.lua:1316-1341 -->
- the fixture's hardware module came off, leaving the cable but not the
  device behind it; <!-- src: 42/media/lua/server/CeroSec/SCeroSecDevices.lua:1337-1341 -->
- or a machine already has four cables and a fifth was run to it, which has
  no effect (`LINKS_MAX = 4`, see `docs/DEVICES.md`).

The sandbox option **Hardware Required** changes what counts as "found" at
all: on (the default), only wired, modded fixtures show up; off, every door,
window, lock and light in the building shows up unwired. Flipping that
option on an existing world makes devices appear or disappear with no other
change, which looks exactly like a bug.

**What to do:** check the cable run and the module are both actually in
place, and check that sandbox option if devices vanished after a settings
change. See [[Controlling Devices]] and [[Sandbox Options]].

## `gen0` disappeared after updating

**Cause:** a save made before 0.5.0 could list a generator on `/dev` by
proximity, the same way a lamppost or a door did. That proximity listing is
gone: a generator is cable-only now, in the building or out of it, so a
`gen0` a save already had goes quiet the moment this build loads, with no
cable ever having been run to it.

<!-- src: 42/media/lua/server/CeroSec/SCeroSecDevices.lua:643-648 -->

**What to do:** cable it once, fit a Generator Switch if it does not have
one yet and run "Link to computer". The number itself was never lost: it
comes back as `gen0` the moment the cable is run, not a fresh number, because
the save's own record of that generator is kept by what it is and where it
stands, not by whether the last walk happened to find it. See
[[Cables and Wiring]].

<!-- src: 42/media/lua/server/CeroSec/SCeroSecDevices.lua:60-66 -->


## Right-clicking a door (or other fixture) shows no CeroSec entry

**Cause:** the entry only appears when there is something to do. Nothing is
wrong; one of these is true:

- you are not carrying any hardware module that fits this kind of fixture,
  and none is fitted to it yet;
- you are carrying one (or one is already fitted) but your Electricity skill
  is too low for it, and nothing else on the fixture is doable either;
- the world's **Hardware Required** sandbox option is off, in which case the
  fixture is already on `/dev` for free and this mod has nothing left to add
  a menu entry for.

<!-- src: 42/media/lua/client/CeroSec/CeroSecModuleMenu.lua:380-402; 42/media/lua/shared/CeroSec/CeroSecModules.lua:433-434 -->

**What to do:** check what you are carrying and your Electricity level, or
check that sandbox option. A fixture that still has a cable on it after
losing its module keeps its entry regardless, offering "Unlink loose cable".
See [[Hardware Modules]].

## The phone gives no dial tone, or says busy

**Cause:** the exact word printed is decided by whichever end of the call
answers, using the modem's own vocabulary:

<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSNet.lua:1947-1952 -->

| You see | Meaning |
| --- | --- |
| `NO DIALTONE` | Nothing answered the local line at all |
| `BUSY` | The other end (or a chain already at its hop limit) is occupied |
| `NO CARRIER` | The call dropped or never completed |
| `cu: no phone line` | This machine has no telephone line fitted |

<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSNet.lua:1998;2192-2201;2214-2224 -->

**What to do:** confirm both machines have a phone line fitted and are
switched on; a chain of calls (`cu`/`rlogin` through more than one hop) has
its own limit and answers `BUSY` past it. See [[Telephone and Modem]].


## Not verified yet

- The exact real-world (in-fiction) circumstances that leave a fixture's
  hardware module missing, beyond "it came off"; this wiki states the
  code's own behaviour, not how a module gets removed in play.

## See Also
- [[Troubleshooting]]
- [[The dev Directory]]
- [[Telephone and Modem]]
