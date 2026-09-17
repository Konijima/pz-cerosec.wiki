# Command id

`id` prints one line about an account: its name, whether it is an admin account (in `wheel`), and every group it is in. Like `groups`, anybody may ask about anybody.

## Usage

```text
id [name]
```

## Options

None.

## Example

<!-- verify: fresh user=root -->
```console
$ id
uid=root flag=admin groups=root
$ useradd -G wheel bob
useradd: bob: created
useradd: set a password with passwd bob
$ id bob
uid=bob flag=admin groups=bob,wheel,sudo
```

`flag=admin` comes specifically from being in `wheel`; the trailing `sudo` group comes from either that or being named directly in [[/etc/sudoers|Command cat]]. Those two are not the same door: the machine's own `admin` account is granted root through the second one, named by login directly in the shipped `/etc/sudoers`, and `wheel` starts out empty for you to add other accounts through instead. So `id admin` on a fresh machine answers `uid=admin flag=user groups=admin,sudo,users`: `sudo` is there, `flag=admin` is not. See [[Recipes Users]] for giving somebody `sudo` through `wheel` this way.

## Errors

| Message | When |
|---|---|
| `id: usage: id [name]` | more than one name given |
| `id: NAME: no such user` | no account by that name |

## Who can run it

Anybody, about any account.

## See Also

- [[Commands Users and Groups]]
- [[Command groups]]
- [[Command whoami]]
- [[Accounts and Login]]

<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSShell.lua:5531-5542 -->
