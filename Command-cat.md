# Command cat

Prints one or more files, one after another, straight to the screen.

## Usage

```text
cat [file]...
```

## Example

<!-- verify: fresh user=root -->
```console
$ echo hello > note.txt
$ cat note.txt
hello
```

## Errors

| Message | Why |
| --- | --- |
| `cat: NAME: no such file` | The file is not there. |
| `cat: NAME: is a directory` | You named a directory, not a file. |
| `cat: NAME: permission denied` | You may not read it. |

## See Also

- [[Commands Files]]
- [[Command more]]
- [[Command head]]
- [[Command tail]]
- [[Files and Folders]]

<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSShell.lua:1416 -->
