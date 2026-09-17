# Command sort

Sorts the lines of a file (or a pipe).

## Usage

```text
sort [-r] [-n] [-u] [file]...
```

## Options

| Flag | Meaning |
| --- | --- |
| `-r` | Reverse order. |
| `-n` | Sort by numeric value instead of byte order. |
| `-u` | Drop duplicate lines. |

## Example

<!-- verify: fresh user=root -->
```console
$ printf "10\n2\n33\n2\n" > nums.txt
$ sort nums.txt
10
2
2
33
$ sort -n nums.txt
2
2
10
33
$ sort -nu nums.txt
2
10
33
```

## Errors

| Message | Why |
| --- | --- |
| `sort: usage: sort [-r] [-n] [-u] [file]...` | No file was named and there is no pipe into it either. |
| `sort: NAME: no such file` | The file is not there. |
| `sort: input too large` | Too much came down a pipe for `sort` to hold before it can answer. |

## See Also

- [[Commands Text]]
- [[Command uniq]]
- [[Command cut]]
- [[Shell Basics]]

<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSShell.lua:2859 -->
