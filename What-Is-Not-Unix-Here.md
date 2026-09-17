# What Is Not Unix Here

The exceptions to "this behaves like a real 1993 Unix," checked here against
the code and not just against the in-game manual page of the same name.

If you have never used a Unix, you can skip this page; nothing here is a
warning you need before you start.

## Not a Unix command at all

`help` was never a real command. There is no `man -k` (`apropos`) on this
machine either, because both want a database of descriptions the disk has no
room for. What `help` gives you instead is a listing of what is actually in
`/bin`, which is why a machine somebody has been deleting commands from has a
shorter `help` than a fresh one.

<!-- verify: fresh user=root -->
```console
$ hash
hash: command not found
```

`hash` really is gone: it was CeroSec's own name for hashing a string, and it
was renamed `mkpasswd` before this release so nothing looked like a Unix
command that never existed.

<!-- verify: continue -->
```console
$ mkpasswd secret abc123
$cs1$abc123$2efe5d189082eb42e214b8879d4a83af
```

`dev` is not Unix either, and could not be: no Unix ever had a door or a
light switch to open. It is the everyday face of `/dev`, and everything it
does can be done with `cat` and a `>` redirect instead. See
[[Controlling Devices]].

<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSShell.lua:867-903 -->

## The editor

`edit` is a full-screen editor under the name 4.3BSD gave to a *line* editor.
The real `edit(1)` was `ex` in its friendly mode, one line at a time; this one
is a buffer on the glass with Tab to save and Escape to leave. What it should
really be called is `vi`, and `vi` is four thousand lines of C this disk does
not have room for. See [[The Editor]].

<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSShell.lua:882-887 -->

## sudo

`sudo` behaves the way it did in 1993, which is also the reason it is on this
list: it was real for the year (Bob Coggeshall and Cliff Spencer wrote it in
1980) and was still not part of Unix. It is here the way it was there, an
add-on that `/etc/sudoers` decides who may use.

<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSShell.lua:888-893 -->

`sudo cd` used to be a silent no-op on this machine (before this release's
`SYSTEM_VERSION 18`), the kind of bug a docs page might still describe. The
code now refuses it outright, the way real `sudo` refuses any word that is
not a program:

<!-- verify: continue -->
```console
$ sudo cd /root
sudo: cd: command not found
```
<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSShell.lua:5130-5144 -->

## jobs

`jobs` lists the background jobs on the whole **machine**, not the ones your
own shell started: one book of them per computer, four to a computer.
Walking away and coming back later, or somebody else sitting down at the same
machine, still sees them. This is kept on purpose (it is what lets a
survivor pick up what the last one left running), and stopping one is still
Unix's own rule: yours, or root's.

This cannot be shown as a replayed example: a real background job needs the
server-side scheduler in `SCeroSecJobs.lua`, and `vmrun.exec` stops the
moment a job backgrounds (`job.spawn ~= nil`) rather than filing it in the
shared book. Written here from the code alone.

<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSShell.lua:894-899 -->

## more

`more` reads a **line** where a real one reads a single key, because this
console has one typing line and Enter is what sends it. `read -n 1` has the
same shape for the same reason.

<!-- verify: continue -->
```console
$ more /etc/motd
CeroSec OS 1.0 -- unauthorized access is prohibited.
```
<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSShell.lua:901-905 -->

## cu and the radio

`cu -l /dev/radio0` opens a **line**, `cu(1)`'s own flag, but the line here is
a radio and not a modem's serial port. A real `cu` is handed a tty and reads
`/etc/remote` to know what is behind it; neither exists on this disk, so the
TNC command set and its banner line are this machine's own invention.

This cannot be shown as a replayed example either: the radio device and its
TNC banner need a world radio object, and `vmrun` has no world (see
`_verify/README.txt`).

<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSShell.lua:906-913 -->

## See Also

- [[Known Debts]]
- [[The Editor]]
- [[Files and Permissions]]
- [[Command Index]]
- [[In-Game Manuals]]
- [[Glossary]]
