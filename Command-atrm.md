# Command atrm

`atrm` takes a job out of the queue before it runs.

## Usage

```text
atrm <job>...
```

## Example

<!-- verify: fresh user=root -->
```console
$ echo halt | at 04:00
job 1 at Wed Jun 16 04:00:00 1993
```

<!-- verify: continue -->
```console
$ atrm 1
$ atq
$ atrm 1
atrm: 1: no such job
```

## Errors

| Message | When |
| --- | --- |
| `atrm: <n>: no such job` | no job with that number, or it is already gone |
| `atrm: <n>: Operation not permitted` | somebody else's job, and you are not root |

Several job numbers on one line are each judged on their own: one missing job does not stop the others from being removed.

## Who can run it

Any account may remove its own jobs; only root may remove another account's.

## See Also

- [[Commands Scheduling]]
- [[Command at]]
- [[Command atq]]
- [[Scheduling with cron and at]]

<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSShell.lua:3860-3890 -->
