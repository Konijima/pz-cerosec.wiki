# Command dev

`dev` lists the devices this machine can reach, reads one, or writes a value to it.

## Usage

```text
dev [kind|id [value|toggle]|find <id>]
```

## Options

None; the second and third words are not flags, they are a kind or a device id, and a value or `toggle`. `dev find <id>` points that one device out in the world.

## Example

<!-- verify: fresh user=root -->
```console
$ dev
$ dev light0
dev: light0: no such device
$ dev find light0
dev: light0: no such device
```

<!-- verify: skip reason="a working dev entry needs a real device (a light, a door, a sensor) in the game world; vmrun mounts no /dev besides /dev/null" -->
```console
$ dev
light0   light   office        on
door3    door    back door     closed
$ cat /dev/light0
on
$ echo off > /dev/light0
$ dev light0 toggle
light0: on
```

With one word, `dev` lists every device (or every device of one kind, if the word is a kind and not an id). With an id and a value, it writes that value to that one device; with a kind and a value, it writes it to every device of that kind at once. `toggle` reads the device first and writes back its opposite state; a device with no opposite (a smashed window, a sensor) answers `<id>: cannot toggle`.

## Errors

| Message | When |
| --- | --- |
| `dev: <id>: no such device` | no device with that id |
| `dev: <word>: unknown kind` | the word is neither an id nor a kind |
| `<id>: invalid value` | the value written is not one the device accepts |
| `<id>: cannot toggle` | the device has no opposite state |
| `dev: usage: dev [kind\|id [value\|toggle]\|find <id>]` | a wrong shape of arguments |
| `<id>: no power` (or another self-described refusal) | a device that exists but cannot be reached (no power, taken away, its chunk not loaded) |

## Who can run it

Every device is born owned by root, group sudo, mode 660: root or an account in the sudo group. This is a CeroSec Systems addition; no 1993 Unix had a building to work (see [[What Is Not Unix Here]]).

## See Also

- [[Commands Devices and Network]]
- [[Command cu]]
- [[Command mount]]
- [[The dev Directory]]
- [[Controlling Devices]]

<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSDev.lua:104-192; 42/media/lua/shared/CeroSec/OS/CeroSecOSShell.lua:1537-1787 -->
