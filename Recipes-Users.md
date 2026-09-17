# Recipes: Users

Small, copy-and-paste jobs for accounts and groups. All of them are run as root (or with `sudo` in front, if you are already an admin). See [[Commands Users and Groups]] for the commands themselves.

## Make an account for a friend

<!-- verify: fresh user=root -->
```console
$ useradd newguy
useradd: newguy: created
useradd: set a password with passwd newguy
```

`useradd` alone never sets a password: the account starts with an empty one, and the message says so. Run `passwd newguy` right after and answer its two prompts (`New password:`, `Retype new password:`) to close that door before anyone else finds it.

<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSShell.lua:5347-5431 -->

## Give a friend sudo through wheel

Being an admin on this machine means being in the `wheel` group; the shipped `/etc/sudoers` already grants root to anyone in it. Do it at account creation:

<!-- verify: fresh user=root -->
```console
$ useradd -G wheel dave
useradd: dave: created
useradd: set a password with passwd dave
$ id dave
uid=dave flag=admin groups=dave,wheel,sudo
```

Or add it to an account that already exists. Remember `-G` **sets the whole list**, so name every group the account should keep, not just `wheel`:

<!-- verify: continue -->
```console
$ groups dave
dave wheel sudo
$ usermod -G wheel dave
$ id dave
uid=dave flag=admin groups=dave,wheel,sudo
```

<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSShell.lua:5501-5531 (usermod);
     42/media/lua/shared/CeroSec/OS/CeroSecOSShell.lua:5531-5571 (id) -->

## Take sudo away without deleting the account

The reverse of the recipe above: `usermod -G` with a list that leaves `wheel` out.

<!-- verify: continue -->
```console
$ usermod -G dave
usermod: usage: usermod -G group[,group...] login
```

<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSShell.lua:5497-5501 -->

`usermod -G` never accepts an empty list on purpose (see [[Command usermod]]), so put the account back in its own name-group, or whatever ordinary groups it should keep, and simply leave `wheel` off:

<!-- verify: continue -->
```console
$ groupadd crew
$ usermod -G crew dave
$ id dave
uid=dave flag=user groups=dave,crew
```

<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSShell.lua:5571 (groupadd) -->

## Share a folder between two accounts

Make a group, put both accounts in it, then hand the folder to that group.

<!-- verify: fresh user=root -->
```console
$ useradd alice
useradd: alice: created
useradd: set a password with passwd alice
$ useradd bram
useradd: bram: created
useradd: set a password with passwd bram
$ groupadd shared
$ usermod -G shared alice
$ usermod -G shared bram
$ mkdir /home/shared
$ chgrp shared /home/shared
$ chmod 770 /home/shared
$ id alice
uid=alice flag=user groups=alice,shared
$ id bram
uid=bram flag=user groups=bram,shared
```

`770` gives the owner and the group full run of the folder and shuts everyone else out; either account can now read and write inside `/home/shared`. See [[Files and Permissions]] for what the three digits mean.

<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSShell.lua:2023 (chgrp);
     42/media/lua/shared/CeroSec/OS/CeroSecOSShell.lua:1974 (chmod) -->

## Remove an account cleanly

<!-- verify: fresh user=root -->
```console
$ useradd tempguy
useradd: tempguy: created
useradd: set a password with passwd tempguy
$ ls /home
admin    tempguy
$ userdel -r tempguy
userdel: tempguy: removed
$ ls /home
admin
```

Leave off `-r` and the home directory stays exactly where it was, now owned by a name the machine no longer knows; `ls -l` on it will say so honestly rather than pretending the files were never anyone's. `userdel` refuses outright if the account is logged in anywhere on the machine right now, or if you try it on `root`.

<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSShell.lua:5433-5497 -->

## See who is logged in right now

<!-- verify: fresh user=root -->
```console
$ w
 12:00PM  up 0 mins,  0 users,  load 0.00 0.00 0.00
USER     TTY      FROM        LOGIN@ IDLE  WHAT
```

Each row after the header is one live session: the account, which line it is on, where it came from, when it logged in, how long it has been idle, and what it is running (`-` at a bare prompt). `who` (see [[Commands Devices and Network]]) gives the same list without the load averages or the WHAT column.

<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSShell.lua:4575 -->

## See Also

- [[Commands Users and Groups]]
- [[Accounts and Login]]
- [[Files and Permissions]]

## Not verified yet

- The "make an account for a friend" and "share a folder" recipes stop short of typing an actual password: `passwd` needs two answers to a prompt the harness cannot supply yet, so only the command that gets you to that prompt is checked.
- "See who is logged in" is checked with only the account that ran `w` on the machine; a second, live session's row is not shown, because this harness has no second session behind it (see the Not Verified section of [[Commands System]]).
