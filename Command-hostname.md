# Command hostname

`hostname` prints the machine's name, or, as root, sets it. The name shows on every prompt of every session on the machine, which is why only root may change it.

## Usage

```text
hostname [name]
```

## Options

None.

## Example

<!-- verify: fresh user=root -->
```console
$ hostname
ksp-wiki-01
$ hostname repair-bay-3
$ hostname
repair-bay-3
```

## Errors

| Message | When |
|---|---|
| `hostname: usage: hostname [name]` | more than one word given |
| `hostname: permission denied` | trying to set the name as anyone but root |
| `hostname: NAME: invalid name` | the name is not 1 to 16 characters of lowercase letters, digits and hyphens, or starts with a hyphen |

## Who can run it

Anybody, to read it; root only, to set it.

## See Also

- [[Commands System]]
- [[Command date]]
- [[Command uptime]]
- [[Machines and Power]]

<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSShell.lua:1189-1196 -->
