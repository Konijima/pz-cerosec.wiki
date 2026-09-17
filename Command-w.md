# Command w

`w` shows who is logged in and what they are doing: `uptime`'s own line, then a row per session with the account, which line it is on, where it came from, when it logged in, how long it has sat idle, and the command it is running (or `-` at a bare prompt).

## Usage

```text
w
```

## Options

None.

## Example

<!-- verify: fresh user=root -->
```console
$ w
 12:00PM  up 0 mins,  0 users,  load 0.00 0.00 0.00
USER     TTY      FROM        LOGIN@ IDLE  WHAT
```

## Errors

| Message | When |
|---|---|
| `w: usage: w` | any argument given |

## Who can run it

Anybody.

## See Also

- [[Commands System]]
- [[Command wall]]
- [[Command uptime]]
- [[Remote Sessions]]

## Not verified yet

The per-user rows (account, tty, idle time, what they are running) need `env.net.sessions`, which this harness does not wire up; only the header and the `uptime` line above it are checked here. See [[Multiplayer and Servers]] for what a real multi-session `w` looks like.

<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSShell.lua:4556-4591 -->
