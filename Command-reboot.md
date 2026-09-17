# Command reboot

`reboot` restarts the machine.

## Usage

```text
reboot
```

## Options

None.

## Example

<!-- verify: skip reason="reboot always hands back a 'reboot' control; the harness has no machine power state to diff against" -->
```console
$ reboot
```

## Errors

| Message | When |
|---|---|
| `reboot: usage: reboot` | any argument given |
| `reboot: permission denied` | run by anyone but root |

## Who can run it

Root only.

## See Also

- [[Commands System]]
- [[Command halt]]
- [[Command shutdown]]
- [[Machines and Power]]

<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSShell.lua:4734 -->
