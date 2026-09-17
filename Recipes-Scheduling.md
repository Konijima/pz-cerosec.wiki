# Recipes: Scheduling

Copy-paste scripts for [[Scheduling with cron and at]]. Each one fits
the editor's own ceilings: 60 columns a line, 4096 bytes a file (see
[[The Editor]]). Test a script by running it directly before you ever
put it in a crontab or hand it to `at`: a mistake in a script that only
runs at four in the morning is a mistake you find at four in the
morning. See [[Recipes Log and Cleanup]] for logging and housekeeping
jobs built on the same tools.

## Something every night

<!-- verify: fresh user=root -->
```console
# pwd
/root
```
<!-- verify: file=/root/backup.sh -->
```sh
#!/bin/sh
cp /root/notes.txt /root/notes.bak
```
<!-- verify: continue -->
```console
# echo my-notes > /root/notes.txt
# chmod +x /root/backup.sh
# ./backup.sh
# cat /root/notes.bak
my-notes
```

Add it to root's crontab to run every night at four:

    0 4 * * * /root/backup.sh

<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSCron.lua:144-176 -->

## A reminder in an hour

`at` takes a clock time, not an offset, so work out the time yourself
with `date`. Here it is noon and the reminder is wanted at one:

<!-- verify: fresh user=root -->
```console
# date
Tue Jun 15 12:00:00 1993
# echo check-the-generator | at 13:00
job 1 at Tue Jun 15 13:00:00 1993
```

<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSCron.lua:625-655 -->

## A weekly job

`@weekly` is `0 0 * * 0`, midnight on Sunday:

    @weekly /root/backup.sh

is exactly the same crontab line as:

    0 0 * * 0 /root/backup.sh

<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSCron.lua:166-176 -->


## See Also

- [[Recipes Log and Cleanup]]
- [[Scheduling with cron and at]]
- [[Commands Scheduling]]
- [[Script Limits]]
