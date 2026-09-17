# Command date

`date` prints the machine's clock. With a `+FORMAT`, prints the pieces of it instead, in `strftime`'s style.

## Usage

```text
date [+FORMAT]
```

## Options

| Code | Prints |
|---|---|
| `%Y` | four-digit year |
| `%m` | month, two digits |
| `%d` | day of month, two digits, zero-padded |
| `%e` | day of month, two digits, space-padded |
| `%H` | hour, 24-hour, two digits |
| `%M` | minute, two digits |
| `%S` | second, two digits |
| `%j` | day of year, three digits |
| `%a` | weekday name (`Mon`, `Tue`, ...) |
| `%b` | month name (`Jan`, `Feb`, ...) |
| `%s` | seconds since the epoch, the same number a file's timestamp carries |
| `%%` | a literal `%` |

Any other `%X` is printed exactly as typed, `%` and all, rather than being silently dropped.

## Example

<!-- verify: fresh user=root -->
```console
$ date
Tue Jun 15 12:00:00 1993
$ date +%Y-%m-%d
1993-06-15
$ date +%A
%A
```

## Errors

| Message | When |
|---|---|
| `date: usage: date [+FORMAT]` | more than one word after `date`, or a word that does not start with `+` |
| `date: no clock` | the machine has no clock at all (should not happen at a real glass) |

## Who can run it

Anybody.

## See Also

- [[Commands System]]
- [[Command uptime]]
- [[Command hostname]]
- [[Machines and Power]]

<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSShell.lua:2066-2074; 42/media/lua/shared/CeroSec/OS/CeroSecOS.lua:633-666 -->
