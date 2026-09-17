# Command ls

Lists a directory, or shows one file's own entry.

## Usage

```text
ls [-1laACF] [path]
```

## Options

| Flag | Meaning |
| --- | --- |
| `-l` | Long form: permissions, owner, group, size, date, name. |
| `-a` | Show every entry, including `.` and `..`. |
| `-A` | Show hidden entries, but not `.` and `..`. |
| `-F` | Mark directories with a trailing `/` and links with `@`. |
| `-1` | One name per line. |
| `-C` | Names in columns. |

With no `-1`/`-C`, columns are used when the output is going to a screen, and one name a line otherwise (for example down a pipe).

## Example

<!-- verify: fresh user=root -->
```console
$ mkdir project
$ touch project/read.me
$ ls project
read.me
$ ls -l project
-rw-r--r--  root   root        0  Jun 15 12:00  read.me
$ ls -F /
bin/   dev/   etc/   home/  mnt/   root/  usr/   var/
```

## Errors

| Message | Why |
| --- | --- |
| `ls: NAME: no such file` | The path is not there. |
| `ls: NAME: permission denied` | You may not read the directory. |
| `ls: FLAG: unknown option` | A flag ls does not know. |

## See Also

- [[Commands Files]]
- [[Command find]]
- [[Command cd]]
- [[Files and Folders]]

<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSShell.lua:1259 -->
