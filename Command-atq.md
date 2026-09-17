# Command atq

`atq` lists the jobs waiting in the queue.

## Usage

```text
atq
```

## Example

<!-- verify: fresh user=root -->
```console
$ echo halt | at 04:00
job 1 at Wed Jun 16 04:00:00 1993
```

<!-- verify: continue -->
```console
$ atq
1  Wed Jun 16 04:00:00 1993
```

An ordinary account sees only its own jobs; root sees every job on the machine, the same rule `at -l` follows.

## Errors

| Message | When |
| --- | --- |
| `atq: usage: atq` | any argument at all |

## Who can run it

Any account.

## See Also

- [[Commands Scheduling]]
- [[Command at]]
- [[Command atrm]]
- [[Scheduling with cron and at]]

<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSShell.lua:3940-3946 -->
