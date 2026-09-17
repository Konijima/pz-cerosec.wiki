# Command uptime

`uptime` prints one line: the time, how long the machine has been up, how many sessions are on it, and the load averages. It is the same line `w` prints first.

## Usage

```text
uptime
```

## Options

None.

## Example

<!-- verify: fresh user=root -->
```console
$ uptime
 12:00PM  up 0 mins,  0 users,  load 0.00 0.00 0.00
```

## Errors

| Message | When |
|---|---|
| `uptime: usage: uptime` | any argument given |

## Who can run it

Anybody.

## See Also

- [[Commands System]]
- [[Command w]]
- [[Command date]]
- [[Machines and Power]]

<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSShell.lua:4485-4504 -->
