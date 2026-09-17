# Command grep

Prints the lines of a file (or a pipe) that match a pattern.

## Usage

```text
grep [-cinv] [-e pattern] [pattern] [file]...
```

## Options

| Flag | Meaning |
| --- | --- |
| `-i` | Ignore upper/lower case. |
| `-n` | Show each match's line number. |
| `-c` | Print only a count of matching lines. |
| `-v` | Print lines that do NOT match. |
| `-e PATTERN` | Give the pattern this way instead of as a bare word (needed if it starts with `-`). |

The pattern is a basic regular expression: `^` and `$` anchor, `.` is any character, `*` repeats the thing before it, `[...]` and `[^...]` are sets, and `\` escapes any of them. There is no `\(...\)` grouping and no `\{m,n\}` interval.

## Example

<!-- verify: fresh user=root -->
```console
$ echo error: disk full > log.txt
$ echo info: boot ok >> log.txt
$ echo ERROR: retry >> log.txt
$ grep error log.txt
error: disk full
$ grep -i error log.txt
error: disk full
ERROR: retry
$ grep -n -i error log.txt
1:error: disk full
3:ERROR: retry
$ grep -c error log.txt
1
$ grep -v error log.txt
info: boot ok
ERROR: retry
```

## Errors

| Message | Why |
| --- | --- |
| `grep: usage: grep [-cinv] [-e pattern] [pattern] [file]...` | No pattern was given. |
| `grep: NAME: no such file` | The file is not there. |
| `grep: FLAG: unknown option` | A flag grep does not know. |

Nothing found is itself a refusal: `grep` exits with an error even when every file it read was fine, if the pattern matched nothing at all.

## See Also

- [[Commands Text]]
- [[Command find]]
- [[Command cut]]
- [[Shell Basics]]

<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSShell.lua:2475 -->
