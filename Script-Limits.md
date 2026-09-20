# Script Limits

Every real machine has ceilings on what a script can do, so that one script
cannot make the machine unusable for everyone else. This page names this
machine's numeric ceilings and what happens when a script meets one. See
[[What the Shell Lacks]] for the constructs a real `sh` has that this one
does not.

## Processor time

Every job (a script, or a command typed at the prompt) is only allowed to
sit on the processor continuously for 300 seconds of real time; time spent
asleep, waiting on a `read`, or held back by the screen does not count
against it. Past that, the machine kills the job outright with `killed:
cpu limit`.

Separately, every pass the server takes gives the whole county 200 steps
of work, shared round robin across every machine with a job; no single
machine may take more than 100 of them. A heavier script does not get
more of the machine, it just takes longer wall-clock time to get its
share.

<!-- src: 42/media/lua/shared/CeroSec/CeroSecDefs.lua:691-692 -->


Not verified yet by this wiki's harness: this scheduling happens in the
server's own tick loop (`SCeroSecJobs.lua`, once a game minute), not inside
the engine calls the harness drives directly, so an infinite loop cannot be
made to print `killed: cpu limit` here. The numbers and the message above
are quoted straight from the source cited below.

<!-- src: 42/media/lua/shared/CeroSec/CeroSecDefs.lua:691,755; 42/media/lua/server/CeroSec/SCeroSecJobs.lua:817-823; 42/media/lua/server/CeroSec/SCeroSecJobs.lua:698-702 -->

## How much of a running job a save keeps

A job that is still running when the world is saved is written into its
machine's saved state, and there is a ceiling on how much that may hold: 24576
bytes for one job, and 2048 tables for all of a machine's jobs together. A job
past either is left out of the save, with a line in the mod's log that says
why, and so does a job the book has no room left for. The copy a load leaves
on the state for a server that is stopped with nobody on it (see
[[Machines and Power]]) is held to the same two ceilings, so it can never be
larger than what a save would have written.

<!-- src: 42/media/lua/shared/CeroSec/CeroSecDefs.lua:818-819; 42/media/lua/server/CeroSec/SCeroSecJobs.lua:2048-2118,2154-2170 -->

## Nesting depth

A script may nest `if`, `for`, `while`, `until` and `case` up to 16 levels
deep. Past that, it is refused before it ever runs, at the moment the
script is parsed.

<!-- verify: fresh user=root -->
```console
# pwd
/root
```
<!-- verify: file=/root/deep16.sh -->
```sh
#!/bin/sh
if true; then
if true; then
if true; then
if true; then
if true; then
if true; then
if true; then
if true; then
if true; then
if true; then
if true; then
if true; then
if true; then
if true; then
if true; then
echo deep-ok
fi
fi
fi
fi
fi
fi
fi
fi
fi
fi
fi
fi
fi
fi
fi
```
<!-- verify: continue -->
```console
# chmod +x /root/deep16.sh
# ./deep16.sh
deep-ok
```

<!-- verify: file=/root/deep17.sh -->
```sh
#!/bin/sh
if true; then
if true; then
if true; then
if true; then
if true; then
if true; then
if true; then
if true; then
if true; then
if true; then
if true; then
if true; then
if true; then
if true; then
if true; then
if true; then
echo too-deep
fi
fi
fi
fi
fi
fi
fi
fi
fi
fi
fi
fi
fi
fi
fi
fi
```
<!-- verify: continue -->
```console
# chmod +x /root/deep17.sh
# ./deep17.sh
deep17.sh: line 17: too deeply nested
```

<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSScript.lua:67,924-925 -->

## Call depth

A separate ceiling covers how deep functions may call each other (or a
script may `.` itself): 64 frames on the job's own call stack. A function
that calls itself hits this in a few steps, and the machine's own words for
it are the same as for nesting too far:

<!-- verify: fresh user=root -->
```console
# pwd
/root
```
<!-- verify: file=/root/rec.sh -->
```sh
#!/bin/sh
r() {
  r
}
r
```
<!-- verify: continue -->
```console
# chmod +x /root/rec.sh
# ./rec.sh
rec.sh: line 2: too deeply nested
```

<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSVM.lua:65,855-858 -->

## Variables and words

One variable's value, and one word after expansion, may not exceed 1024
bytes.

<!-- verify: fresh user=root -->
```console
# x=aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa
sh: word too large
# echo done1
done1
```

A shell function's own SOURCE text (as typed or written to a file) is
capped at 1024 bytes too, and a shell may not hold more than 16 functions
at once.

<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSVM.lua:255; 42/media/lua/shared/CeroSec/OS/CeroSecOSScript.lua:69-78 -->

## Pipeline stages

A pipeline may have at most 8 stages.

<!-- verify: fresh user=root -->
```console
# echo x | cat | cat | cat | cat | cat | cat | cat | cat | cat
sh: too many stages
```

<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSScript.lua:84,956-957 -->

## File size

A file on this machine, script or otherwise, may not hold more than 4096
bytes; this is the whole filesystem's own ceiling, the same one the
in-game editor enforces on you as you type (see [[The Editor]]), and it
applies just the same to a script brought in from a floppy rather than
typed at the keyboard.

<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOS.lua:136 -->


## See Also

- [[What the Shell Lacks]]
- [[Shell Basics]]
- [[Control Flow]]
- [[Scheduling with cron and at]]
