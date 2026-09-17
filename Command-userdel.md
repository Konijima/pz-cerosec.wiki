# Command userdel

`userdel` removes an account: the `/etc/passwd` line, its `/etc/sudoers` line if it has one, and its membership in every group. Root cannot be removed, and neither can an account that is logged in right now. Without `-r` the home directory is left exactly where it is, now owned by a name the machine no longer knows.

## Usage

```text
userdel [-r] login
```

## Options

| Option | Meaning |
|---|---|
| `-r` | also removes the account's home directory |

## Example

<!-- verify: fresh user=root -->
```console
$ useradd bob
useradd: bob: created
useradd: set a password with passwd bob
$ ls /home
admin  bob
$ userdel -r bob
userdel: bob: removed
$ ls /home
admin
```

## Errors

| Message | When |
|---|---|
| `userdel: usage: userdel [-r] login` | wrong number of words |
| `userdel: permission denied` | run by anyone but root |
| `userdel: -X: unknown option` | an option letter other than `r` |
| `userdel: root: cannot remove` | trying to remove root |
| `userdel: NAME: no such user` | no account by that name |
| `userdel: NAME: user is logged in` | that account is logged in at this or another console right now |

## Who can run it

Root only.

## See Also

- [[Commands Users and Groups]]
- [[Command useradd]]
- [[Command usermod]]
- [[Recipes Users]]

<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSShell.lua:5433-5493 -->
