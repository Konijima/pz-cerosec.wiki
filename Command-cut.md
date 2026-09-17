# Command cut

Cuts out part of each line: either fixed character positions, or fields split on a delimiter.

## Usage

```text
cut -c <list> | -d <delim> -f <list> [file]...
```

## Options

| Flag | Meaning |
| --- | --- |
| `-c LIST` | Keep only these character positions, for example `1-4` or `1,3-5`. |
| `-f LIST` | Keep only these fields (used with `-d`). |
| `-d DELIM` | The field delimiter for `-f`. Default is a tab. |

## Example

<!-- verify: fresh user=root -->
```console
$ echo alice:30:admin > roster.txt
$ echo bob:25:guest >> roster.txt
$ cut -d: -f1 roster.txt
alice
bob
$ cut -d: -f1,3 roster.txt
alice:admin
bob:guest
$ cut -c1-3 roster.txt
ali
bob
```

## Errors

| Message | Why |
| --- | --- |
| `cut: usage: cut -c <list> \| -d <delim> -f <list> [file]...` | Neither `-c` nor `-f` was given, or both were. |
| `cut: LIST: invalid list` | The list is not numbers/ranges separated by commas. |
| `cut: NAME: no such file` | The file is not there. |

## See Also

- [[Commands Text]]
- [[Command grep]]
- [[Command tr]]
- [[Shell Basics]]

<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSShell.lua:3076 -->
