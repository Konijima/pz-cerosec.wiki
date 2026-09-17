# Command tr

Translates or drops characters from its input. Like `tee`, it only ever reads a pipe.

## Usage

```text
tr [-d] <set1> [<set2>]
```

## Options

| Flag | Meaning |
| --- | --- |
| `-d` | Delete every character in set1 instead of translating it. |

Sets are written as characters and ranges (`a-z`); no `[:alpha:]`-style classes. If set2 is shorter than set1, its last character stands in for the rest.

## Example

<!-- verify: fresh user=root -->
```console
$ echo hello world | tr a-z A-Z
HELLO WORLD
$ echo hello world | tr -d aeiou
hll wrld
$ echo hello world | tr a-z x
xxxxx xxxxx
```

## Errors

| Message | Why |
| --- | --- |
| `tr: usage: tr [-d] <set1> [<set2>]` | The wrong number of sets for the flags given. |
| `tr: SET: invalid set` | The set is not valid (for example a backwards range). |

## See Also

- [[Commands Text]]
- [[Command cut]]
- [[Command grep]]
- [[Shell Basics]]

<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSShell.lua:3190 -->
