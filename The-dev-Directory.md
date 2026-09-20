# The dev Directory

`/dev` is where the building lives on the machine: every door, light,
window and appliance a computer can reach shows up here as one entry.

## When something appears here

A device shows up under `/dev` only if:

1. It is a fixture the machine can physically reach: every room of its own
   building if it stands inside one; if it stands outside any building, a
   bare radius of ten tiles around it, EXCEPT anything that is in a room, or
   on a wall facing a room (that belongs to that room's own building, or to a
   cable, not to open ground); or the far end of a [[cable|Cables and
   Wiring]] somebody ran (30 tiles at most).
2. It has at least one [[hardware module|Hardware Modules]] fitted to it, or
   the `HardwareRequired` sandbox option is off.

<!-- src: 42/media/lua/server/CeroSec/SCeroSecDevices.lua:1534-1576,1511-1523 -->

A base you built with your own hands still has no building, so it keeps its
plain ten-tile radius, same as before.

`/dev` is rebuilt from scratch at the start of every command you run and torn
down again once it answers: nothing about the world is ever saved to disk,
which is why `/dev` on a machine you have just loaded looks exactly like it
did when you saved.

<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSDev.lua:78-89 -->

The one entry that IS on the disk and always there is `/dev/null`, mode 666:
it reads empty and swallows anything written to it, on a machine standing in
the middle of nowhere as much as one in a mall.

<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSDev.lua:253-271 -->

## Naming

Each device's name is its kind plus a number: `light0`, `door3`, `window10`.
The number is worked out once, the first time the machine ever sees that
fixture, from every candidate of that kind sorted by position, and then it is
written into the machine's own memory for good. A fixture that goes away
keeps its number spent: nothing already written into a script ever points at
the wrong door because a light switch was removed.

<!-- src: 42/media/lua/server/CeroSec/SCeroSecDevices.lua:57-64 -->

`dev` and `dev <kind>` list devices sorted by kind, then by that trailing
number, which is why `light10` sorts after `light9` rather than between
`light1` and `light2`.

<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSShell.lua:1525-1532 -->

## Every kind, what it reads, what it takes

"Values" is what `echo <value> > /dev/<id>` or `dev <id> <value>` will
accept; anything else on that device answers `invalid value`. An empty
Values column means the device is read-only by nature, not merely by
permission.

| kind | example id | reads | values it takes | default mode |
| --- | --- | --- | --- | --- |
| light | light0 | `on` / `off` | `on`, `off` | 660 |
| lock | lock0 | `locked`, `unlocked`, `padlock`... (the world's own words) | `lock`, `unlock` | 660 |
| win | win0 | the window's catch: `locked` / `unlocked` | `lock`, `unlock` | 660 |
| door | door0 | `open` / `closed` (and the world's own extra words, e.g. `locked`) | `open`, `close` | 660 |
| window | window0 | the sash: `open` / `closed` | `open`, `close` | 660 |
| curtain | curtain0 | `open` / `closed` | `open`, `close` | 660 |
| stove | stove0 | `on` / `off` | `on`, `off` | 660 |
| washer | washer0 | `on` / `off` | `on`, `off` | 660 |
| gen | gen0 | `on fuel <n> condition <n> connected` (word plus detail) | `on`, `off` | 660 |
| tv | tv0 | `on` / `off`, plus the channel in the detail | `on`, `off`, `channel <1-7 digits>` | 660 |
| rx | rx0 | `on` / `off`, plus the channel in the detail | `on`, `off`, `channel <1-7 digits>` | 660 |
| sensor | sensor0 | whatever the world reports (e.g. `motion`) | (none, read-only) | 440 |
| radio | radio0 | the aerial's own reading | (none, read-only) | 440 |
| floppy | fd0 | drive status; see [[Floppy Disks]] | (none through a redirect; `newfs` opens it directly) | 660 |
| null | null | (always empty) | anything, and discards it | 666 |

<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSDev.lua:132-163,189-192,228-235; 42/media/lua/shared/CeroSec/OS/CeroSecOSDisk.lua:60-77; 42/media/lua/shared/CeroSec/OS/CeroSecOSShell.lua:1575-1591 -->

A `win` node and a `window` node can both exist on the same physical window:
`win` is the magnetic contact reading the catch, `window` is the operator
moving the sash. They are two different kinds because a contact and an
operator are two different jobs.

<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSDev.lua:137-142 -->

A door can also carry both a `door` node and a `lock` node for the same
reason: `door` is what an operator opens and closes, `lock` is the key a
strike turns.

<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSDev.lua:23-26 -->

A double door or a garage door has however many leaves it likes and still
shows up as **one** `door` (and one `lock`): all its leaves move together,
and the number stays the same whether the door is open or shut. See
[[Device Kinds]].

<!-- src: 42/media/lua/server/CeroSec/SCeroSecDevices.lua:319-336,623-644,925-942 -->

A `tv` or `rx` node is a set you switch on and tune, each with its own
Tuner Control; the separate `radio` kind needs no module at all and is the
machine's own read-only ear on a ham radio set's aerial in the room, never
something you switch on. See [[Device Kinds]] for what every kind is and
needs, and for how the `channel` value on a `tv`/`rx` works.

<!-- src: 42/media/lua/shared/CeroSec/CeroSecModules.lua:1050-1068 -->

## Read-only for a second reason

Two different things both come out as mode 440, but for different reasons:

- A **kind** that has no vocabulary at all (`sensor`, `radio`): there is
  nothing a survivor could tell the device that it would act on.
- One particular device marked `ro`: a door or window with only a contact on
  it and nothing that can move it. The kind (`door`, `win`) is a normal,
  writable kind; this one instance just has nothing behind it to carry a
  write out. Root chmodding it to 660 does not help: the write is refused
  in the device's own name, `operation not supported`.

<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSDev.lua:28-34,214-251 -->

## Errors

Every device answers its own name and nothing else:

```text
light0: no power
lock0: no such device
light0: invalid value
```

A refusal about the filesystem rather than the device (removing a node,
say) keeps the filesystem's own grammar instead: `rm: /dev/light0: is a
device`.

<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSDev.lua:90-99 -->

A device the machine remembers but cannot currently reach (dead) is mounted
but never listed, which is why `cat`ing a number you wrote down long ago can
say `no such device` while `ls /dev` shows nothing at that name at all.

<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSDev.lua:73-76 -->

## Not verified yet

The exact wording the world hands back for every possible `door` or `lock`
state (`padlock`, `barricaded`, and so on): the engine only knows the words
its caller gives it, and the full list lives in the world-facing server code
rather than in the engine's own vocabulary table.

## See Also

- [[Hardware Modules]]
- [[Cables and Wiring]]
- [[Device Kinds]]
- [[Controlling Devices]]
- [[Commands Devices and Network]]
