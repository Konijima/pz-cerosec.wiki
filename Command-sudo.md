# Command sudo

`sudo` runs one command as root. Real Unix in 1993 had no `sudo` in the base system either; it was an add-on of the era (Bob Coggeshall and Cliff Spencer, 1980) that an administrator installed, and it is on this machine the same way: `/etc/sudoers` decides who may.

## Usage

```text
sudo <command> [args]
```

## Options

None. `sudo sudo ls` runs `ls` once as root rather than asking twice.

## Example

<!-- verify: fresh user=root -->
```console
$ useradd bob
useradd: bob: created
useradd: set a password with passwd bob
$ sudo useradd kate
useradd: kate: created
useradd: set a password with passwd kate
$ sudo sudo whoami
root
```

<!-- verify: continue -->
```console
$ su bob
$ sudo whoami
bob is not in the sudoers file.
$ exit
```

<!-- verify: skip reason="an account not in wheel refuses outright, but an account that IS a sudoer and has a password on file gets asked '[sudo] password for NAME: ', which the harness cannot answer yet" -->
```console
$ su admin
$ sudo whoami
[sudo] password for admin:
```

## Errors

| Message | When |
|---|---|
| `sudo: usage: sudo <command> [args]` | no command given |
| `NAME is not in the sudoers file.` | the account is not a sudoer at all (not in `wheel`, not named directly) |
| `sudo: authentication failure` | the password typed does not match |

## Who can run it

Root; any account `/etc/sudoers` names, directly or through `wheel`. The shipped `/etc/sudoers` grants the machine's own `admin` account root by naming it directly, not through `wheel`: `wheel` starts out empty, ready for you to add other accounts to it yourself (see [[Recipes Users]]).

## See Also

- [[Commands Users and Groups]]
- [[Command su]]
- [[Command usermod]]
- [[Recipes Users]]

## Not verified yet

What `sudo` runs and prints after a correct password is typed is not shown here as a checked example: it stops at an interactive prompt the harness cannot answer yet. The refusal path for an account not in the sudoers file is checked above; the successful password step is not.

<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSShell.lua:5183-5240 -->
