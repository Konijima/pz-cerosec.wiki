# Command arp

`arp` shows the Ethernet card behind an address, or every one this machine has heard on the wire.

## Usage

```text
arp -a | arp <host|address>
```

## Options

| Option | Meaning |
| --- | --- |
| `-a` | list every address currently on the wire |

## Example

<!-- verify: fresh user=root -->
```console
$ arp -a
$ arp gate
arp: gate: unknown host
```

A machine standing alone (no wire, or nobody else switched on) has an empty `-a` and every name comes back unknown; a name that does resolve but is not answering right now comes back as `NAME (ADDRESS) -- no entry`.

## Errors

| Message | When |
| --- | --- |
| `arp: <host>: unknown host` | the name is not in `/etc/hosts` and is not an address |
| `<word> (<addr>) -- no entry` | a real address nothing on the wire answers to right now |
| `arp: usage: arp -a \| arp <host\|address>` | a wrong number of words |

## Who can run it

Any account.

## See Also

- [[Commands Devices and Network]]
- [[Command ifconfig]]
- [[Command ping]]
- [[Command ruptime]]
- [[Ethernet]]

<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSNet.lua:1362-1523 -->
