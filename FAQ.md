# FAQ

Short answers to the questions new players ask first. Each one links to the
page that goes deeper.

## Do I need to know real Unix to play this?

No. Every computer carries three in-game manuals (User, Admin, Programmer)
that you find and read like any book, from your inventory's right-click
menu, not by typing a command.
There is also a `man <command>` line inside the terminal itself, which gives
a one-line description and its usage for any single command.
See [[In-Game Manuals]].

<!-- src: 42/media/lua/client/CeroSec/CeroSecManualMenu.lua:7; 20-36; 42/media/lua/shared/CeroSec/OS/CeroSecOSShell.lua:4834-4864 -->

## What is root's default password?

Blank. A freshly provisioned machine's root account is created with an empty
password, the same as any other account whose password happens to be empty.
See [[Accounts and Login]].

<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSUsers.lua:491-497 -->

## How do I make an account for another survivor?

As root: `useradd [-G group[,group...]] login`. There is no `-m` flag,
because creating (or adopting) the account's home directory is not optional,
it happens as part of every `useradd`.
See [[Commands Users and Groups]].

<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSShell.lua:816-817; 5401-5415 -->

## Can I lose my files or progress on the computer?

The whole filesystem, users and all, is stored on the physical computer
object, saved with the world the same way any other piece of furniture is,
not on your character.
Your character dying does not touch it. What can wipe it is a debug **Reset**
of that one machine, or a repair after a genuinely broken filesystem; see
[[Troubleshooting]] and [[Self-Test and Diagnostics]].

<!-- src: 42/media/lua/server/CeroSec/SCeroSecObject.lua:413-430; 475 -->

## Does this work in multiplayer, or only singleplayer?

It is built for both. The engine's own logic runs only on the authoritative
side, meaning the server (a dedicated one, or the hidden local one
singleplayer always has), and several files explicitly branch between
singleplayer and multiplayer behaviour rather than assuming one or the other.
See [[Multiplayer and Servers]].

<!-- src: 42/media/lua/server/CeroSec/SCeroSecSystem.lua:1; 191; 282-285 -->

## Why is a command I remember from real Unix missing?

Because the mod's rule is to invent nothing: a command exists here only if a
real 1993 machine would have had it, and anything kept without a real-world
model is written down as a deliberate exception rather than left unexplained.
See [[What Is Not Unix Here]] for the full list of what was left out on
purpose.

<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSShell.lua:694 (edit, one such exception); docs/CONTRIBUTING.md:56-68 -->

## Can I paste code into the terminal or the editor?

Yes, with the platform's normal paste shortcut; the input line is a plain
game text box and CeroSec adds nothing special for pasting.
At the shell prompt the box's real ceiling is 240 characters, its line
buffer's own limit; in the editor the real ceiling is 4096 bytes ("Buffer
full: 2000 typed characters" past 2000 characters is only a warning
message, not a stop), and lines there are refused past 60 characters.
A short command pastes straight into the shell prompt; a script belongs in
the editor (`edit <file>`), where it must fit both ceilings. See
[[The Editor]].

<!-- src: 42/media/lua/client/CeroSec/CeroSecTerminal.lua:265-270; 42/media/lua/shared/CeroSec/CeroSecDefs.lua:1311,1421-1430 -->

## Why does the menu say "This has to be done from inside" on my door?

Because a door, window or curtain with a room on either face can only have a
module fitted, removed or wired from inside, so a stranger cannot strip your
front door from the pavement. A yard gate or fence door has no room on either
face, so it has no inside and takes a module from wherever you stand. See
[[Hardware Modules]].

<!-- src: 42/media/lua/shared/CeroSec/CeroSecModules.lua:1346-1379,1457-1476; 42/media/lua/shared/Translate/EN/Tooltip.json:12 -->

## Can a computer work a double door or a garage door?

Yes, since 0.6.0. Each is one `door` and one `lock` however many leaves it
has, and all the leaves move together. See [[Hardware Modules]].

<!-- src: 42/media/lua/shared/CeroSec/CeroSecModules.lua:906-958,1182-1184 -->

## Does the computer's clock follow the game's calendar?

Yes. It has no clock of its own; it reads the survivor's own in-game date and
time, so a file saved at four in the morning is stamped four in the morning
in whatever month the save is in.
It is not driven by your real-world wall clock at all.

<!-- src: 42/media/lua/server/CeroSec/SCeroSecSystem.lua:513-521 -->

## What happens if I lock myself out of every account?

There is no password-recovery command and no single-user mode. The BIOS can
repair a badly broken filesystem, but it deliberately never touches
`/etc/passwd`'s content or resets any password while doing so.
The only way back in is another account that still has admin rights, so
losing every one is permanent. See [[Accounts and Login]].

<!-- src: 42/media/lua/shared/CeroSec/CeroSecManualAdmin.lua:637-639 -->

## Can I actually break the computer, the way a bad command could in real Unix?

Yes, on purpose. `rm -r /bin` as root really does remove every command, and
nothing hard-codes root out of that; the protection this mod relies on is the
same one 1993 relied on, that root is supposed to know better.
A machine broken that way can usually be repaired from its BIOS; `/home` and
`/root` are never touched by that repair.
See [[Troubleshooting]].

<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSSystem.lua:4-11; 42/media/lua/shared/CeroSec/CeroSecManualAdmin.lua:634-639 -->

## Can two computers talk to each other?

Within the same building, yes, over a length of coax between them. Any two
machines on the same premises can also share one telephone line, one call at
a time, regardless of distance.
Both machines have to be switched on. See [[Networking Overview]].

<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSNet.lua:1-29; 42/media/lua/server/CeroSec/SCeroSecNet.lua:20-27 -->

## If I set up a cron job and log off, will it still run?

Only while that computer's part of the map stays loaded and the machine is
powered on. A minute that comes and goes while nobody is nearby, or while the
machine is off, is simply skipped, the way a real machine that was off at
4 AM never ran its own 4 AM job either.
See [[Scheduling with cron and at]].

<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSCron.lua:14-18 -->

## What is the CEROSEC DIAGNOSTICS floppy, and do I need it?

No, an ordinary player never sees it. It is a developer and admin tool that
checks the mod's own arithmetic and shell against known-good answers; it
never appears as loot and can only be handed out from the admin-only Debug
Window.
See [[Self-Test and Diagnostics]].

<!-- src: 42/media/lua/shared/CeroSec/CeroSecContent.lua:3340-3346; 3376 -->

## Something about my computer looks broken. Where do I look first?

[[Troubleshooting]] covers the specific symptoms: a machine that will not
turn on, a missing menu option, a rejected password, permission and command
errors, a full disk, and more, each with its real cause in the code.

## See Also
- [[Troubleshooting]]
- [[Self-Test and Diagnostics]]
- [[Computer Mod Compatibility]]
- [[Glossary]]
