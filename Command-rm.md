# Command rm

Removes a file. With `-r`, it removes a directory and everything in it.

## Usage

```text
rm [-r] <path>...
```

## Options

| Flag | Meaning |
| --- | --- |
| `-r` | Remove a directory (and its contents) instead of refusing it. |

## Example

<!-- verify: fresh user=root -->
```console
$ touch junk.txt
$ rm junk.txt
$ ls junk.txt
ls: junk.txt: no such file
$ mkdir trash
$ touch trash/old.txt
$ rm trash
rm: trash: is a directory
$ rm -r trash
```

## Errors

| Message | Why |
| --- | --- |
| `rm: NAME: no such file` | The path is not there. |
| `rm: NAME: is a directory` | It is a directory and `-r` was not given. |
| `rm: NAME: permission denied` | You may not write the directory it is in. |
| `rm: NAME: is a device` | You named something under `/dev`. |

## See Also

- [[Commands Files]]
- [[Command cp]]
- [[Command mv]]
- [[Command mkdir]]
- [[Files and Folders]]

<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSShell.lua:1789 -->
