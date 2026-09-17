# Command exit

`exit` logs out. If this console reached its current account through `su`, `exit` instead pops back to whoever it was before, at the directory it stood in, and nobody is logged out.

## Usage

```text
exit
```

## Options

None.

## Example

<!-- verify: skip reason="exit always hands back an 'exit' (or, mid-su-stack, an ordinary) control that ends the session; the harness has no session to end and diff afterwards" -->
```console
$ exit
```

## Errors

None. `exit` cannot fail.

## Who can run it

Anybody.

## See Also

- [[Commands System]]
- [[Command su]]
- [[Command clear]]
- [[Accounts and Login]]

<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSShell.lua:1207-1217 -->
