# Command touch

Creates an empty file, or updates an existing file's modification time without changing its contents.

## Usage

```text
touch <file>
```

## Example

<!-- verify: fresh user=root -->
```console
$ touch newfile.txt
$ ls -l newfile.txt
-rw-r--r--  root   root        0  Jun 15 12:00  newfile.txt
```

## Errors

| Message | Why |
| --- | --- |
| `touch: NAME: is a directory` | You named a directory, not a file. |
| `touch: NAME: permission denied` | The file exists and you may not write it. |
| `touch: NAME: no such file` | The parent directory does not exist. |

## See Also

- [[Commands Files]]
- [[Command mkdir]]
- [[Command ls]]
- [[Files and Folders]]

<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSShell.lua:1393 -->
