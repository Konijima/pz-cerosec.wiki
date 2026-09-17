# Command which

`which` says where on `PATH` a name would be found, and nothing else: no line at all if nothing answers to it. `which cd` finds nothing, the same as on a real Unix, because `PATH` only ever holds files; `type` is the command that knows about the shell's own words.

## Usage

```text
which <name>
```

## Options

None.

## Example

<!-- verify: fresh user=root -->
```console
$ which ls
/bin/ls
$ which cd
```

## Errors

`which` prints nothing and fails quietly when nothing on `PATH` answers to the name; there is no error message.

| Message | When |
|---|---|
| `which: usage: which <name>` | not exactly one word given |

## Who can run it

Anybody.

## See Also

- [[Commands System]]
- [[Command type]]
- [[Command man]]
- [[In-Game Manuals]]

<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSShell.lua:5815-5820 -->
