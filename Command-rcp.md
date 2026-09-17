# Command rcp

`rcp` copies a file to or from another machine.

## Usage

```text
rcp <src> <dst>, one is <host|address>:<path>
```

## Example

<!-- verify: fresh user=root -->
```console
$ rcp gate:/tmp/a /tmp/b
rcp: gate: unknown host
```

<!-- verify: skip reason="rcp needs a second machine on the coax to copy with; vmrun has no net link" -->
```console
$ rcp notes.txt gate:/tmp/notes.txt
$ rcp gate:/home/admin/report.txt ./report.txt
```

Exactly one side of the line is remote. `rcp file1 file2` (both local) and `rcp gate:a other:b` (both remote) are both refused as the usage line: the first is what `cp` is for, and the second would need a third connection this machine does not make.

## Errors

| Message | When |
| --- | --- |
| `rcp: usage: rcp <src> <dst>, one is <host\|address>:<path>` | neither or both sides are remote |
| `rcp: <host>: unknown host` | the name is not in `/etc/hosts` and is not an address |
| `rcp: connect: Connection refused` / `rcp: <host>: Host is down` / `rcp: <host>: No route to host` | the far machine refuses the connection |
| a refusal signed with the file's own name | anything that goes wrong once the wire is open |

## Who can run it

Any account; the far machine's trust files decide whether the copy is accepted.

## See Also

- [[Commands Devices and Network]]
- [[Command rlogin]]
- [[Command rsh]]
- [[Remote Sessions]]

<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSNet.lua:2251-2330 -->
