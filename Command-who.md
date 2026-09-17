# Command who

`who` lists who is logged in on this machine.

## Usage

```text
who [am i]
```

## Example

<!-- verify: fresh user=root -->
```console
$ who
$ who am i
```

<!-- verify: skip reason="who reads live sessions from the server's own list (env.net.sessions); vmrun keeps no such list, so a fresh machine's own console session never appears" -->
```console
$ who
root     console                Jun 15 08:00
bob      ttyp0     (gate)       Jun 15 08:03
$ who am i
root     console                Jun 15 08:00
```

`who am i` prints only the one line the question was asked on, which is not always the console: asked down an `rlogin` it names the pty and the machine at the far end.

## Errors

| Message | When |
| --- | --- |
| `who: usage: who [am i]` | anything after `who` besides exactly `am i` |

## Who can run it

Any account.

## See Also

- [[Commands Devices and Network]]
- [[Command last]]
- [[Command rwho]]
- [[Remote Sessions]]

## Not verified yet

The exact column widths of `who` on a machine with several real sessions are not shown here, since vmrun carries no live session list to print.

<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSNet.lua:1682-1731 -->
