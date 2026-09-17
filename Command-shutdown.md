# Command shutdown

`shutdown` switches the machine off, right away or at a time you name. `-h` halts, `-r` reboots; with neither, it halts. `now` and giving no time at all mean the same thing; `+N` puts the order N minutes out and broadcasts it to every screen at the machine (and again a minute before it lands). A pending `+N` order is a real job on the machine: it shows up in `jobs` and `ps`, and `kill` is how you call it off. Two pending orders are allowed at once, the same as on a real BSD.

## Usage

```text
shutdown [-h|-r] now|+N
```

## Options

| Option | Meaning |
|---|---|
| `-h` | halt (the default) |
| `-r` | reboot instead of halting |

## Example

<!-- verify: skip reason="every successful shutdown, +N or immediate, hands back a 'shutdown'/'reboot'/'schedule' control instead of only printed lines; the harness has no machine power state or job queue to diff against" -->
```console
$ shutdown -r +5
The system is going down for reboot in 5 minutes!
$ shutdown now
```

## Errors

| Message | When |
|---|---|
| `shutdown: usage: shutdown [-h|-r] now|+N` | the line is not `shutdown [-h|-r] now`, or `+N` is not a whole number of minutes from 1 to 1440 |
| `shutdown: permission denied` | run by anyone but root |
| `shutdown: too many jobs` | the machine already has as many jobs running as it can hold |

## Who can run it

Root only.

## See Also

- [[Commands System]]
- [[Command halt]]
- [[Command reboot]]
- [[Machines and Power]]

<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSShell.lua:4653-4732 -->
