# Command last

`last` lists logins on this machine, most recent first.

## Usage

```text
last [name]
```

## Options

None; the one operand is an account name or a line (`ttyp0`), and it filters rather than being a flag.

## Example

<!-- verify: fresh user=root -->
```console
$ last
```

<!-- verify: skip reason="a real login history needs several sessions across time; vmrun's fresh machine has no wtmp yet and this console block only shows the empty case" -->
```console
$ last
root     console                     Tue Jun 15 08:00   still logged in
admin    ttyp0     (gate)            Tue Jun 15 07:40 - 07:55  (00:15)
wtmp begins Tue Jun 15 07:40:00 1993
```

A machine nobody has logged into yet has no `/var/log/wtmp` at all, and `last` says nothing about that: an empty history is not a fault.

## Errors

None of its own; a `/var/log/wtmp` the caller may not read (never true by default, since the file is world-readable) would answer `last: /var/log/wtmp: permission denied`.

## Who can run it

Any account; `/var/log/wtmp` is mode 644.

## See Also

- [[Commands Devices and Network]]
- [[Command who]]
- [[Command rwho]]
- [[Command ruptime]]
- [[Remote Sessions]]

## Not verified yet

The exact column widths of `last` on a machine with several real sessions are not shown here, since vmrun carries no live session list to print.

<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSNet.lua:1745-1798; 42/media/lua/shared/CeroSec/OS/CeroSecOSNet.lua:71-72 -->
