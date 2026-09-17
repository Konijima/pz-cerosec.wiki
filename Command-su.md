# Command su

`su` becomes another account at the same glass, without logging out. `exit` (or a bare `exit` typed as that account) pops back to who you were and where you stood. Root may switch to anybody with no password asked; anybody else has to type the target account's password.

## Usage

```text
su [name]
```

With no name, becomes root.

## Options

None.

## Example

<!-- verify: fresh user=root -->
```console
$ useradd bob
useradd: bob: created
useradd: set a password with passwd bob
$ su bob
$ whoami
bob
$ pwd
/home/bob
$ exit
$ whoami
root
$ su nosuch
su: nosuch: no such user
```

<!-- verify: skip reason="su asks 'Password: ' for the target account when the caller is not root, and the harness cannot answer an interactive prompt yet" -->
```console
$ su root
Password:
```

## Errors

| Message | When |
|---|---|
| `su: usage: su [name]` | more than one name given |
| `su: NAME: no such user` | no account by that name |
| `su: too many levels` | too many `su`s are already stacked up on this console |
| `su: authentication failure` | the password typed does not match |

## Who can run it

Anybody; root does not need a password to switch.

## See Also

- [[Commands Users and Groups]]
- [[Command sudo]]
- [[Command exit]]
- [[Accounts and Login]]

## Not verified yet

What `su` prints after a correct password is typed (becoming the target account) is not shown here as a checked example: it stops at an interactive prompt the harness cannot answer yet. The refusal path (no such user) is checked; the successful password step is not.

<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSShell.lua:5620-5669 -->
