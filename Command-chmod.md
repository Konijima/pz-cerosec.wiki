# Command chmod

Changes a file's permissions, either as a three-digit octal number (`644`) or as a symbolic change (`u+x`, `go-w`, `a=r`).

## Usage

```text
chmod <mode> <path>
```

## Options

| Mode form | Meaning |
| --- | --- |
| `644`, `755`, ... | Three octal digits: owner, group, other. |
| `u`,`g`,`o`,`a` + `+`,`-`,`=` + `r`,`w`,`x` | Add, remove or set permissions for owner/group/other/all. With no letter before the operator, it means all three. |

## Example

<!-- verify: fresh user=root -->
```console
$ touch script.sh
$ ls -l script.sh
-rw-r--r--  root   root        0  Jun 15 12:00  script.sh
$ chmod u+x script.sh
$ ls -l script.sh
-rwxr--r--  root   root        0  Jun 15 12:00  script.sh
$ chmod 644 script.sh
$ ls -l script.sh
-rw-r--r--  root   root        0  Jun 15 12:00  script.sh
```

## Errors

| Message | Why |
| --- | --- |
| `chmod: MODE: invalid mode` | The mode is neither a valid octal number nor a valid symbolic spec. |
| `chmod: NAME: no such file` | The file is not there. |
| `chmod: NAME: permission denied` | You are neither root nor the file's owner. |

## See Also

- [[Commands Files]]
- [[Command chgrp]]
- [[Command chown]]
- [[Permissions]]

<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSShell.lua:1974 -->
