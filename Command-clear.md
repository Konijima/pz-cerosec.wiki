# Command clear

`clear` clears the screen. Nothing else.

## Usage

```text
clear
```

## Options

None.

## Example

<!-- verify: skip reason="clear always hands back a 'clear' control instead of printed lines; the harness has no screen to diff a clear against (see _verify/README.txt on controls)" -->
```console
$ clear
```

## Errors

None. `clear` cannot fail.

## Who can run it

Anybody.

## See Also

- [[Commands System]]
- [[Command exit]]
- [[Command wall]]
- [[Machines and Power]]

<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSShell.lua:1198-1200 -->
