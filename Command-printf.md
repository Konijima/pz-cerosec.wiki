# Command printf

`printf` prints text built from a format string, the same way `echo` prints its arguments but with placeholders for where each one goes.

## Usage

```text
printf <format> [arg...]
```

## Options

`printf` takes no flags. The format string itself is what controls the output:

| In the format | Means |
| --- | --- |
| `%s` | the next argument, as text |
| `%d` | the next argument, as a whole number (rounded down) |
| `%%` | a literal `%` |
| `\n` | a newline |
| `\t` | a tab |
| `\\` | a literal backslash |

Anything else in the format is printed as it stands. Unlike `echo`, `printf` adds no newline of its own: write `\n` where you want one.

## Example

<!-- verify: fresh user=root -->
```console
# printf "%s and %d%%\n" world 42
world and 42%
```

<!-- verify: continue -->
```console
# printf "tab\there\n"
tab	here
```

## Errors

None. A missing argument for `%s` prints nothing in its place, and a bad `%d` prints `0`; a `printf` with no format at all prints nothing.

## Who can run it

Anybody.

## See Also

- [[Command test]]
- [[Shell Basics]]
- [[Commands Shell and Processes]]

<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSVM.lua:1297-1332; 42/media/lua/shared/CeroSec/OS/CeroSecOSVM.lua:4009-4013; 42/media/lua/shared/CeroSec/OS/CeroSecOSShell.lua:771 -->
