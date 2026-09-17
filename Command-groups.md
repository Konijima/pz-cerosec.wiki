# Command groups

`groups` prints the groups an account belongs to: its own name first (the primary group every account is in on this machine), then whatever `/etc/group` adds, then `sudo` if `/etc/sudoers` grants that account root. Anybody may ask about anybody; `/etc/group` carries no secret.

## Usage

```text
groups [name]
```

With no name, prints your own groups.

## Options

None.

## Example

<!-- verify: fresh user=root -->
```console
$ useradd -G wheel bob
useradd: bob: created
useradd: set a password with passwd bob
$ groups bob
bob wheel sudo
$ groups
root
```

## Errors

| Message | When |
|---|---|
| `groups: usage: groups [name]` | more than one name given |
| `groups: NAME: no such user` | no account by that name |

## Who can run it

Anybody, about any account.

## See Also

- [[Commands Users and Groups]]
- [[Command id]]
- [[Command whoami]]
- [[Accounts and Login]]

<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSShell.lua:5548-5554 -->
