# Command sleep

`sleep` waits for a number of seconds and prints nothing while it waits.

## Usage

```text
sleep <seconds>
```

## Options

None besides the number of seconds, which may have a fractional part (`sleep 0.5`).

## Example

<!-- verify: fresh user=root -->
```console
# sleep 1
```

<!-- verify: skip reason="sleep parks the job in the sleeping state and returns control to whoever is running the machine; this harness's Vmrun.exec makes one job, steps it until it stops or sleeps, and never resumes a sleeping job on a later call (see _verify/vmrun.lua), so a line typed AFTER a sleep in the same block never runs here" -->
```console
$ sleep 2; echo done
done
```

Put in the background with `&`, `sleep` is the plainest way to see a job sit in `jobs` and `ps` for a while: see [[Command jobs]].

## Errors

| Message | When |
| --- | --- |
| `sh: sleep: invalid interval` | no argument, or it is not a non-negative number (fatal: it stops the script) |
| `sh: sleep: no clock` | the machine has no clock to sleep against (should not happen on a running machine) |

<!-- verify: continue -->
```console
# sleep
sh: sleep: invalid interval
# sleep -1
sh: sleep: invalid interval
```

## Who can run it

Anybody.

## See Also

- [[Command wait]]
- [[Command jobs]]
- [[Command ps]]
- [[Commands Shell and Processes]]

## Not verified yet

That a `sleep` really lets the lines after it run once its time is up: this harness has no clock ticking between calls, so it can show `sleep` starting but not finishing on its own (see the skip block above).

<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSVM.lua:1589-1599; 42/media/lua/shared/CeroSec/OS/CeroSecOSVM.lua:4024-4031; 42/media/lua/shared/CeroSec/OS/CeroSecOSShell.lua:784 -->
