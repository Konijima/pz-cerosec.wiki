# Command wait

`wait` holds the prompt until the background jobs it names, or every background job on the machine if none are named, are gone.

## Usage

```text
wait [id]...
```

`wait` is one of the words the shell itself is, like `cd` and `exit`: there is no file in `/bin` called `wait` (see [[Shell Basics]]).

## Options

| Argument | Means |
| --- | --- |
| (none) | wait for every background job started so far |
| `<id>...` | wait only for the jobs with those ids (a `%` in front of one is accepted and stripped) |

With nothing running in the background, `wait` returns at once.

## Example

<!-- verify: fresh user=root -->
```console
# wait
```

<!-- verify: skip reason="waiting on a real background job needs a real '&' to exist; vmrun surfaces '&' as an unhandled 'job' control the harness cannot answer yet (see _verify/vmrun.lua's Vmrun.exec)" -->
```console
$ sleep 30 &
[1] 2
$ wait
$ echo done
done
```

## Errors

| Message | When |
| --- | --- |
| `sh: wait: <arg>: no such job` | the id named is not a number, or is not another job's id (fatal: it stops the script) |

<!-- verify: continue -->
```console
# wait 9
sh: wait: 9: no such job
# wait %9
sh: wait: %9: no such job
```

## Who can run it

Anybody. `wait` can wait on any background job on the machine, whoever started it.

## See Also

- [[Command sleep]]
- [[Command jobs]]
- [[Command fg]]
- [[Commands Shell and Processes]]

## Not verified yet

That `wait` really holds the prompt until a real background job finishes: this harness has no clock ticking between calls to let a background `sleep` run out on its own, so it cannot show the pause itself (see the skip block above).

<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSVM.lua:1632-1659; 42/media/lua/shared/CeroSec/OS/CeroSecOSVM.lua:4033-4049; 42/media/lua/shared/CeroSec/OS/CeroSecOSShell.lua:829 -->
