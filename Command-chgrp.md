# Command chgrp

Changes the group that owns a file. Only the file's owner and root may do this, and the group has to already exist.

## Usage

```text
chgrp <group> <path>
```

## Example

<!-- verify: fresh user=root -->
```console
$ groupadd staff
$ touch report.txt
$ chgrp staff report.txt
$ ls -l report.txt
-rw-r--r--  root   staff       0  Jun 15 12:00  report.txt
```

## Errors

| Message | Why |
| --- | --- |
| `chgrp: NAME: no such group` | That group does not exist yet; see [[Command groupadd]]. |
| `chgrp: NAME: no such file` | The file is not there. |
| `chgrp: NAME: permission denied` | You are neither root nor the file's owner. |
| `chgrp: NAME: is a device` | You named something under `/dev`. |

## See Also

- [[Commands Files]]
- [[Command chown]]
- [[Command chmod]]
- [[Permissions]]

<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSShell.lua:2023 -->
