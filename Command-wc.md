# Command wc

Counts lines, words and bytes.

## Usage

```text
wc [-clw] [file]...
```

## Options

| Flag | Meaning |
| --- | --- |
| `-l` | Lines only. |
| `-w` | Words only. |
| `-c` | Bytes only. |

With no flag, all three are printed, in that order, whichever order the flags were written in.

## Example

<!-- verify: fresh user=root -->
```console
$ printf "one two\nthree\n" > words.txt
$ wc words.txt
     2      3     13 words.txt
$ wc -l words.txt
     2 words.txt
```

## Errors

| Message | Why |
| --- | --- |
| `wc: usage: wc [-clw] [file]...` | No file was named and there is no pipe into it either. |
| `wc: NAME: no such file` | The file is not there. |

## See Also

- [[Commands Text]]
- [[Command grep]]
- [[Command cut]]
- [[Shell Basics]]

<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSShell.lua:2739 -->
