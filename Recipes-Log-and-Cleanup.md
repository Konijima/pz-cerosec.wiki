# Recipes: Log and Cleanup

Copy-paste scripts for keeping logs and scratch files under control with
[[Scheduling with cron and at]]. See [[Recipes Scheduling]] for the basic
nightly/weekly/`at` recipes these build on.

## A timestamped log entry

<!-- verify: fresh user=root -->
```console
# pwd
/root
```
<!-- verify: file=/root/heartbeat.sh -->
```sh
#!/bin/sh
echo $(date +%Y-%m-%d_%H:%M) alive >> /root/heartbeat.log
```
<!-- verify: continue -->
```console
# chmod +x /root/heartbeat.sh
# ./heartbeat.sh
# cat /root/heartbeat.log
1993-06-15_12:00 alive
```

Put this on a crontab line and every run appends one more line, so
`/root/heartbeat.log` becomes a record of every time it fired:

    */15 * * * * /root/heartbeat.sh

<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOS.lua:633-663 -->

## Rotating a log

A log that only ever grows will hit the 4096-byte file ceiling (see
[[Script Limits]]). Move it aside once a day and start a fresh one:

<!-- verify: continue -->
```console
# pwd
/root
```
<!-- verify: file=/root/rotate.sh -->
```sh
#!/bin/sh
if [ -f /root/app.log ]; then
  mv /root/app.log /root/app.log.old
fi
echo $(date +%Y-%m-%d) log-started > /root/app.log
```
<!-- verify: continue -->
```console
# echo old-entry > /root/app.log
# chmod +x /root/rotate.sh
# ./rotate.sh
# cat /root/app.log
1993-06-15 log-started
# cat /root/app.log.old
old-entry
```

    0 0 * * * /root/rotate.sh

<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSCron.lua:174 -->

## Deleting old scratch files

`find` has no `-mtime` on this machine (see [[Commands Files]]), so
"old" has to mean "matches this name", not "older than N days". A
script that always writes to the same throwaway name can still clean
up after itself:

<!-- verify: continue -->
```console
# pwd
/root
```
<!-- verify: file=/root/cleanup.sh -->
```sh
#!/bin/sh
find /root -name 'scratch-*' -exec rm {} \;
```
<!-- verify: continue -->
```console
# echo x > /root/scratch-1
# echo y > /root/scratch-2
# chmod +x /root/cleanup.sh
# ./cleanup.sh
# ls /root/scratch-1
ls: /root/scratch-1: no such file
```

    0 3 * * * /root/cleanup.sh

Not verified yet: whether `find -exec` on more files than fit in one
batch still removes every match in a single pass; the harness caps how
many `find -exec` calls run per turn (`FIND_EXEC_BATCH`), which two
files is too few to exercise.

<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSShell.lua:3589-3632 -->

## A weekly job

`@weekly` is `0 0 * * 0`, midnight on Sunday:

    @weekly /root/backup.sh

is exactly the same crontab line as:

    0 0 * * 0 /root/backup.sh

<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSCron.lua:166-176 -->

## Reading what a job left behind

A cron or at job's own output never reaches a screen; it goes to the
account's mail (see [[Scheduling with cron and at]]). After a job has
run, read it with `mail`:

<!-- verify: continue -->
```console
# pwd
/root
```
<!-- verify: file=/root/noisy.sh -->
```sh
#!/bin/sh
echo backup-finished
```
<!-- verify: skip reason="cronFire (the code path that mails a job's stdout) only runs from CeroSecJobs.cronPass/atPass on the server tick; vmrun has no server tick to drive it, so this page cannot replay a real cron mail, only the script's own output" -->
```console
# mail
```

<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSCron.lua:430-453 -->


## See Also

- [[Recipes Scheduling]]
- [[Scheduling with cron and at]]
- [[Commands Scheduling]]
- [[Script Limits]]
