# Command df

Reports how much of the machine's disk (and a mounted floppy, if there is one) is used.

## Usage

```text
df
```

## Example

<!-- verify: fresh user=root -->
```console
$ df
Filesystem   Size   Used  Avail  Use%
hda         65536   2796  62740    5%
nodes         512    107    405   21%
```

## See Also

- [[Commands Files]]
- [[Command ls]]
- [[Floppy Disks]]

<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSShell.lua:2101 -->
