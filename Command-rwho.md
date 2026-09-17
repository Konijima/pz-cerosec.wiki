# Command rwho

`rwho` lists who is logged in on every machine this one can hear.

## Usage

```text
rwho
```

## Example

<!-- verify: fresh user=root -->
```console
$ rwho
```

<!-- verify: skip reason="rwho lists sessions on other machines; vmrun has no net link" -->
```console
$ rwho
bob      gate:console            Jun 15 07:40
```

Sorted by account and then by which line he is sitting on, so two survivors on one machine read as two lines of one block.

## Errors

None; an empty list is nobody logged in anywhere this machine can hear.

## Who can run it

Any account.

## See Also

- [[Commands Devices and Network]]
- [[Command ruptime]]
- [[Command who]]
- [[Remote Sessions]]

## Not verified yet

The exact column widths of `rwho` on a machine with several real sessions are not shown here, since vmrun carries no live session list to print.

<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSNet.lua:1650-1680 -->
