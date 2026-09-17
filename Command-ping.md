# Command ping

`ping` sees whether a machine answers, three packets, a second apart.

## Usage

```text
ping <host|address>
```

## Example

<!-- verify: fresh user=root -->
```console
$ ping localhost
PING localhost (127.0.0.1): 56 data bytes
64 bytes from 127.0.0.1: icmp_seq=0 ttl=255 time=0.4 ms
```

<!-- verify: skip reason="the second and third packets come back a real second apart each, on the clock's own sleep control; one console line here is one Vmrun.exec call and cannot itself wait out a sleep, so the summary this page shows next cannot be replayed" -->
```console
$ ping gate
PING gate (10.4.17.3): 56 data bytes
64 bytes from 10.4.17.3: icmp_seq=0 ttl=255 time=0.4 ms
64 bytes from 10.4.17.3: icmp_seq=1 ttl=255 time=0.4 ms
64 bytes from 10.4.17.3: icmp_seq=2 ttl=255 time=0.4 ms

--- gate ping statistics ---
3 packets transmitted, 3 packets received, 0% packet loss
round-trip min/avg/max = 0.4/0.4/0.4 ms
```

Whether a packet arrives is asked fresh for each of the three, a second apart; the reply above is the first of them, and a machine switched off partway through the wait loses only the packets still to come.

## Errors

| Message | When |
| --- | --- |
| `ping: unknown host <word>` | the name is not in `/etc/hosts` and is not an address |

## Who can run it

Any account.

## See Also

- [[Commands Devices and Network]]
- [[Command arp]]
- [[Command ifconfig]]
- [[Ethernet]]

## Not verified yet

Whether a partly-through `ping` (one packet in, the machine switched off before the third) reads exactly as the manual's own ping page describes it; this page only shows the all-succeed and the no-world cases.

<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSNet.lua:1526-1623 -->
