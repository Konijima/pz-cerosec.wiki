# Command passwd

`passwd` changes a password. Root may change anybody's; an ordinary account may only change its own, and has to prove it knows the old one first.

## Usage

```text
passwd [user]
```

With no name, changes your own password.

## Options

None.

## Example

<!-- verify: fresh user=root -->
```console
$ useradd bob
useradd: bob: created
useradd: set a password with passwd bob
$ passwd nosuch
passwd: no such user
$ useradd carol
useradd: carol: created
useradd: set a password with passwd carol
$ su bob
$ passwd carol
passwd: permission denied
$ exit
```

<!-- verify: skip reason="passwd asks 'New password:', then 'Retype new password:', and the harness cannot answer an interactive prompt yet (see _verify/README.txt)" -->
```console
$ passwd bob
New password:
Retype new password:
passwd: password updated
```

## Errors

| Message | When |
|---|---|
| `passwd: no such user` | no account by that name |
| `passwd: permission denied` | an ordinary account tries to change someone else's password |
| `passwd: authentication failure` | the old password typed does not match (asked of anyone but root) |
| `passwd: passwords do not match` | the retyped new password does not match the first one |

## Who can run it

Anybody, on their own password; root, on anybody's.

## See Also

- [[Commands Users and Groups]]
- [[Command su]]
- [[Command sudo]]
- [[Accounts and Login]]

<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSShell.lua:4773-4830 -->
