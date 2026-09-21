# Controlling Devices

Two ways to talk to anything under [[/dev|The dev Directory]]: the plain
Unix way, with `cat` and a redirect, and the `dev` command, which is built
for working the building rather than one file at a time.

## Reading and writing the plain way

```text
cat /dev/light0            -> on
echo off > /dev/light0
echo unlock > /dev/lock1
echo open > /dev/door3
cat /dev/sensor0           -> motion
echo channel 203 > /dev/tv0
```

`cat` prints the device's state. A redirect (`>`) writes to it: leading and
trailing blanks around the value do not matter, `echo on` and `echo "on"`
land the same way. There is no `>>`; a device has no history to append to.

<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSDev.lua:1-16,654-660 -->

## Who may do it

Every device is owned by root and belongs to the `sudo` group, mode 660 by
default: root, and any account in `/etc/passwd`'s `sudo` group (see
[[Commands Users and Groups]]), can read and write it with no `sudo` typed at
all. Anybody else gets nothing. `chmod` moves this the same as it moves a
file's, and a device's mode outlives the command it was set in.

<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSDev.lua:106-116,214-251 -->

A permission refusal reads `<id>: permission denied`, the device's own name
first, the same shape every other refusal on this machine wears.

<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSDev.lua:90-99,646-648,667-669 -->

## The dev command

```text
dev                     list everything the machine can reach
dev <kind>              list one kind only (dev light, dev door...)
dev <id>                read one device (dev light0)
dev <id> <value>        write one device (dev light0 off)
dev <id> toggle         write the opposite of what it reads now
dev <kind> <value>      write every device of that kind at once
dev find <id>           make one device show itself in the world
```
<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSShell.lua:1702-1788 -->

A word after `dev` is a kind if it does not end in a digit, an id if it
does: every id this machine hands out is a kind with a number stuck on the
end, and no kind name ends in one. So `dev lock` lists every lock and
`dev lock9` asks about lock9 specifically.

<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSShell.lua:1534-1540 -->

`dev` with no arguments, or `dev <kind>`, prints a table: id, description,
position (offset from the machine), side, and state, sixty columns wide. It
never runs out of room the way `ls -l /dev` can: the id column here is nine
characters, and `curtain0` fits with room to spare.

<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSShell.lua:1487-1514 -->

### toggle, a whole kind at once, find, and the dial

`dev <id> toggle` writes the opposite of the device's own current STATE, not
of whatever was last written (a locked door "toggles" to `open`, which the
world then refuses in its own words if it really is still locked). A device
with no opposite for its state (a smashed window, a broken stove) answers
`<id>: cannot toggle` rather than guess.

<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSShell.lua:1552-1591,1639-1663 -->

A double door or a garage door is one `door` and one `lock`, so `dev door0
open` moves every leaf of it at once, and `dev lock0 unlock` frees every leaf.
The refusals are a door's own, in the words a hand would meet, one line each:
`door0: barricaded`, `door0: locked` (a locked door refuses `open`; `unlock`
its `lock` first) or `door0: blocked`. Nothing on a double door or a garage
door can be barricaded by hand, so the first one does not come up on them
in practice. `door0: blocked` is also what a garage door, a double door or a gate
answers when a car is in its way, a car somebody is driving included, as the
hand's own switch would refuse it.

<!-- src: 42/media/lua/server/CeroSec/SCeroSecDevices.lua:2270-2300,2617-2650; 42/media/lua/shared/CeroSec/CeroSecManualProgrammer.lua:2438-2447; docs/DEVICES.md:866-871 -->

`dev window close` shuts every window the machine can reach, one line per
device, in the same order `dev window` lists them. It is a loop over the
exact same single-device gate `dev window0 close` goes through: the mode,
the vocabulary and the refusal are all asked per device, and a broadcast is
not a way past any of them. Any refusal in the set fails the whole command,
the way `cat a nosuch b` fails; an empty set is no lines and no failure.

<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSShell.lua:1593-1700 -->

`dev find <id>` makes one device show itself in the world for a few seconds:
a light blinks, a door or window is drawn round. It asks read permission,
except a light, which asks write permission, since making it blink really
does switch it. There is no `dev find` on a whole kind: pointing at every
light at once points at nothing.

<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSDev.lua:716-747; 42/media/lua/shared/CeroSec/OS/CeroSecOSShell.lua:1719-1748 -->

A television or radio's channel is set with two words joined into one
value, name then number: `dev tv0 channel 203`, or `echo channel 203 >
/dev/tv0`. A bad fourth word on the `dev` line is a typing mistake (the
usage line); the same text through a redirect has no fourth word to
separate, so it is one bad value and answers `invalid value` instead.

<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSDev.lua:165-213; 42/media/lua/shared/CeroSec/OS/CeroSecOSShell.lua:1749-1784 -->

## Common errors, verbatim

<!-- verify: fresh user=root -->
```console
$ dev
```

A bare machine with nothing wired to it: no output, nothing to list.

<!-- verify: continue -->
```console
$ ls /dev
null
```

Only `/dev/null` is ever on the disk; the rest would be the building, and
this machine is not standing near one the harness can build.

<!-- verify: continue -->
```console
$ cat /dev/light0
cat: /dev/light0: no such file
```

No device by that name is mounted, so the filesystem answers, not the
device.

<!-- verify: continue -->
```console
$ dev nosuchkind
dev: nosuchkind: unknown kind
```

<!-- verify: continue -->
```console
$ dev find light0
dev: light0: no such device
```

<!-- verify: continue -->
```console
$ dev a b c d e
dev: usage: dev [kind|id [value|toggle]|find <id>]
```

Five words is one past what `dev` ever takes.

A `permission denied`, `invalid value`, `no power` or `operation not
supported` refusal needs a real world device (a light switch, a door with
only a contact fitted) in a real building; this wiki's harness has no world
to build one in, so those exact refusals are quoted from the source in
[[The dev Directory]] and above rather than replayed here.

A street lamppost with a relay wired to it answers `dev lightN on` and `off`
the same way a light switch inside a house does, as long as the electrical
grid is up. `no power` from that lamppost means no current reaches it:
the grid is down and no generator covers it.

<!-- src: 42/media/lua/server/CeroSec/SCeroSecDevices.lua:2209-2225,2253-2266 -->

## See Also

- [[The dev Directory]]
- [[Hardware Modules]]
- [[Commands Devices and Network]]
- [[Recipes Devices]]
