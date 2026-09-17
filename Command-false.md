# Command false

`false` does nothing and always fails.

## Usage

```text
false
```

## Options

None. Any arguments given are ignored.

## Example

<!-- verify: fresh user=root -->
```console
# false; echo $?
1
```

## Errors

None. `false` never fails to fail; there is no message, only the status.

## Who can run it

Anybody.

## See Also

- [[Command true]]
- [[Command test]]
- [[Control Flow]]
- [[Commands Shell and Processes]]

<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSVM.lua:4005-4007; 42/media/lua/shared/CeroSec/OS/CeroSecOSShell.lua:708 -->
