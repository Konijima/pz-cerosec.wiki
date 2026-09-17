# Command wall

`wall` writes a line to every terminal on the machine, with a `Broadcast Message from user@host` banner in front of it. Anybody may run it; a broadcast is not a privilege, the way it never has been on a real Unix (`wall` is set-group-id tty, not set-user-id root). With no file named, it reads its standard input instead.

## Usage

```text
wall [file]
```

## Options

None.

## Example

<!-- verify: fresh user=root -->
```console
$ wall
wall: usage: wall [file]
$ wall nosuch.txt
wall: nosuch.txt: no such file
```

<!-- verify: skip reason="a successful wall hands back a 'wall' control carrying the broadcast text for every screen; the harness has no other screens to diff the broadcast against" -->
```console
$ echo "power flicker in bay 3" > notice.txt
$ wall notice.txt
Broadcast Message from root@ksp-wiki-01
        (console) at 12:00 ...

power flicker in bay 3
```

## Errors

| Message | When |
|---|---|
| `wall: usage: wall [file]` | more than one file named, or no file and no piped input |
| `wall: FILE: no such file` | the named file does not exist |
| `wall: input too large` | more came in on a pipe than `wall` can hold |

Nothing is said and nothing is broadcast when the file (or the pipe) is empty.

## Who can run it

Anybody.

## See Also

- [[Commands System]]
- [[Command w]]
- [[Command clear]]
- [[Remote Sessions]]

<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSShell.lua:3253-3296 -->
