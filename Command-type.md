# Command type

`type` says what a word would run: a shell keyword (grammar, like `if`), a shell builtin (`cd`, `export`...), or a file found on `PATH`. This is the order the shell itself looks a word up in, which is why `type` has to know it and a file in `/bin` could not answer this on its own.

## Usage

```text
type <name>
```

## Options

None.

## Example

<!-- verify: fresh user=root -->
```console
$ type ls
ls is /bin/ls
$ type cd
cd is a shell builtin
$ type if
if is a shell keyword
$ type nosuch
type: nosuch: not found
```

## Errors

| Message | When |
|---|---|
| `type: usage: type <name>` | not exactly one word given |
| `type: NAME: not found` | not a keyword, not a builtin, not a shell function, and nothing on `PATH` answers to it |

## Who can run it

Anybody.

## See Also

- [[Commands System]]
- [[Command which]]
- [[Command man]]
- [[In-Game Manuals]]

<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSShell.lua:5839-5856 -->
