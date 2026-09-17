# Command kill

`kill` asks the machine to stop a job. It is a request, not an instant end: the job is gone by the scheduler's next pass, not the instant `kill` returns.

## Usage

```text
kill <id>|%<n>
```

## Options

| Argument | Means |
| --- | --- |
| `<id>` | the job's own id, the number `ps` prints |
| `%<n>` | the slot `jobs` prints it in, in brackets |

Exactly one argument is required; `kill` takes no flags (no signal name or number, unlike a real kill(1) with several signals to choose from).

## Example

<!-- verify: fresh user=root -->
```console
# kill 9
kill: 9: no such job
```

<!-- verify: skip reason="killing a real background job needs a real '&' to exist; vmrun surfaces '&' as an unhandled 'job' control the harness cannot answer yet (see _verify/vmrun.lua's Vmrun.exec)" -->
```console
$ sleep 30 &
[1] 2
$ kill %1
$ jobs
```

## Errors

| Message | When |
| --- | --- |
| `kill: usage: kill <id>\|%<n>` | not exactly one argument, or it is not a number |
| `kill: <arg>: no such job` | no job with that id or slot, or it has already finished |
| `kill: <arg>: Operation not permitted` | the job belongs to another account and the caller is not root |

<!-- verify: continue -->
```console
# kill
kill: usage: kill <id>|%<n>
# kill abc
kill: abc: no such job
```

## Who can run it

Root may kill any job. An ordinary account may kill only its own jobs; trying to kill another account's job answers `Operation not permitted`, the same as a real kill(2). This rule exists because `shutdown +5` runs as one of root's own jobs, and an account that could kill it could switch the machine's own shutdown off.

## See Also

- [[Command jobs]]
- [[Command ps]]
- [[Command fg]]
- [[Commands Shell and Processes]]

## Not verified yet

The permission check against another account's job (`Operation not permitted`) is written from the code but needs a real background job owned by a second account, which the harness cannot stage without a real `&`; see the skip block above.

<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSVM.lua:3943-3985; 42/media/lua/shared/CeroSec/OS/CeroSecOSShell.lua:740 -->
