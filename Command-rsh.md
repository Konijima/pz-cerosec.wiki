# Command rsh

`rsh` runs one command on another machine, over the coax.

## Usage

```text
rsh <host|address> [-l user] <command>...
```

## Example

<!-- verify: fresh user=root -->
```console
$ rsh gate ls
rsh: gate: unknown host
```

<!-- verify: skip reason="rsh runs a command on a second machine; vmrun has no net link" -->
```console
$ cat note.txt | rsh gate mail bob
```

`rsh` carries its own standard input across to the far command, which is what lets a script pipe a file into `mail` on another machine. With nothing piped in, the far command's input is empty from the start, not something it waits on: this machine has no way to hand a keyboard through an `rsh` (that is what `rlogin` is for).

## Errors

| Message | When |
| --- | --- |
| `rsh: usage: rsh <host\|address> [-l user] <command>...` | a wrong shape of arguments |
| `rsh: <host>: unknown host` | the name is not in `/etc/hosts` and is not an address |
| the same connection refusals `rlogin` gives | the far machine cannot be reached |

## Who can run it

Any account; same trust rule as `rlogin`.

## See Also

- [[Commands Devices and Network]]
- [[Command rlogin]]
- [[Command rcp]]
- [[Remote Sessions]]

<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSNet.lua:2100-2153 -->
