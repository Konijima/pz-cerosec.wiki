# Command test

`test` (also spelled `[ ]`) checks one condition about a file or a string and says yes or no with its exit status.

## Usage

```text
test <expression>
[ <expression> ]
```

`[ expr ]` is `test expr` under another name; the closing `]` is required and is really just the last argument. Nothing is printed either way: the answer is the exit status, `$?` (see [[Shell Basics]]).

## Options

`test` has no flags. What it accepts are operators inside the expression, and this machine supports exactly this set, nothing more:

| Operator | True when |
| --- | --- |
| `-z S` | `S` is empty |
| `-n S` | `S` is not empty |
| `-e P` | `P` exists |
| `-f P` | `P` is a file |
| `-d P` | `P` is a directory |
| `-r P` | `P` is readable |
| `-w P` | `P` is writable |
| `-x P` | `P` is executable |
| `A = B` | the two strings are equal |
| `A != B` | the two strings are not equal |
| `A -eq B` | numerically equal |
| `A -ne B` | numerically not equal |
| `A -lt B` | `A` less than `B` |
| `A -le B` | `A` less than or equal to `B` |
| `A -gt B` | `A` greater than `B` |
| `A -ge B` | `A` greater than or equal to `B` |
| `E1 -a E2` | both expressions true (and) |
| `E1 -o E2` | either expression true (or) |
| `! E` | negate `E` |

There is no `-a`/`-b`/`-c`/`-p`/`-s`/`-u`/`-g`/`-k`/`-L`/`-S` file test beyond the six above, and no `<`/`>` string ordering: if an operator is not in the table, this machine does not have it.

## Example

<!-- verify: fresh user=root -->
```console
# [ 1 -eq 1 ] && echo eq-ok
eq-ok
# [ -d /root ] && echo d-ok
d-ok
# [ -z "" ] && echo z-ok
z-ok
# [ 1 -eq 1 -a 2 -eq 2 ] && echo and-ok
and-ok
# [ 1 -eq 2 ] ; echo $?
1
```

## Errors

| Message | When |
| --- | --- |
| `test: argument expected` | more than three words with no `-a`/`-o` between them |
| `test: unknown operator` | an operator this machine does not have |
| `test: integer expected` | `-eq`/`-ne`/`-lt`/`-le`/`-gt`/`-ge` given something that is not a number |
| `sh: test: missing ']'` | `[ ...` with no closing `]` (fatal: it stops the script) |

<!-- verify: continue -->
```console
# [ a b c d ]
test: argument expected
# [ 1 -lt two ]
test: integer expected
# [ 1 -eq 1
sh: test: missing ']'
```

## Who can run it

Anybody. `test` only reads; it changes nothing.

## See Also

- [[Control Flow]]
- [[Command printf]]
- [[Command true]]
- [[Command false]]
- [[Commands Shell and Processes]]

<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSVM.lua:1175-1253; 42/media/lua/shared/CeroSec/OS/CeroSecOSVM.lua:1609-1630; 42/media/lua/shared/CeroSec/OS/CeroSecOSVM.lua:4015-4022; 42/media/lua/shared/CeroSec/OS/CeroSecOSShell.lua:646,798 -->
