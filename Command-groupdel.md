# Command groupdel

`groupdel` removes a group. The four groups the machine ships with (`root`, `sudo`, `users`, `wheel`) can never be removed, because `/etc/sudoers` names `wheel` and the other three are load-bearing the same way. A file still owned by a group you delete keeps carrying that name; `ls -l` shows it honestly rather than hiding it.

## Usage

```text
groupdel <name>
```

## Options

None.

## Example

<!-- verify: fresh user=root -->
```console
$ groupadd crew
$ groupdel crew
$ groupdel wheel
groupdel: wheel: cannot remove
$ groupdel crew
groupdel: crew: no such group
```

## Errors

| Message | When |
|---|---|
| `groupdel: usage: groupdel <name>` | not exactly one name given |
| `groupdel: permission denied` | run by anyone but root |
| `groupdel: NAME: cannot remove` | NAME is `root`, `sudo`, `users` or `wheel` |
| `groupdel: NAME: no such group` | no group by that name (this also catches typing a user's name; an account's own primary group has no line to remove) |

## Who can run it

Root only.

## See Also

- [[Commands Users and Groups]]
- [[Command groupadd]]
- [[Command usermod]]
- [[Recipes Users]]

<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSShell.lua:5587-5599; 42/media/lua/shared/CeroSec/OS/CeroSecOS.lua:301-309 -->
