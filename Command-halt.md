# Command halt

`halt` switches the machine off. The other name `shutdown` has carried since the seventies: exactly `shutdown -h now` with nothing to type in front of it.

## Usage

```text
halt
```

## Options

None.

## Example

<!-- verify: skip reason="halt always hands back a 'shutdown' control to switch the machine off; the harness has no machine power state to diff against" -->
```console
$ halt
```

## Errors

| Message | When |
|---|---|
| `halt: usage: halt` | any argument given |
| `halt: permission denied` | run by anyone but root |

## Who can run it

Root only.

## See Also

- [[Commands System]]
- [[Command reboot]]
- [[Command shutdown]]
- [[Machines and Power]]

<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSShell.lua:4734-4737 -->
