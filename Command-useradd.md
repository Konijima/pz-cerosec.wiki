# Command useradd

`useradd` adds an account: a line in `/etc/passwd`, and a home directory under `/home`. New account, empty password, exactly as a real `useradd` leaves it (`passwd NAME` sets one). These are System V's names and flags, 1989 (Solaris 2 shipped them in 1992); there was never an `adduser` on a System V or a BSD of 1993.

## Usage

```text
useradd [-G group[,group...]] login
```

## Options

| Option | Meaning |
|---|---|
| `-G group[,group...]` | puts the new account in these groups right away. Putting it in `wheel` is what makes the account an admin (see [[id|Command id]]). Every group named must already exist; a typo in the list leaves no account behind at all |

## Example

<!-- verify: fresh user=root -->
```console
$ useradd bob
useradd: bob: created
useradd: set a password with passwd bob
$ useradd -G wheel kate
useradd: kate: created
useradd: set a password with passwd kate
$ id kate
uid=kate flag=admin groups=kate,wheel,sudo
```

## Errors

| Message | When |
|---|---|
| `useradd: usage: useradd [-G group[,group...]] login` | wrong number of words, or a name missing |
| `useradd: permission denied` | run by anyone but root |
| `useradd: -X: unknown option` | an option other than `-G` |
| `useradd: NAME: invalid name` | the login is not a valid account name |
| `useradd: NAME: already exists` | an account by that name is already there |
| `useradd: GROUP: no such group` | a group named after `-G` does not exist |

## Who can run it

Root only.

## See Also

- [[Commands Users and Groups]]
- [[Command userdel]]
- [[Command usermod]]
- [[Recipes Users]]

<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSShell.lua:5347-5431 -->
