# Command mkdir

Makes a directory. There is no `-p`: the parent has to already exist.

## Usage

```text
mkdir <dir>
```

## Example

<!-- verify: fresh user=root -->
```console
$ mkdir archive
$ ls -l archive
$ mkdir archive
mkdir: archive: file exists
```

## Errors

| Message | Why |
| --- | --- |
| `mkdir: NAME: file exists` | Something is already there. |
| `mkdir: NAME: no such file` | The parent directory does not exist. |
| `mkdir: NAME: not a directory` | Something on the path is a file, not a directory. |
| `mkdir: NAME: permission denied` | You may not write into the parent. |

## See Also

- [[Commands Files]]
- [[Command rm]]
- [[Command mv]]
- [[Files and Folders]]

<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSShell.lua:1384 -->
