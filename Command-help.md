# Command help

`help` lists every command in `/bin`, with its one-line description, then the words that belong to the shell itself and have no file behind them at all. No 1993 Unix had a command quite like this one: the real `man -k` wanted a `whatis` database this machine has no room for, so `help` lists `/bin` instead. A machine whose `/bin` has been cut down gets a shorter `help`.

## Usage

```text
help
```

## Options

None.

## Example

<!-- verify: fresh user=root -->
```console
$ help
CeroSec OS commands:
 [        evaluate an expression
 arp      show the cards on the wire
 at       run commands once, at a time you name
 atq      list the jobs waiting to run
 atrm     take a waiting job out of the queue
 cat      print a file
 chgrp    change a file's group
 chmod    change a file's mode
 chown    change a file's owner
 clear    clear the screen
 cp       copy a file or a tree
 crontab  list, edit or drop your crontab
 cu       call another machine, or open a line
 cut      cut out selected parts of each line
 date     print the date and time
 dev      list and work the devices
 df       report disk space
 echo     print its arguments
 edit     edit a file
 env      print the environment
 false    do nothing, unsuccessfully
 find     walk a tree and print what is in it
 grep     find a pattern in files
 groupadd make a group
 groupdel remove a group
 groups   print an account's groups
 halt     switch the machine off
 head     print the first lines of a file
 help     list the commands in /bin
 hostname print or set the machine's name
 id       print an account and its groups
 ifconfig show the network interfaces
 kill     stop a job
 last     list the logins on this machine
 ln       make a symbolic link
 ls       list a directory
 mail     read your mail, or send a message
 man      describe a command
 mkdir    make a directory
 mkpasswd hash a string the way a password is
 more     show a file a screenful at a time
 mount    list the filesystems, or mount one
 mv       move or rename a file
 newfs    put a filesystem on a disk
 passwd   change a password
 ping     see whether a machine answers
 printf   print a formatted string
 ps       list every job on this machine, and its cpu
 pwd      print the working directory
 rcp      copy a file to or from another machine
 reboot   restart the machine
 rlogin   log in on another machine
 rm       remove a file or a directory
 rsh      run one command on another machine
 ruptime  list the machines on the wire
 rwho     list who is logged in on them
 sh       run a script
 shutdown switch the machine off
 sleep    wait for a number of seconds
 sort     sort lines
 su       become another user
 sudo     run a command as root
 tail     print the last lines of a file
 tar      store files in one archive
 tee      copy the input to the screen and to files
 test     evaluate an expression
 touch    create a file, or stamp it
 tr       translate or delete characters
 true     do nothing, successfully
 umount   unmount a filesystem
 uniq     drop repeated lines
 uptime   show how long the machine has been up
 useradd  add an account
 userdel  remove an account
 usermod  set an account's supplementary groups
 w        show who is logged in and what they are doing
 wall     write a line to every terminal
 wc       count lines, words and bytes
 which    find a command on PATH
 who      list who is logged in here
 whoami   print the current user
 redirect output with > file or >> file
shell words (no file in /bin):
 if then elif else fi for while until do done case esac cd .
 export exit fg jobs wait read shift break continue history
 type
```

A machine whose `/bin` is empty (every command file deleted) answers instead:

```text
help: no commands in /bin: the system is damaged.
help: switch the computer off and on to repair it.
```

## Errors

The "system is damaged" pair above is the only failure `help` has, and it only happens if `/bin` itself has been emptied out.

## Who can run it

Anybody.

## See Also

- [[Commands System]]
- [[Command man]]
- [[Command type]]
- [[In-Game Manuals]]

<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSShell.lua:1098-1150 -->
