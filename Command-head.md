# Command head

Prints the first lines of a file (or a pipe). Ten lines by default.

## Usage

```text
head [-n N|-N] [file]
```

## Options

| Flag | Meaning |
| --- | --- |
| `-n N` | Print the first N lines. |
| `-N` | The older spelling of the same thing, for example `-3`. |

## Example

<!-- verify: fresh user=root -->
```console
$ printf "one\ntwo\nthree\nfour\nfive\n" > list.txt
$ head -n 2 list.txt
one
two
$ head -3 list.txt
one
two
three
```

## Errors

| Message | Why |
| --- | --- |
| `head: usage: head [-n N\|-N] [file]` | `-n` with no number, or more than one file named. |
| `head: NAME: no such file` | The file is not there. |

## See Also

- [[Commands Text]]
- [[Command tail]]
- [[Command more]]
- [[Shell Basics]]

<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSShell.lua:2622 -->
