# Command man

`man` describes one command: its one-line description and its usage line, both taken from the very file `help` lists and `/bin` holds. A machine whose `/bin/ls` somebody rewrote gets a `man ls` that says what that file now says.

## Usage

```text
man <command>
```

## Options

None.

## Example

<!-- verify: fresh user=root -->
```console
$ man ls
ls - list a directory
usage: ls [-1laACF] [path]
$ man cd
cd - change the working directory
usage: cd [dir]
a word of the shell itself: no file in /bin
$ man nosuch
man: nosuch: no manual entry
```

## Errors

| Message | When |
|---|---|
| `man: usage: man <command>` | not exactly one word given |
| `man: NAME: no manual entry` | no file by that name in `/bin`, and NAME is not a shell word |

## Who can run it

Anybody.

## See Also

- [[Commands System]]
- [[Command help]]
- [[Command type]]
- [[In-Game Manuals]]

<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSShell.lua:4597-4628 -->
