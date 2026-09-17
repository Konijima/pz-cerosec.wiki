# Command uniq

Drops repeated lines that are next to each other. It does not sort first, which is why it is almost always run right after `sort`.

## Usage

```text
uniq [-c] [file]
```

## Options

| Flag | Meaning |
| --- | --- |
| `-c` | Show how many times each line repeated. |

## Example

<!-- verify: fresh user=root -->
```console
$ printf "a\na\nb\na\n" > letters.txt
$ uniq letters.txt
a
b
a
$ uniq -c letters.txt
      2 a
      1 b
      1 a
$ sort letters.txt | uniq -c
      3 a
      1 b
```

## Errors

| Message | Why |
| --- | --- |
| `uniq: usage: uniq [-c] [file]` | No file was named and there is no pipe into it either, or more than one file was named. |
| `uniq: NAME: no such file` | The file is not there. |

## See Also

- [[Commands Text]]
- [[Command sort]]
- [[Command cut]]
- [[Shell Basics]]

<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSShell.lua:2931 -->
