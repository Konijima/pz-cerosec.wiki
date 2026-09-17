# Command cp

Copies a file. With `-r`, it copies a directory and everything in it.

## Usage

```text
cp [-r] <src> <dst>
```

## Options

| Flag | Meaning |
| --- | --- |
| `-r` | Copy a directory, recursively. Without it, copying a directory is refused. |

## Example

<!-- verify: fresh user=root -->
```console
$ echo one > a.txt
$ cp a.txt b.txt
$ cat b.txt
one
$ mkdir stuff
$ cp -r stuff more_stuff
```

## Errors

| Message | Why |
| --- | --- |
| `cp: NAME: no such file` | The source is not there. |
| `cp: NAME: is a directory` | The source is a directory and `-r` was not given. |
| `cp: NAME: permission denied` | You may not read the source, or write the destination. |
| `cp: NAME: is a device` | The source is something under `/dev`. |
| `cp: NAME: invalid destination` | The destination is inside the directory being copied. |

## See Also

- [[Commands Files]]
- [[Command mv]]
- [[Command rm]]
- [[Files and Folders]]

<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSShell.lua:1854 -->
