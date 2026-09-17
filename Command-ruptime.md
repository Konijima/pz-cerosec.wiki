# Command ruptime

`ruptime` lists the machines this one can hear on the wire, and how long each has been up.

## Usage

```text
ruptime
```

## Example

<!-- verify: fresh user=root -->
```console
$ ruptime
```

<!-- verify: skip reason="ruptime lists other machines on the coax; vmrun has no net link and so no peers to report" -->
```console
$ ruptime
gate            up  2+03:14,  1 user,  load 0.10
```

A machine that is off is a machine nothing on the wire has heard from, and it is simply not listed, the way `rwho` is not listed either: there is no daemon here keeping stale reports the way a real `rwhod` would.

## Errors

None; an empty list is a wire with nobody else switched on.

## Who can run it

Any account.

## See Also

- [[Commands Devices and Network]]
- [[Command rwho]]
- [[Command who]]
- [[Ethernet]]

<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSNet.lua:1624-1648 -->
