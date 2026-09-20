# Glossary

Short definitions of the words this wiki and the machine's own commands use,
in alphabetical order.

- **admin / sudoer**: an account `/etc/sudoers` grants `sudo` to, either by being named there directly or by belonging to a group named there (`wheel` by default, though `wheel` ships empty). The factory `admin` account is a sudoer because it is named directly in `/etc/sudoers`, not because it is in `wheel` <!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSShell.lua:5420-5477;42/media/lua/shared/CeroSec/OS/CeroSecOSUsers.lua:622-798 -->. See [[Accounts and Login]], [[Commands Users and Groups]].
- **argument**: a word typed after a command's name, such as the `cat` in `man cat`. What each command accepts is its usage line, shown by `man`.
- **BIOS**: the five (or more) lines a computer prints the moment it is switched on, before `login:`. Written once per power-on by the server, so every player who looks at the same machine sees the same boot <!-- src: 42/media/lua/shared/CeroSec/CeroSecDefs.lua:874-892 -->. See [[Your First Computer]].
- **builtin**: a command the shell itself runs (`cd`, `exit`, `export`...), rather than a program it looks up in `/bin`. `help` lists both, in two separate groups <!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSShell.lua:731 -->. See [[Shell Basics]].
- **coax**: the cable that links nearby CeroSec machines directly to each other, CeroSec's answer to a wired local network. See [[Ethernet]].
- **command**: a word the shell can run: either a builtin or a file in `/bin`. `help` lists every one that exists on a machine <!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSShell.lua:731 -->. See [[Command Index]].
- **console**: the screen and keyboard built into the machine itself, as opposed to a session reached over coax, modem or radio from somewhere else. See [[Remote Sessions]].
- **cron**: the scheduler that runs a command at named times, read from an account's crontab. See [[Scheduling with cron and at]].
- **cwd (current working directory)**: the directory a session is "standing in" right now: what `pwd` prints, and where a relative path like `notes/hi.txt` is looked up from <!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSShell.lua:769 -->. See [[Your First Session]].
- **/dev**: the directory that stands for the building's own hardware: a door, a light, a curtain motor, an appliance, each as a file a command can read or write. Only wired hardware appears here when the sandbox option `CeroSec.HardwareRequired` is on. See [[The dev Directory]], [[Sandbox Options]].
- **directory**: a file that holds other files (and other directories) instead of text or data. `ls` lists one, `mkdir` makes one, `cd` moves into one.
- **exit status**: the number a command hands back when it finishes: `0` for success, anything else for a particular kind of failure. `true` and `false` are the two commands whose entire job is returning one of these <!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSShell.lua:709,824 -->.
- **file**: the general term for anything a directory can hold: an ordinary file of text or data, a directory itself, or a device under `/dev`.
- **floppy disk**: a removable disk a computer's drive can hold. Insert or eject one from the computer's own right-click menu, whether the machine is on or not <!-- src: 42/media/lua/client/CeroSec/CeroSecContextMenu.lua:60-64 -->. See [[Floppy Disks]].
- **gen** (device kind): a generator under `/dev`, switched on and off and reporting its fuel and condition; needs a Generator Switch fitted <!-- src: 42/media/lua/server/CeroSec/SCeroSecDevices.lua:686-702 -->. See [[Device Kinds]].
- **group**: a named set of accounts, used to decide who may do something a single account's own permissions don't cover, such as who counts as an administrator (`wheel`). See [[Commands Users and Groups]].
- **home directory**: the directory a session starts in right after login, and the one a person's own files live under: `/root` for `root`, `/home/<name>` for everyone else <!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSUsers.lua:487-496 -->.
- **hostname**: the name a machine calls itself, shown in its own shell prompt (`user@hostname:path$`) and settable with the `hostname` command. See [[Command Index]].
- **leaf**: one panel of a double door or a garage door. The machine works all the leaves of one opening as a single `door`, and a single `lock`. See [[Hardware Modules]].
- **lock** (device kind): a door's electric lock, thrown or drawn from `/dev`; needs an Electric Strike, and only on a door whose catch actually bites <!-- src: 42/media/lua/server/CeroSec/SCeroSecDevices.lua:642-644 -->. See [[Device Kinds]].
- **login**: the name typed at the `login:` prompt to say which account a session is for, and the whole act of typing that name and its password to start a session. See [[Accounts and Login]].
- **man page**: the description `man <command>` prints for one command: what it does, and its exact usage line <!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSShell.lua:753 -->.
- **module**: a physical piece of hardware (a magnetic contact, a relay, an electric strike, a door operator...) fitted to a door, window, lock or light so a computer can reach it under `/dev`. See [[Hardware Modules]], [[Sandbox Options]].
- **motd**: "message of the day": text a machine shows right after login, read from a file on the machine's own disk <!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSSystem.lua:453-457 -->.
- **password**: the secret typed at the `password:` prompt (never shown on screen) that proves an account belongs to whoever is typing <!-- src: 42/media/lua/shared/CeroSec/CeroSecDefs.lua:1125-1127 -->.
- **path**: a file's address in the filesystem, written with `/` between each directory, such as `/home/admin/notes/greeting.txt`.
- **permission / mode**: the rules on a file that decide who may read it, write it, or run it, set with `chmod` <!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSShell.lua:672 -->. See [[Files and Permissions]].
- **pipe**: a `|` between two commands, sending the first one's output straight into the second one's input, without a file in between. See [[Control Flow]].
- **prefilled**: a machine (or a floppy) that already has somebody's accounts, files, or programs on it the first time you find it, rather than a bare factory default. Controlled by the sandbox option `CeroSec.PrefilledMachines`. See [[Sandbox Options]], [[Prefilled Machines]].
- **premises**: the building (or address) a computer stands in. Several facts, such as root's password, are the same across every machine in the same premises <!-- src: 42/media/lua/shared/CeroSec/CeroSecContent.lua:76-85 -->, so a paper found anywhere in a building names something true of every machine in it.
- **prompt**: the line a shell prints while it is waiting for you to type a command: normally `user@hostname:path$` (or `#` for an administrator), but also the plain `login:` and `password:` prompts before a session starts <!-- src: 42/media/lua/shared/CeroSec/CeroSecDefs.lua:569-571,1125-1127 -->.
- **radio** (device kind): not a radio SET, but the machine's own read-only reading of a ham radio's aerial in the room, the ear a [[TNC|Radio and TNC]] listens through; needs no module at all <!-- src: 42/media/lua/shared/CeroSec/CeroSecModules.lua:1057-1062 -->. See [[Device Kinds]], and `rx` below for the set itself.
- **redirection**: sending a command's output somewhere other than the screen, with `>` (replace a file's contents) or `>>` (add to the end of it) <!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSShell.lua:693 -->. See [[Your First Session]].
- **root**: the one account with no permission restrictions on the machine at all: it can read, write, and run anything. On a factory machine its password is empty <!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSUsers.lua:487-496 -->.
- **rx** (device kind): a house radio SET a survivor can switch on and tune from `/dev`, an ordinary radio standing in a room, not the machine's own `radio` aerial reading; needs a Tuner Control <!-- src: 42/media/lua/shared/CeroSec/CeroSecModules.lua:1063-1068 -->. See [[Device Kinds]].
- **safehouse**: a vanilla Project Zomboid claim on a building that restricts who may enter it. With the sandbox option `CeroSec.SafehouseModules` on, it also restricts who may fit or remove a module on a fixture standing inside it. See [[Sandbox Options]].
- **sandbox option**: a setting chosen when a world is created (or read from its server settings) that changes how the mod behaves in that world. CeroSec has three: see [[Sandbox Options]].
- **sensor** (device kind): a dropped sensor head under `/dev`, reporting whatever it detects (e.g. motion); read-only, no module to fit <!-- src: 42/media/lua/server/CeroSec/SCeroSecDevices.lua:876-889 -->. See [[Device Kinds]].
- **session**: everything about being logged in: which account, which directory you are standing in, and any variables or functions the shell remembers, from login until `exit`. See [[Accounts and Login]].
- **shell**: the program that reads a typed line, works out what it means, and runs it: the thing behind every prompt. See [[Shell Basics]].
- **su / sudo**: `su <name>` becomes another account (asking for its password); `sudo <command>` runs one command as root instead, if the account running it is a sudoer <!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSShell.lua:787-788 -->. See [[Commands Users and Groups]].
- **TNC**: a terminal node controller, the piece of hardware that lets a machine talk over packet radio. See [[Radio and TNC]].
- **tv** (device kind): a television set under `/dev`, switched on and off and dialled to a channel; needs a Tuner Control <!-- src: 42/media/lua/shared/CeroSec/CeroSecModules.lua:1050-1062 -->. See [[Device Kinds]].
- **useradd**: the command that creates a new account (`useradd [-G group] login`), in the wording System V's own tool used in 1989 <!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSShell.lua:816-817 -->. See [[Commands Users and Groups]].
- **win** (device kind): a window's own magnetic catch under `/dev`, not the sash; read-only, needs a Magnetic Contact <!-- src: 42/media/lua/server/CeroSec/SCeroSecDevices.lua:779-786 -->. See [[Device Kinds]].
- **wtmp / last**: the record of who logged in and out of a machine and when, read back by the `last` command <!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSShell.lua:742 -->.

## See Also
- [[Your First Session]]
- [[Command Index]]
- [[Shell Basics]]
