# Command fg

`fg` brings a background job to the front, so its output goes to the screen as it is written and Escape can stop it.

## Usage

```text
fg [%<n>|<id>]
```

`fg` is one of the words the shell itself is, like `cd` and `exit`: there is no file in `/bin` called `fg` (see [[Shell Basics]]).

## Options

| Argument | Means |
| --- | --- |
| (none) | the job started last (what every shell calls "the current job") |
| `%<n>` | the job in that slot, the number `jobs` prints in brackets |
| `<id>` | the job with that id |

There is no `bg`: nothing on this machine ever suspends a job, so a job can only move forward, never be paused and resumed. See [[Commands Shell and Processes]].

## Example

With nothing in the background, `fg` has nothing to bring forward:

<!-- verify: fresh user=root -->
```console
# fg
fg: no current job
```

<!-- verify: skip reason="fg pulling a real background job forward needs a real '&' to exist; vmrun surfaces '&' as an unhandled 'job' control the harness cannot answer yet (see _verify/vmrun.lua's Vmrun.exec)" -->
```console
$ sleep 30 &
[1] 2
$ fg
sleep 30
```

## Errors

| Message | When |
| --- | --- |
| `fg: usage: fg [%<n>\|<id>]` | more than one argument given |
| `fg: no current job` | no argument, and nothing in the background |
| `fg: <arg>: no such job` | the id or slot named does not exist, is not a real background job, or has already finished |

<!-- verify: continue -->
```console
# fg %1 extra
fg: usage: fg [%<n>|<id>]
# fg %9
fg: %9: no such job
```

## Who can run it

Anybody. `fg` can bring forward any background job on the machine, whoever started it: watching what is running is not restricted the way stopping it is (see [[Command kill]]).

## See Also

- [[Command jobs]]
- [[Command ps]]
- [[Command kill]]
- [[Commands Shell and Processes]]

## Not verified yet

The exact line `fg` prints when it really does bring a sleeping background job forward is written from the code but not replayed by the harness; see the skip block above.

<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSVM.lua:3888-3941; 42/media/lua/shared/CeroSec/OS/CeroSecOSShell.lua:706-707 -->
