# Command at

`at` queues commands to run once, at a time you name.

## Usage

```text
at HH:MM | at -l | at -r <job>...
```

## Options

| Option | Meaning |
| --- | --- |
| `-l` | list the queue (the same as `atq`) |
| `-r <job>...` | remove one or more queued jobs (the same as `atrm`) |

## Example

<!-- verify: fresh user=root -->
```console
$ echo halt | at 04:00
job 1 at Wed Jun 16 04:00:00 1993
$ at -l
1  Wed Jun 16 04:00:00 1993
```

`at` reads the commands to run from its standard input, never from a fourth word on the line: there is no keyboard behind an `&` job or a cron line, so a pipe is at's own rule here too, exactly as at(1)'s manual page says ("at reads commands from standard input"). `at HH:MM` with nothing piped into it prints the usage line, the same answer every other command that reads a pipe gives with none.

If the time named has already passed today, the job is queued for tomorrow. Unlike cron, a job whose time has already gone by when the machine comes back on still runs; nothing is dropped the way an unlucky cron minute is.

## Errors

| Message | When |
| --- | --- |
| `at: usage: at HH:MM \| at -l \| at -r <job>...` | a wrong shape of arguments |
| `at: no commands` | the pipe was empty |
| `at: input too large` | the piped script is too big |
| `at: queue full` | the at queue has no room left |

## Who can run it

Any account. The queue itself is root's and 700, and `at` is the one program that reaches into it on an account's behalf, exactly as `crontab` reaches `/var/spool/cron`.

## See Also

- [[Commands Scheduling]]
- [[Command atq]]
- [[Command atrm]]
- [[Scheduling with cron and at]]

<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSShell.lua:3812-3938; 42/media/lua/shared/CeroSec/OS/CeroSecOSCron.lua:520-659 -->
