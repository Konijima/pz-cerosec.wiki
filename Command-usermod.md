# Command usermod

`usermod` sets an account's supplementary groups. `-G` **replaces** the whole list: after `usermod -G crew,wheel bob`, bob is in `crew` and `wheel` and nothing else he had been added to by hand. This is SVR4's `-G`, not `gpasswd`'s add-one-drop-one; there was no `gpasswd` in 1993 either. It never touches an account's primary group, and an empty list is refused outright rather than read as "take away everything", because emptying somebody's groups by a typo is the one thing this command must never do quietly.

## Usage

```text
usermod -G group[,group...] login
```

## Options

| Option | Meaning |
|---|---|
| `-G group[,group...]` | the exact list of supplementary groups the account ends up in |

## Example

<!-- verify: fresh user=root -->
```console
$ useradd bob
useradd: bob: created
useradd: set a password with passwd bob
$ groupadd crew
$ usermod -G wheel,crew bob
$ id bob
uid=bob flag=admin groups=bob,wheel,crew,sudo
$ usermod -G crew bob
$ id bob
uid=bob flag=user groups=bob,crew
```

Taking `wheel` off the list (the second `usermod` above) takes the admin flag off too: the two never say different things about an account this command has touched.

## Errors

| Message | When |
|---|---|
| `usermod: usage: usermod -G group[,group...] login` | the line is not exactly `usermod -G LIST login` |
| `usermod: permission denied` | run by anyone but root |
| `usermod: NAME: no such user` | no account by that name |
| `usermod: empty group list` | the list after `-G` is empty (`usermod -G "" bob`) |
| `usermod: GROUP: no such group` | a group named in the list does not exist |

## Who can run it

Root only.

## See Also

- [[Commands Users and Groups]]
- [[Command useradd]]
- [[Command userdel]]
- [[Recipes Users]]

<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSShell.lua:5495-5523 -->
