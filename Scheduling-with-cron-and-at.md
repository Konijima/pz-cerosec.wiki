# Scheduling with cron and at

Two ways to make a command run later with nobody at the keyboard: `cron`
for something that repeats on a schedule, `at` for something that happens
once. See [[Recipes Scheduling]] for ready-to-paste scripts.

## The crontab format

A crontab line has five time fields and then a command: minute (0-59),
hour (0-23), day of the month (1-31), month (1-12), day of the week
(0-7, both 0 and 7 mean Sunday). `*` means "any value", a list is
comma-separated (`1,15`), a range uses a dash (`1-5`), and a step follows
a `*` or a range with a slash (`*/15`, `1-10/2`).

<!-- verify: fresh user=root -->
```console
# pwd
/root
```
<!-- verify: file=/var/spool/cron/root -->
```sh
0 4 * * * echo nightly-job
*/15 * * * * echo quarter-hour
```
<!-- verify: continue -->
```console
# crontab -l
0 4 * * * echo nightly-job
*/15 * * * * echo quarter-hour

```

When BOTH the day of the month and the day of the week are restricted
(neither is `*`), a line runs when EITHER matches, not only when both do:
`0 0 1 * 1` fires on the first of the month and every Monday.

<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSCron.lua:144-233,355-367 -->

## Shorthands

`@reboot`, `@yearly` (or `@annually`), `@monthly`, `@weekly`, `@daily`
(or `@midnight`) and `@hourly` replace the five fields. `@reboot` is not
a time at all: see "The machine's clock" below.

<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSCron.lua:166-176 -->

## A bad line

`crontab -e` refuses to install a file with a bad line in it, naming the
file, the line, and which field is wrong.

<!-- verify: fresh user=root -->
```console
# pwd
/root
```
<!-- verify: skip reason="checkCrontab's refusal is surfaced by the editor's save path (job.control == 'edit'), not by a plain command line the harness can drive" -->
```console
# crontab -e
"/var/spool/cron/root":1: bad minute
```

<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSCron.lua:176-181,342-346 -->

## `crontab -l` / `-e` / `-r`

There is no `-u`: an account only ever edits its OWN crontab. `-l` lists
it, `-e` opens it in [[The Editor]], `-r` deletes it. The file itself
lives at `/var/spool/cron/<account>`, a directory that is root's and
mode 700; `crontab` is the one command that is allowed to read or write
a file there on your behalf, the way a setuid program would on a real
Unix.

<!-- verify: fresh user=root -->
```console
# crontab -l
no crontab for root
```

<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSCron.lua:456-517 -->

## `at`, `atq`, `atrm`

`at` reads the commands to run from its standard input, which on this
machine means a pipe: `echo COMMAND | at HH:MM`. There is no keyboard
behind a command run this way, so `at 04:00` typed alone (nothing piped
into it) just prints its usage line.

<!-- verify: fresh user=root -->
```console
# echo halt-the-lights | at 04:00
job 1 at Wed Jun 16 04:00:00 1993
```

Only `HH:MM` is accepted (`at 04:00`), never a date or a relative offset
such as `at now + 1 hour`: if the time has already passed today, the job
is queued for that time TOMORROW.

`atq` (same as `at -l`) lists the queue; `atrm N` (same as `at -r N`)
removes job `N`. An ordinary account can only list and remove its own
jobs; root can remove anybody's.

<!-- verify: continue -->
```console
# atq
1  Wed Jun 16 04:00:00 1993
# atrm 1
# atq
```

<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSCron.lua:540-655; 42/media/lua/shared/CeroSec/OS/CeroSecOSShell.lua:4045-4186 -->

## The machine's clock

Both cron and at run on the GAME clock (Knox County time), not the real
wall clock behind the screen: "every day at four" means four in the
game's calendar, counted in game seconds, and a game where time is
sped up or slowed down speeds up or slows down the schedule with it.

<!-- src: 42/media/lua/server/CeroSec/SCeroSecJobs.lua:486-489 -->

## While the machine is off

`cron` and `at` behave differently once the machine has been switched
off and comes back on:

- `cron` only fires a line for the CURRENT minute. A minute that came
  and went while the machine was off is gone: it does not run late and
  it does not run twice. The very first minute after a machine loads is
  never fired either, so a fresh boot cannot fire everything that was
  ever due.
- `at` catches up. A queued job is a promise to run once, so a job
  whose time passed while the machine was off runs as soon as the
  machine is back on, instead of being skipped.
- `@reboot` runs once when the machine actually comes up (the switch on
  the case, or the `reboot` command), never as a catch-up for a boot
  that was missed. Loading a saved world is not a boot, so it does not fire
  `@reboot` again: the jobs it started are saved and come back running (see
  [[Machines and Power]]). That includes a dedicated server that was started
  and stopped with nobody on it: its `@reboot` daemons are still there the next
  time somebody joins.

<!-- src: 42/media/lua/server/CeroSec/SCeroSecJobs.lua:486-500,564-621,2258-2276 -->

## Where the output goes

A cron or at job has no screen behind it, so anything it prints goes to
the account's mail instead, readable with `mail`. A job that prints
nothing still gets a message, headed "Null message body; hope that's
ok", so a silent job is still visible as having run.

<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSCron.lua:20-22,430-453,899-905 -->

## See Also

- [[Recipes Scheduling]]
- [[Commands Scheduling]]
- [[Control Flow]]
- [[Script Limits]]
