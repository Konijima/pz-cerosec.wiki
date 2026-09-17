# Command Index

Every command on this machine, derived straight from the code: `/bin` on a
brand new machine (what `ls /bin` and `help` show) checked against
`CeroSecOS.commands`, the shell's own table of what each word runs.

**81 commands live in /bin.** `help`'s own listing (the lines between
"CeroSec OS commands:" and its closing "redirect output with..." note) has
exactly 81 entries, the same 81 words `ls /bin` prints. They are what a
survivor sees with `help`, what `which` finds on `PATH`, and what this table
lists. A further **6 words are registered in the shell's command table but
have no file in /bin at all** (`cd`, `exit`, `fg`, `jobs`, `type`, `wait`):
the shell calls them directly as words rather than looking them up, the same
way `cd` has since it stopped being a program. That makes **87 entries in
`CeroSecOS.commands`** (counted directly with `pairs()` over the live table
under `_verify/vmrun.lua`): 81 + 6. And **25 words belong to the shell's
grammar and are not commands in any sense** (`if`, loops, `read`, and the
rest, listed under "shell words" by `help`): the second table below. Six of
those 25 (`cd`, `exit`, `fg`, `jobs`, `type`, `wait`) are the same fileless
commands counted above; the other 19 are pure grammar with no entry in
`CeroSecOS.commands` at all.

## Commands (81 in /bin, plus the 6 registered words with no file)

| Command | What it does | Group | Page |
| --- | --- | --- | --- |
| `arp` | show the cards on the wire | [[Commands Devices and Network]] | [[Command arp]] |
| `at` | run commands once, at a time you name | [[Commands Scheduling]] | [[Command at]] |
| `atq` | list the jobs waiting to run | [[Commands Scheduling]] | [[Command atq]] |
| `atrm` | take a waiting job out of the queue | [[Commands Scheduling]] | [[Command atrm]] |
| `cat` | print a file | [[Commands Files]] | [[Command cat]] |
| `cd` | change the working directory (no file in /bin) | [[Commands Files]] | [[Command cd]] |
| `chgrp` | change a file's group | [[Commands Files]] | [[Command chgrp]] |
| `chmod` | change a file's mode | [[Commands Files]] | [[Command chmod]] |
| `chown` | change a file's owner | [[Commands Files]] | [[Command chown]] |
| `clear` | clear the screen | [[Commands System]] | [[Command clear]] |
| `cp` | copy a file or a tree | [[Commands Files]] | [[Command cp]] |
| `crontab` | list, edit or drop your crontab | [[Commands Scheduling]] | [[Command crontab]] |
| `cu` | call another machine, or open a line | [[Commands Devices and Network]] | [[Command cu]] |
| `cut` | cut out selected parts of each line | [[Commands Text]] | [[Command cut]] |
| `date` | print the date and time | [[Commands System]] | [[Command date]] |
| `dev` | list and work the devices | [[Commands Devices and Network]] | [[Command dev]] |
| `df` | report disk space | [[Commands Files]] | [[Command df]] |
| `echo` | print its arguments | [[Commands Text]] | [[Command echo]] |
| `edit` | edit a file | [[Commands Files]] | [[Command edit]] |
| `env` | print the environment | [[Commands System]] | [[Command env]] |
| `exit` | log out (no file in /bin) | [[Commands System]] | [[Command exit]] |
| `[` | evaluate an expression | [[Commands Shell and Processes]] | [[Command test]] |
| `false` | do nothing, unsuccessfully | [[Commands Shell and Processes]] | [[Command false]] |
| `fg` | bring a background job to the front (no file in /bin) | [[Commands Shell and Processes]] | [[Command fg]] |
| `find` | walk a tree and print what is in it | [[Commands Files]] | [[Command find]] |
| `grep` | find a pattern in files | [[Commands Text]] | [[Command grep]] |
| `groupadd` | make a group | [[Commands Users and Groups]] | [[Command groupadd]] |
| `groupdel` | remove a group | [[Commands Users and Groups]] | [[Command groupdel]] |
| `groups` | print an account's groups | [[Commands Users and Groups]] | [[Command groups]] |
| `halt` | switch the machine off | [[Commands System]] | [[Command halt]] |
| `head` | print the first lines of a file | [[Commands Text]] | [[Command head]] |
| `help` | list the commands in /bin | [[Commands System]] | [[Command help]] |
| `hostname` | print or set the machine's name | [[Commands System]] | [[Command hostname]] |
| `id` | print an account and its groups | [[Commands Users and Groups]] | [[Command id]] |
| `ifconfig` | show the network interfaces | [[Commands Devices and Network]] | [[Command ifconfig]] |
| `jobs` | list the background jobs on this machine (no file in /bin) | [[Commands Shell and Processes]] | [[Command jobs]] |
| `kill` | stop a job | [[Commands Shell and Processes]] | [[Command kill]] |
| `last` | list the logins on this machine | [[Commands Devices and Network]] | [[Command last]] |
| `ln` | make a symbolic link | [[Commands Files]] | [[Command ln]] |
| `ls` | list a directory | [[Commands Files]] | [[Command ls]] |
| `mail` | read your mail, or send a message | [[Commands Scheduling]] | [[Command mail]] |
| `man` | describe a command | [[Commands System]] | [[Command man]] |
| `mkdir` | make a directory | [[Commands Files]] | [[Command mkdir]] |
| `mkpasswd` | hash a string the way a password is | [[Commands Users and Groups]] | [[Command mkpasswd]] |
| `more` | show a file a screenful at a time | [[Commands Text]] | [[Command more]] |
| `mount` | list the filesystems, or mount one | [[Commands Devices and Network]] | [[Command mount]] |
| `mv` | move or rename a file | [[Commands Files]] | [[Command mv]] |
| `newfs` | put a filesystem on a disk | [[Commands Devices and Network]] | [[Command newfs]] |
| `passwd` | change a password | [[Commands Users and Groups]] | [[Command passwd]] |
| `ping` | see whether a machine answers | [[Commands Devices and Network]] | [[Command ping]] |
| `printf` | print a formatted string | [[Commands Shell and Processes]] | [[Command printf]] |
| `ps` | list every job on this machine, and its cpu | [[Commands Shell and Processes]] | [[Command ps]] |
| `pwd` | print the working directory | [[Commands Files]] | [[Command pwd]] |
| `rcp` | copy a file to or from another machine | [[Commands Devices and Network]] | [[Command rcp]] |
| `reboot` | restart the machine | [[Commands System]] | [[Command reboot]] |
| `rlogin` | log in on another machine | [[Commands Devices and Network]] | [[Command rlogin]] |
| `rm` | remove a file or a directory | [[Commands Files]] | [[Command rm]] |
| `rsh` | run one command on another machine | [[Commands Devices and Network]] | [[Command rsh]] |
| `ruptime` | list the machines on the wire | [[Commands Devices and Network]] | [[Command ruptime]] |
| `rwho` | list who is logged in on them | [[Commands Devices and Network]] | [[Command rwho]] |
| `sh` | run a script | [[Commands Shell and Processes]] | [[Command sh]] |
| `shutdown` | switch the machine off | [[Commands System]] | [[Command shutdown]] |
| `sleep` | wait for a number of seconds | [[Commands Shell and Processes]] | [[Command sleep]] |
| `sort` | sort lines | [[Commands Text]] | [[Command sort]] |
| `su` | become another user | [[Commands Users and Groups]] | [[Command su]] |
| `sudo` | run a command as root | [[Commands Users and Groups]] | [[Command sudo]] |
| `tail` | print the last lines of a file | [[Commands Text]] | [[Command tail]] |
| `tar` | store files in one archive | [[Commands Files]] | [[Command tar]] |
| `tee` | copy the input to the screen and to files | [[Commands Text]] | [[Command tee]] |
| `test` | evaluate an expression | [[Commands Shell and Processes]] | [[Command test]] |
| `touch` | create a file, or stamp it | [[Commands Files]] | [[Command touch]] |
| `tr` | translate or delete characters | [[Commands Text]] | [[Command tr]] |
| `true` | do nothing, successfully | [[Commands Shell and Processes]] | [[Command true]] |
| `type` | say what a word is (no file in /bin) | [[Commands System]] | [[Command type]] |
| `umount` | unmount a filesystem | [[Commands Devices and Network]] | [[Command umount]] |
| `uniq` | drop repeated lines | [[Commands Text]] | [[Command uniq]] |
| `uptime` | show how long the machine has been up | [[Commands System]] | [[Command uptime]] |
| `useradd` | add an account | [[Commands Users and Groups]] | [[Command useradd]] |
| `userdel` | remove an account | [[Commands Users and Groups]] | [[Command userdel]] |
| `usermod` | set an account's supplementary groups | [[Commands Users and Groups]] | [[Command usermod]] |
| `w` | show who is logged in and what they are doing | [[Commands System]] | [[Command w]] |
| `wait` | wait for the background jobs (no file in /bin) | [[Commands Shell and Processes]] | [[Command wait]] |
| `wall` | write a line to every terminal | [[Commands System]] | [[Command wall]] |
| `wc` | count lines, words and bytes | [[Commands Text]] | [[Command wc]] |
| `which` | find a command on PATH | [[Commands System]] | [[Command which]] |
| `who` | list who is logged in here | [[Commands Devices and Network]] | [[Command who]] |
| `whoami` | print the current user | [[Commands System]] | [[Command whoami]] |

## Shell builtins (25, not commands at all)

These are the words `help` prints under "shell words (no file in
`/bin`)": nothing here is looked up on `PATH`, and none of them is in
`CeroSecOS.commands` except the six marked above.

**Control flow (12):** `if` `then` `elif` `else` `fi` `for` `while`
`until` `do` `done` `case` `esac`. Syntax the shell parses, not something
you run; see [[Control Flow]].

**Words with a usage line of their own (2):** `.` (read a file into this
shell: `. <file>`) and `export` (put a variable in the environment:
`export NAME[=value]...`). No page yet: see [[Shell Basics]].

**Words with no separate usage line (5):** `read`, `shift`, `break`,
`continue`, `history`. No page yet: see [[Shell Basics]].

Together with the 6 registered-but-fileless words above (`cd`, `exit`,
`fg`, `jobs`, `type`, `wait`), that is the full 25. See [[Shell Basics]]
for what each one does.

## What this page checked, and what it found

`ls /bin` on a fresh machine and `help`'s own listing agree exactly: 81
names, all files, all owned by root at mode 755 (counted directly against a
`fresh user=root` machine under `_verify/vmrun.lua`, both `ls /bin`'s word
count and `help`'s command-list line count come to 81, not 84). Every one of
those 81 has an entry in `CeroSecOS.COMMAND_INFO`, so no file in `/bin` is
missing a usage line. `CeroSecOS.commands` (the table the shell actually
calls into, counted with `pairs()`) holds 87 entries: the 81 above, plus
`cd`, `exit`, `fg`, `jobs`, `type` and `wait`, which are real functions the
shell calls directly as words and never through `/bin`.

Every one of the 87 registered commands now has its own `Command-*.md`
page: `test` doubles as the page for `[`, so the count of pages (86 files
covering 87 command names) is one short of 87 only because of that alias.

## Missing pages

Checked at the end of this pass: every one of the 87 names in
`CeroSecOS.commands`, plus `[` (the `test` alias), resolves to an existing
`Command-*.md` file. The Files, Text, Users and Groups and System groups
were split into one page per command by other agents working the same
wave; nothing is outstanding.

<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOS.lua; 42/media/lua/shared/CeroSec/OS/CeroSecOSVM.lua; 42/media/lua/shared/CeroSec/OS/CeroSecOSShell.lua; verified live against _verify/vmrun.lua help/ls-bin/pairs(CeroSecOS.commands) -->
