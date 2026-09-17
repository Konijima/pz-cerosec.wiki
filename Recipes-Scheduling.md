# Recipes: Scheduling

Root does the typing below (the prompt shows `#`); an ordinary account
works the same way for its own crontab, just without root's password-free
login. See [[The Terminal]] ("Copy and paste") for how pasting into the
game actually works, and [[Scheduling with cron and at]] for the syntax
these recipes use. A script pasted into the editor still has to fit both of
its ceilings: 60 columns a line, 4096 bytes a file (see [[The Editor]]).

## Something every night

Back up a notes file with a script, then let cron run it every night at
four.

**1. Make a notes file to back up.** Logged in as root, type this at the
prompt:

<!-- verify: run fresh user=root -->
```sh
echo my-notes > notes.txt
```

Nothing is printed: that means it worked.

**2. Write the backup script.** Type `edit backup.sh` to open the editor
on a new file.

<!-- verify: skip reason="edit puts the terminal into its own control ('edit'), which the harness cannot step through keystroke by keystroke; the file it produces is staged directly below instead" -->
```console
# edit backup.sh
```

Paste this into the editor:

<!-- verify: file=/root/backup.sh -->
```sh
#!/bin/sh
cp notes.txt notes.bak
```

Press Tab to save, then Escape to leave the editor. If it asks "Save
modified buffer? (y/n)" first, that only means Escape came before Tab:
answer `y`.

<!-- src: 42/media/lua/shared/CeroSec/CeroSecDefs.lua:1459-1462;1537-1559 -->

**3. Make it executable, then try it once.** Back at the prompt:

<!-- verify: run continue -->
```sh
chmod +x backup.sh
./backup.sh
```

Nothing is printed either time: that means both worked. Check the backup
landed:

<!-- verify: run continue -->
```sh
cat notes.bak
```
<!-- verify: expect -->
```text
my-notes
```

**4. Put it on cron.** Type `crontab -e`. This opens the same editor, on
your own crontab this time.

<!-- verify: skip reason="crontab -e opens the in-terminal editor (the edit control); vmrun's checkrunner does not answer interactive controls yet" -->
```console
# crontab -e
0 4 * * * /root/backup.sh
```

Type that one line, press Tab to save, Escape to leave. The harness cannot
drive the editor's keystrokes, but it can prove what a saved crontab reads
back as, once it is on disk:

<!-- verify: file=/var/spool/cron/root -->
```sh
0 4 * * * /root/backup.sh
```
<!-- verify: run continue -->
```sh
crontab -l
```
<!-- verify: expect -->
```text
0 4 * * * /root/backup.sh

```

The five fields are minute, hour, day of month, month, day of week: `0 4 *
* *` means "at 4:00, every day".

<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSCron.lua:144-176;456-517 -->

## A reminder in an hour

`at` takes a clock time, not an offset, so check the clock first, then
schedule the job for a time later.

**1. Check the time.**

<!-- verify: run fresh user=root -->
```sh
date
```
<!-- verify: expect -->
```text
Tue Jun 15 12:00:00 1993
```

**2. Schedule a reminder for one o'clock.**

<!-- verify: run continue -->
```sh
echo check-the-generator | at 13:00
```
<!-- verify: expect -->
```text
job 1 at Tue Jun 15 13:00:00 1993
```

<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSCron.lua:625-655 -->

## A weekly job

`@weekly` is short for `0 0 * * 0`, midnight on Sunday. On a crontab line
(installed the same way as the nightly job above):

    @weekly /root/backup.sh

means exactly the same as:

    0 0 * * 0 /root/backup.sh

<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSCron.lua:166-176 -->

## See Also

- [[Recipes Log and Cleanup]]
- [[Scheduling with cron and at]]
- [[Commands Scheduling]]
- [[Script Limits]]
