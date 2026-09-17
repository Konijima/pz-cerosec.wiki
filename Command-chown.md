# Command chown

Gives a file to another account. Only root and the file's current owner may do this, and the account has to exist.

## Usage

```text
chown <user> <path>
```

## Example

<!-- verify: fresh user=root -->
```console
$ touch note.txt
$ useradd guest
useradd: guest: created
useradd: set a password with passwd guest
$ chown guest note.txt
$ ls -l note.txt
-rw-r--r--  guest  root        0  Jun 15 12:00  note.txt
```

## Errors

| Message | Why |
| --- | --- |
| `chown: NAME: no such user` | That account does not exist. |
| `chown: NAME: no such file` | The file is not there. |
| `chown: NAME: permission denied` | You are neither root nor the file's owner. |
| `chown: NAME: is a device` | You named something under `/dev`; a device is always root's. |

## See Also

- [[Commands Files]]
- [[Command chgrp]]
- [[Command chmod]]
- [[Permissions]]

<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSShell.lua:1996 -->
