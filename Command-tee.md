# Command tee

Copies its input both to the screen and into one or more files. It only ever reads a pipe, never a file named on the line.

## Usage

```text
tee [-a] <file>...
```

## Options

| Flag | Meaning |
| --- | --- |
| `-a` | Append to the files instead of replacing them. |

## Example

<!-- verify: fresh user=root -->
```console
$ echo hello | tee copy.txt
hello
$ cat copy.txt
hello
```

## Errors

| Message | Why |
| --- | --- |
| `tee: usage: tee [-a] <file>...` | No file was named, or there is no pipe on its left. |
| `tee: NAME: permission denied` | You may not write that file. |

## See Also

- [[Commands Text]]
- [[Command echo]]
- [[Command grep]]
- [[Shell Basics]]

<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSShell.lua:3298 -->
