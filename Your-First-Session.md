# Your First Session

Ten commands to try the first time you are sitting at a logged-in prompt.

This page picks up right after [[Your First Computer]]: you are logged in
and looking at a prompt that ends in `$` (or `#` if you are an
administrator). Every example below was actually run against the real
CeroSec engine, logged in as `admin` on a brand new machine
<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSUsers.lua:487-496 -->.
Unfamiliar words (session, prompt, home directory...) are in [[Glossary]].

## 1. Who am I, and where am I

`whoami` prints the account you are logged in as; `pwd` prints the
directory you are standing in
<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSShell.lua:833,768 -->.
An ordinary account's prompt starts in its own home directory.

<!-- verify: fresh user=admin -->
```console
$ whoami
admin
$ pwd
/home/admin
```

## 2. Look around

`ls` lists a directory; add `-la` to also see hidden entries and the detail
(owner, group, size, date) for each
<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSShell.lua:745 -->. A brand
new home directory is empty except for the two entries every directory has:
itself (`.`) and its parent (`..`).

<!-- verify: continue -->
```console
$ ls -la
drwxr-x---  admin  admin       0  Jan  1 00:00  .
drwxr-xr-x  root   root        1  Jan  1 00:00  ..
```

## 3. Make a directory, and move into it

`mkdir` creates a directory; `cd` changes which one you are standing in
<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSShell.lua:753,669 -->.
Both commands print nothing at all when they succeed, which is normal: a
Unix command that has nothing to report stays silent.

<!-- verify: continue -->
```console
$ mkdir notes
$ cd notes
$ pwd
/home/admin/notes
```

## 4. Put text in a file

`echo` prints its arguments; on its own that just goes to the screen, but
`>` after a command sends its output into a file instead, replacing
whatever was in it
<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSShell.lua:692 -->.

<!-- verify: continue -->
```console
$ echo hello, county > greeting.txt
$ cat greeting.txt
hello, county
```

`cat` prints a file's contents to the screen
<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSShell.lua:665 -->.

## 5. Confirm it is there

<!-- verify: continue -->
```console
$ ls
greeting.txt
```

## 6. Ask the machine what a command does

`man <command>` prints a one-line description and the exact way to type
that command, for any command that exists
<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSShell.lua:752 -->.

<!-- verify: continue -->
```console
$ man cat
cat - print a file
usage: cat [file]...
```

## 7. See the full list of commands

`help` lists every command in `/bin`, one per line, with a short
description
<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSShell.lua:730 -->. The
real list is long enough that it is not reprinted here in full; run `man
help` for the one-line version, or `help` itself at a real prompt to see
everything.

<!-- verify: continue -->
```console
$ man help
help - list the commands in /bin
usage: help
```

## 8. Leave

`exit` logs the current account out and returns the terminal to
`login:`
<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSShell.lua:705 -->.

<!-- verify: skip reason="exit hands the harness an unhandled 'exit' control; there is nothing left to diff once the session ends" -->
```console
$ exit
```

## What just happened

You made a directory, wrote a file into it, read it back, and asked the
machine to describe two of its own commands, all as an ordinary account in
its own home directory. Nothing here touched anyone else's files: `notes`
and `greeting.txt` exist only under `/home/admin`, the account's own home
<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSUsers.lua:487-496 -->.

## Not verified yet
The exact wording Kahlua (the game's own Lua) would print for these same
commands has not been separately checked against `tests/kahlua-run.sh`; the
commands used on this page (shell built-ins, `cat`, `echo`, redirection)
are ordinary string and table operations that the mod's own Kahlua notes
say are unaffected, but that has not been re-run here.

## See Also
- [[Your First Computer]]
- [[Shell Basics]]
- [[Command Index]]
- [[Glossary]]
