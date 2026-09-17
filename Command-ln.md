# Command ln

Makes a symbolic link. This machine has no hard links, so `-s` is required.

## Usage

```text
ln -s <target> <name>
```

## Options

| Flag | Meaning |
| --- | --- |
| `-s` | Symbolic link. Required; there is no other kind here. |

## Example

<!-- verify: fresh user=root -->
```console
$ echo real file > real.txt
$ ln -s real.txt shortcut
$ cat shortcut
real file
$ ls -l shortcut
lrwxrwxrwx  root   root    shortcut -> real.txt
```

## Errors

| Message | Why |
| --- | --- |
| `ln: usage: ln -s <target> <name>` | `-s` was left out. |
| `ln: NAME: invalid name` | The target is empty or not a valid path. |
| `ln: NAME: file too large` | The target text itself is too long to store. |
| `ln: NAME: permission denied` | You may not write where the link would go. |

A link's target is not checked when the link is made; a link to something that does not exist yet only fails when something tries to use it.

## See Also

- [[Commands Files]]
- [[Command cp]]
- [[Command mv]]
- [[Files and Folders]]

<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSShell.lua:1927 -->
