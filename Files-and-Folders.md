# Files and Folders

How a CeroSec machine's disk is laid out: the fresh tree, paths, links and disk limits. For who may touch what, see [[Permissions]].

## A fresh machine

Every computer ships with the same tree. Nothing you see below is chosen at
random; it is built by one function every time a machine is switched on for
the first time.

<!-- verify: fresh user=root -->
```console
$ ls -l /
drwxr-xr-x  root   root       81  Jan  1 00:00  bin
drwxr-xr-x  root   root        1  Jan  1 00:00  dev
drwxr-xr-x  root   root        8  Jan  1 00:00  etc
drwxr-xr-x  root   root        1  Jan  1 00:00  home
drwxr-xr-x  root   root        0  Jan  1 00:00  mnt
drwx------  root   root        0  Jan  1 00:00  root
drwxr-xr-x  root   root        1  Jan  1 00:00  usr
drwxr-xr-x  root   root        4  Jan  1 00:00  var
```

- `/bin` holds every command the shell can run. Deleting one really removes it;
  a machine somebody has been cutting down has a shorter `help`.
- `/etc` holds the machine's own records: `passwd`, `group`, `sudoers`,
  `hostname`, `motd`, `issue`, `hosts`, `hosts.equiv`.
- `/home/<name>` is made the moment an account is made; `/root` is root's own,
  closed to everybody else.
- `/dev` is where the machine's devices live while a command is running (see
  [[The dev Directory]]).
- `/mnt` is where a floppy is mounted, empty until one is (see
  [[Floppy Disks]]).
- `/usr/local/bin` is empty on a fresh machine; it is the second half of the
  shell's search path, for anything a survivor puts there himself.
- `/var/log`, `/var/mail` and `/var/spool` hold the machine's logs, mail and
  crontab spool.

<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSState.lua:17-70 -->

## Absolute and relative paths

An absolute path starts with `/` and is read from the very top of the tree. A
relative path is read from wherever you already are, which `pwd` always tells
you.

<!-- verify: continue -->
```console
$ pwd
/root
$ mkdir ok
$ ls -l /root
drwxr-xr-x  root   root        0  Jun 15 12:00  ok
```

`..` is the parent of the directory you are in and `.` is the directory
itself, the same as everywhere else on this machine's ancestors.

## Links

`ln` on this machine only ever makes a symbolic link: there is no `-s`-less
form. A symbolic link is always mode `777` (the bits on a link are never
read, here or on a real machine) and its target is kept exactly as typed,
unchecked, because a link to a file that does not exist yet is still a link
somebody meant to make.

<!-- verify: continue -->
```console
$ ln -s /etc/motd greeting
$ ls -l /root
lrwxrwxrwx  root   root    greeting -> /etc/motd
drwxr-xr-x  root   root        0  Jun 15 12:00  ok
$ cat greeting
CeroSec OS 1.0 -- unauthorized access is prohibited.
```
<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSFS.lua:65-75; 42/media/lua/shared/CeroSec/OS/CeroSecOSShell.lua:1911-1962 -->

There is no hard link on this machine (`ln` without `-s` is refused with its
own usage line). A real one is a second name for the same file; this
machine's state is copied by recursion whenever the game saves it, and a
second name copied that way becomes a second, independent file the moment
that happens. This is a known, declared limit and not an oversight.

<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSShell.lua:923-935 -->

## Disk limits

`df` shows both ceilings a write can hit: the bytes used and the nodes (files
plus directories) used, on the hard disk and on a mounted floppy.

<!-- verify: continue -->
```console
$ df
Filesystem   Size   Used  Avail  Use%
hda         65536   2805  62731    5%
nodes         512    109    403   22%
```
<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSShell.lua:2076-2131 -->

The numbers behind those columns:

| Ceiling | Value | What it bounds |
| --- | --- | --- |
| Disk size | 65536 bytes | everything on the hard disk together |
| Nodes | 512 | files and directories on the hard disk together |
| One file | 4096 bytes | the largest a single file may be |
| One name | 32 characters | one path component (`mkdir`, `touch`, and so on) |
| Path depth | 16 | components below `/` |

<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOS.lua:135-177 -->

A name over the ceiling is refused at the moment it is typed:

<!-- verify: continue -->
```console
$ mkdir aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa
mkdir: aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa: invalid name
```

## Not verified yet

- Whether a name exactly at the 32-character ceiling is accepted (only one
  character over it was tested here).

## See Also

- [[Permissions]]
- [[Commands Files]]
- [[Commands Users and Groups]]
- [[Floppy Disks]]
- [[The dev Directory]]
- [[Glossary]]
