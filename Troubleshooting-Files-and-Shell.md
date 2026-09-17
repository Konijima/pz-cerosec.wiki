# Troubleshooting: Files and Shell

Symptom, cause, what to do, for permissions, missing commands, scripts, disk space and file listing. See [[Troubleshooting]] for the full symptom index.

## "Permission denied"

**Cause:** you tried to read, write, or run something the account you are
logged in as does not have the bit for, or you tried a command only root may
run.

<!-- verify: fresh user=root -->
```console
$ useradd alice
useradd: alice: created
useradd: set a password with passwd alice
# su alice
$ echo hi > /etc/newfile
echo: /etc/newfile: permission denied
```

<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSFS.lua:695;780;793;803;809-810;822;876;893;920;924;943 -->

The same message covers root-only commands (`hostname`, `useradd`, `passwd`
on someone else's account, and more), always for the same reason: the
account at the prompt is not allowed to do that
<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSShell.lua:1192;4645;4700;4779;4796;5348 -->.

**What to do:** log in as (or `su` to) an account that owns the file or has
the right group, or as root for anything root-only. See
[[Files and Permissions]].


## "command not found"

**Cause:** the shell walked every directory in `PATH`, left to right, and
none of them had a file by that name with the execute bit set for you
<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSShell.lua:5753-5784 -->.
A typo is the usual reason; an emptied `PATH` is the other one, since `PATH=`
means "look only in the current directory"
<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSShell.lua:5691-5693 -->.

<!-- verify: fresh user=root -->
```console
$ frobnicate
frobnicate: command not found
```

<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSShell.lua:6046;6069 -->

**What to do:** check the spelling with `which <name>` or `man <name>`, and
check `echo $PATH` if even ordinary commands stop working. See
[[Shell Basics]].


## A running script stops on its own

**Cause:** two different things can look like this, and they are not the
same.

- Every job shares the machine's per-tick budget with whatever else is
  running on it, so a busy machine makes a script slower, not longer than
  it needs to be, by spreading its steps over more ticks
  <!-- src: 42/media/lua/shared/CeroSec/CeroSecDefs.lua:668-669; 42/media/lua/server/CeroSec/SCeroSecJobs.lua:740;794;825-828 -->.
  This alone never kills a job.
- A job that runs for 300 continuous seconds of processor time with no wait
  in that time is killed outright, with the reason attached to the word
  `killed`:

```text
killed: cpu limit
```

<!-- src: 42/media/lua/shared/CeroSec/CeroSecDefs.lua:732; 42/media/lua/server/CeroSec/SCeroSecJobs.lua:697-710;820-821 -->

Plain `killed`, with no reason, is what the `kill` command itself leaves
behind
<!-- src: 42/media/lua/server/CeroSec/SCeroSecJobs.lua:813 -->.

**What to do:** a script that legitimately needs to run a long time should
sleep or wait somewhere in its loop rather than spin; a `killed: cpu limit`
means it never did. See [[Script Limits]].


## "disk full"

**Cause:** the hard disk holds 65536 bytes and 512 nodes total, machine-wide,
root included, and every write past either ceiling is refused rather than
half-written
<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOS.lua:147;167-168 -->.
A floppy has its own, much smaller ceiling of 4096 bytes
<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOS.lua:175 -->.

<!-- verify: fresh user=root -->
```console
$ df
Filesystem   Size   Used  Avail  Use%
hda         65536   2796  62740    5%
nodes         512    107    405   21%
```

A fresh machine already has some space taken by root's own files. To show the
disk actually filling up, `chunk.txt` below is a single file at the
per-file ceiling, 4096 bytes:

<!-- verify: file=/root/chunk.txt -->
```sh
aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa
```

<!-- verify: continue -->
```console
$ df
Filesystem   Size   Used  Avail  Use%
hda         65536   6892  58644   11%
nodes         512    108    404   22%
```

<!-- verify: continue -->
```console
$ for i in 1 2 3 4 5 6 7 8 9 10 11 12 13 14; do cp chunk.txt chunk$i.txt; done
```

<!-- verify: continue -->
```console
$ df
Filesystem   Size   Used  Avail  Use%
hda         65536  64236   1300   99%
nodes         512    122    390   24%
```

<!-- verify: continue -->
```console
$ cp chunk.txt over.txt
cp: over.txt: disk full
```

<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSFS.lua:708-709;846 -->

**What to do:** run `df`, then remove or shrink files with `rm`. Cron and a
floppy write fail the same way, with `disk full` and `floppy: disk full`
respectively
<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSCron.lua:779; 42/media/lua/shared/CeroSec/OS/CeroSecOSState.lua:449 -->.


## A file will not copy or link: "file too large"

**Cause:** a single file is capped at 4096 bytes regardless of how much room
is left on the disk; this is separate from the disk being full
<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSFS.lua:722-723;823 -->,
and `ln` enforces the same ceiling on its own
<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSShell.lua:1945 -->.

**What to do:** split the content into more than one file.


## `ls`, `cat` or `cd` says something is missing or the wrong kind

**Cause:** three distinct, plain messages, matched to what you asked for:

<!-- verify: fresh user=root -->
```console
$ ls /nope
ls: /nope: no such file
$ cat /etc
cat: /etc: is a directory
$ cd /etc/passwd
cd: /etc/passwd: not a directory
```

<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSShell.lua:1236;1312;1451 -->

**What to do:** re-check the path and whether it is a file or a directory
with `ls -l`.


## See Also
- [[Troubleshooting]]
- [[Files and Folders]]
- [[Permissions]]
