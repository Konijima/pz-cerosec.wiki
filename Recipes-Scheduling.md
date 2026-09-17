# Recipes: Scheduling

Log in as root; your prompt ends with `#`. Each grey box below is
something to type or paste: use its copy button. See [[The Terminal]] for
how pasting into the game works.

## Something every night

Back up a notes file with a script, then let cron run it every night at
four, using [[Scheduling with cron and at]]'s crontab syntax.

**1. Make a notes file to back up.**

<!-- verify: run fresh user=root -->
```sh
echo my-notes > /root/notes.txt
```

Nothing is printed: that means it worked.

**2. Write the backup script.**

<!-- verify: run skip reason="edit puts the terminal into its own control ('edit'), which the harness cannot step through keystroke by keystroke; the file it produces is staged directly below instead" -->
```sh
edit /root/backup.sh
```

Paste this into the editor. Use full paths in a script that cron runs:

<!-- verify: file=/root/backup.sh -->
```sh
#!/bin/sh
cp /root/notes.txt /root/notes.bak
```

Press Tab to save, then Escape to leave the editor. If it asks "Save
modified buffer? (y/n)" first, that only means Escape came before Tab:
answer `y`.

<!-- src: 42/media/lua/shared/CeroSec/CeroSecDefs.lua:1459-1462;1537-1559 -->

**3. Make it executable, then try it once.**

<!-- verify: run continue -->
```sh
chmod +x /root/backup.sh
/root/backup.sh
```

Nothing is printed either time: that means both worked. Check the backup
landed:

<!-- verify: run continue -->
```sh
cat /root/notes.bak
```

You should see:

<!-- verify: expect -->
```text
my-notes
```

**4. Open your crontab.**

<!-- verify: run skip reason="crontab -e opens the in-terminal editor (the edit control); vmrun's checkrunner does not answer interactive controls yet" -->
```sh
crontab -e
```

**5. Type this line in the editor:**

<!-- verify: file=/var/spool/cron/root -->
```sh
0 4 * * * /root/backup.sh
```

Press Tab to save, then Escape to leave.

**6. Check that cron has it:**

<!-- verify: run continue -->
```sh
crontab -l
```

You should see:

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

You should see:

<!-- verify: expect -->
```text
Tue Jun 15 12:00:00 1993
```

Your date and time will differ. Pick a time later than what you see, in
the game's own clock, not the real world's: see [[Scheduling with cron and
at]].

**2. Schedule a reminder for one o'clock.**

<!-- verify: run continue -->
```sh
echo "echo check-the-generator" | at 13:00
```

You should see:

<!-- verify: expect -->
```text
job 1 at Tue Jun 15 13:00:00 1993
```

**3. At one o'clock, read it.**

<!-- verify: run skip reason="mail delivery for a fired cron/at job needs a clock tick vmrun does not drive; see CeroSecJobs.lua's cronPass/atPass" -->
```sh
mail
```

Cron mails a fired job's own output to the account that scheduled it,
header and all. The mailbox holds:

```text
From cron  Tue Jun 15 13:00:00 1993
Subject: Cron <root@ksp-wiki-01> echo check-the-generator

check-the-generator
```

<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSCron.lua:438-453;883-926; 42/media/lua/server/CeroSec/SCeroSecJobs.lua:444-481 -->

## A weekly job

`@weekly` is short for `0 0 * * 0`, midnight on Sunday. Follow steps 4 to 6
above, with this line instead:

```text
@weekly /root/backup.sh
```

which means exactly the same as:

```text
0 0 * * 0 /root/backup.sh
```

<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSCron.lua:166-176 -->

## See Also

- [[Recipes Log and Cleanup]]
- [[Scheduling with cron and at]]
- [[Commands Scheduling]]
- [[Script Limits]]
- [[The Editor]]
