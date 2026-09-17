# Permissions

Who is allowed to touch what on a CeroSec machine's disk. For the tree itself, see [[Files and Folders]].

## Owner, group and mode

Every file, directory and link has one owner, one group, and a mode of three
digits: what the owner may do, what the group may do, and what everybody else
may do. `ls -l` prints all three as the type letter and nine `rwx` letters, in
that order.

<!-- verify: fresh user=root -->
```console
$ mkdir ok
$ chmod 640 ok
$ ls -l /root
drw-r-----  root   root        0  Jun 15 12:00  ok
```

The type letter is `d` for a directory, `l` for a symbolic link, `c` for a
device, and `-` for a plain file.

<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSFS.lua:127-145 -->

A fresh file or directory belongs to its own owner's own name as its group
(the "primary group" every account has without a line in `/etc/group`), so a
new file starts shared with nobody until somebody says otherwise with
`chgrp`. A new directory is `755` and a new file is `644` unless the command
that made it says otherwise.

<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSFS.lua:55-83 -->

### What `r`, `w` and `x` mean

On a **file**: `r` lets you read it, `w` lets you write it, `x` lets you run
it as a program.

On a **directory**: `r` lets you list what is in it, `w` lets you create or
remove entries in it, `x` lets you walk *through* it to reach something
inside (so `cd`, and reaching a file below it, need `x` even when you never
list the directory itself).

`root` may always read and write anything. The one exception is running a
program (`x`): even root needs at least one of the three `x` bits set on a
file (owner's, group's or other's) to run it, and always has `x` on a
directory.

<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSFS.lua:104-125 -->

## chmod

`chmod` takes either three octal digits or a symbolic clause, the same as any
Unix from this machine's year.

<!-- verify: continue -->
```console
$ chmod 700 ok
$ ls -l /root
drwx------  root   root        0  Jun 15 12:00  ok
$ chmod u+x,g+r ok
$ ls -l /root
drwxr-----  root   root        0  Jun 15 12:00  ok
```

A symbolic clause is `[ugoa]` (user, group, other, all; missing means all)
then `+`, `-` or `=`, then any of `rwx`. Clauses are comma separated and
applied left to right on top of the mode the file already wears; `a=` with no
letter after it is the only way to clear a mode to `000` in this grammar.

<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSShell.lua:1970-1994 -->

Only the file's owner, or root, may `chmod` it.

## chown and chgrp

`chown` gives a file to a different account; `chgrp` gives it to a different
group. Both need the file's owner or root, and the account or group named
must already exist.

<!-- verify: continue -->
```console
$ chgrp sudo ok
$ ls -l /root
drwxr-----  root   sudo        0  Jun 15 12:00  ok
```
<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSShell.lua:1996-2039 -->

<!-- verify: skip reason="chown needs a second account created with useradd; shown as fact from the code above, not replayed a second time on this page" -->

A group that gets deleted afterwards leaves its name dangling on the file;
`ls -l` still prints it, the same as any real Unix.

## Not verified yet

- The exact wording `ls -l` gives for a dangling group after `groupdel`; the
  claim above is from the file's own header comment, not a replayed example.

## See Also

- [[Files and Folders]]
- [[Commands Files]]
- [[Commands Users and Groups]]
- [[Glossary]]
