# Command groupadd

`groupadd` makes a new group. Only root may run it.

## Usage

```text
groupadd <name>
```

## Options

None.

## Example

<!-- verify: fresh user=root -->
```console
$ groupadd crew
$ groupadd crew
groupadd: crew: already exists
```

## Errors

| Message | When |
|---|---|
| `groupadd: usage: groupadd <name>` | not exactly one name given |
| `groupadd: permission denied` | run by anyone but root |
| `groupadd: NAME: invalid name` | the name is not a valid group name |
| `groupadd: NAME: already exists` | a group by that name is already there |

## Who can run it

Root only.

## See Also

- [[Commands Users and Groups]]
- [[Command groupdel]]
- [[Command usermod]]
- [[Recipes Users]]

<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSShell.lua:5571-5580 -->
