# Command mv

Moves or renames a file or directory.

## Usage

```text
mv <src> <dst>
```

## Example

<!-- verify: fresh user=root -->
```console
$ echo draft > draft.txt
$ mv draft.txt final.txt
$ ls final.txt
final.txt
$ mkdir archive
$ mv final.txt archive
$ ls archive
final.txt
```

## Errors

| Message | Why |
| --- | --- |
| `mv: NAME: no such file` | The source is not there. |
| `mv: NAME: is a device` | The source is something under `/dev`. |
| `mv: NAME: is a directory` | A directory would replace a file, or vice versa. |
| `mv: NAME: directory not empty` | A directory would replace a non-empty directory. |
| `mv: NAME: permission denied` | You may not write the source's directory or the destination's. |

## See Also

- [[Commands Files]]
- [[Command cp]]
- [[Command rm]]
- [[Files and Folders]]

<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSShell.lua:1815 -->
