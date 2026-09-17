# Command sh

`sh` runs a file as a script, the same shell that reads a script named after a `#!` line or `./thing` does, but without needing the execute bit.

## Usage

```text
sh <file> [args]
```

## Options

None besides the file itself. Anything after the file becomes that script's `$1`, `$2`, and so on (see [[Control Flow]]).

`sh` only needs the file to be readable, not executable: that is the difference between `sh notes` and `./notes` (which does need `x`, see [[Files and Permissions]]).

## Example

<!-- verify: fresh user=root -->
```console
# sh /root/notes
sh: /root/notes: no such file
```

<!-- verify: continue -->
```console
# echo 'echo hi from script' > /root/greet.sh
# sh /root/greet.sh
hi from script
```

## Errors

| Message | When |
| --- | --- |
| `sh: usage: sh <file> [args]` | fewer than one argument (the file is missing) |
| `sh: too many jobs` | four jobs are already running on this machine (see [[Commands Shell and Processes]]) |
| `sh: <file>: no such file` | the file does not exist |
| `sh: <file>: is a directory` | the path names a directory |
| `sh: <file>: permission denied` | the file is not readable |
| `sh: <file>: <parse error>` | the file is not a valid script |

<!-- verify: continue -->
```console
# sh
sh: usage: sh <file> [args]
# sh /root
sh: /root: is a directory
```

## Who can run it

Anybody who can read the file. `sh` never checks the execute bit, only `r`.

## See Also

- [[Shell Basics]]
- [[Control Flow]]
- [[Files and Permissions]]
- [[Commands Shell and Processes]]

<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSVM.lua:3769-3838; 42/media/lua/shared/CeroSec/OS/CeroSecOSShell.lua:781 -->
