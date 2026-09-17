# Command ps

`ps` lists every job running on this machine right now, whoever started it.

## Usage

```text
ps
```

## Options

None. `ps` takes no arguments at all.

## Example

`ps` always shows at least its own line, since running `ps` is itself a job:

<!-- verify: fresh user=root -->
```console
# ps
  ID S     CPU COMMAND
   1 R       0 ps
```

Columns: `ID` is the job's number (what `kill` and `fg` take), `S` is its state letter (`R` running, `S` sleeping, `W` waiting, `O` writing output, `Z` finished), `CPU` is how many steps it has run (a runaway script's own number climbs fast and nothing else does), and `COMMAND` is the line that started it, cut to 45 characters.

<!-- verify: skip reason="a second, real job needs a background '&' to exist alongside the ps that lists it; vmrun surfaces '&' as an unhandled 'job' control the harness cannot answer yet (see _verify/vmrun.lua's Vmrun.exec), so a multi-line ps cannot be replayed here" -->
```console
$ sleep 30 &
[1] 2
$ ps
  ID S     CPU COMMAND
   1 R       0 ps
   2 S       0 sleep 30
```

## Errors

| Message | When |
| --- | --- |
| `ps: usage: ps` | any argument given |

<!-- verify: continue -->
```console
# ps extra
ps: usage: ps
```

## Who can run it

Anybody. `ps` shows every job on the machine, not only the caller's own; there is one job book per computer, not one per account (see [[Commands Shell and Processes]]).

## See Also

- [[Command jobs]]
- [[Command fg]]
- [[Command kill]]
- [[Commands Shell and Processes]]

## Not verified yet

The exact look of a second, running job's line (its `S`/`CPU`/`COMMAND` columns while a real background job is alive) is written from the code but not replayed by the harness; see the skip block above.

<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSVM.lua:3728-3734; 42/media/lua/shared/CeroSec/OS/CeroSecOSVM.lua:3843-3855; 42/media/lua/shared/CeroSec/OS/CeroSecOSShell.lua:772 -->
