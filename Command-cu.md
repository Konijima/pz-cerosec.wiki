# Command cu

`cu` calls another machine over the telephone, or opens the serial line to the radio's TNC.

## Usage

```text
cu telno | cu -l line
```

## Options

| Option | Meaning |
| --- | --- |
| `-l line` | open a serial line (on this machine, the radio) instead of dialling a number |

## Example

<!-- verify: fresh user=root -->
```console
$ cu 555-1234
cu: no phone line
$ cu -l /dev/radio0
cu: /dev/radio0: no such device
```

<!-- verify: skip reason="cu opening a real line or dialling a real number needs a telephone or a radio TNC in the game world; vmrun has neither" -->
```console
$ cu 555-1234
CONNECT 2400
login:
```

A number is written `EXCHANGE-NNNN` (three digits from 200-999, a dash, four digits); anything else is the usage line, not `cu: invalid number`.

## Errors

| Message | When |
| --- | --- |
| `cu: usage: cu telno \| cu -l line` | not one of the two accepted forms |
| `cu: no phone line` | the machine has no telephone at all |
| `BUSY` | every hop this session may still open is spent |
| `BUSY` / `NO DIALTONE` / `NO CARRIER` | the modem's own words for a dial that did not connect |

## Who can run it

Any account. `cu` always asks for a password on the far end, whatever `/etc/hosts.equiv` or `~/.rhosts` say, because a telephone call does not come from a machine anyone here vouched for.

## See Also

- [[Commands Devices and Network]]
- [[Command rlogin]]
- [[Command dev]]
- [[Telephone and Modem]]
- [[Radio and TNC]]

<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSNet.lua:2179-2248; 42/media/lua/shared/CeroSec/OS/CeroSecOSNet.lua:603-609 -->
