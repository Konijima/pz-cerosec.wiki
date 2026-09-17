# Command ifconfig

`ifconfig` shows this machine's two network interfaces.

## Usage

```text
ifconfig [-a|<interface>]
```

## Options

| Option | Meaning |
| --- | --- |
| `-a` | list both interfaces (the same as no argument) |

## Example

<!-- verify: fresh user=root -->
```console
$ ifconfig
eth0: flags=2<BROADCAST>
lo0: flags=8<LOOPBACK>
      inet 127.0.0.1 netmask 0xff000000
$ ifconfig eth0
eth0: flags=2<BROADCAST>
$ ifconfig bogus0
ifconfig: interface bogus0 does not exist
```

A machine standing outside any building has no Ethernet address, so `eth0` prints its flags alone, with no `inet` line; a machine inside one prints its address and netmask too. Neither interface can be reconfigured: the address is derived from where the computer stands, and there is no `-s` or `-m` on this rung.

## Errors

| Message | When |
| --- | --- |
| `ifconfig: interface <name> does not exist` | anything that is not `eth0` or `lo0` |

## Who can run it

Any account.

## See Also

- [[Commands Devices and Network]]
- [[Command arp]]
- [[Command ping]]
- [[Ethernet]]

<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSNet.lua:1325-1358 -->
