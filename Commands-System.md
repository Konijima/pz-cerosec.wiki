# Commands: System

Commands about the machine itself: the screen, the clock, the session, and switching the machine off.

| Command | What it does |
| --- | --- |
| [[Command clear]] | clear the screen |
| [[Command date]] | print the date and time |
| [[Command env]] | print the environment |
| [[Command exit]] | log out |
| [[Command halt]] | switch the machine off |
| [[Command help]] | list the commands in /bin |
| [[Command hostname]] | print or set the machine's name |
| [[Command man]] | describe a command |
| [[Command reboot]] | restart the machine |
| [[Command shutdown]] | switch the machine off, now or later |
| [[Command type]] | say what a word would run |
| [[Command uptime]] | show how long the machine has been up |
| [[Command w]] | show who is logged in and what they are doing |
| [[Command wall]] | write a line to every terminal |
| [[Command which]] | find a command on PATH |

## See Also

- [[Shell Basics]]
- [[The Terminal]]
- [[Commands Users and Groups]]
- [[Commands Scheduling]]

## Not verified yet

- Every command that hands back a control instead of printed lines on success (`clear`, `exit`, `halt`, `reboot`, `shutdown now`, a successful `wall`) is shown from the code and marked `skip`: the harness has no screen, no power state and no second terminal to diff those against.
