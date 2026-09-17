# Command tail

Prints the last lines of a file (or a pipe). Ten lines by default.

## Usage

```text
tail [-n N|-N] [file]
```

## Options

| Flag | Meaning |
| --- | --- |
| `-n N` | Print the last N lines. |
| `-N` | The older spelling of the same thing, for example `-2`. |

## Example

<!-- verify: fresh user=root -->
```console
$ printf "one\ntwo\nthree\nfour\nfive\n" > list.txt
$ tail -n 2 list.txt
four
five
$ tail -2 list.txt
four
five
```

## Errors

| Message | Why |
| --- | --- |
| `tail: usage: tail [-n N\|-N] [file]` | `-n` with no number, or more than one file named. |
| `tail: NAME: no such file` | The file is not there. |
| `tail: input too large` | Too much came down a pipe for `tail` to hold. |

## See Also

- [[Commands Text]]
- [[Command head]]
- [[Command more]]
- [[Shell Basics]]

<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSShell.lua:2655 -->
