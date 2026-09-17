# The Floppy Disks of the World

**Spoiler warning:** this page lists what is actually printed on the floppy disks you find lying around Knox County. If you would rather be surprised, stop reading here.

One sentence: the eleven real disk labels the game can hand you, and how a "late" one fills itself in.

## How a disk gets its label

Every physical floppy that shows up in loot starts out blank; the loot tables only decide that a floppy-shaped item exists, nothing about what's on it. The label and the filesystem on it are rolled the instant the item is actually created, weighted so that **17 out of every 100** floppies come out as one of the eleven real disks below; the rest are genuinely blank.

<!-- src: 42/media/lua/server/CeroSec/CeroSecFloppyLoot.lua:65-90,152; 42/media/lua/shared/CeroSec/CeroSecContent.lua:1934-2052,3978-4031 -->

## The eleven labels

| Label | Look | What's on it |
| --- | --- | --- |
| UTILITIES | Printed, `CeroSec UTILITIES 1.0` | Two small building-automation programs: turn the lights off, and check which door is open. |
| BBS LIST | Handwritten sticker | Board phone numbers to call, a list of ham radio callsigns heard (not numbers you can dial), and a short README. |
| WARDIALER | Printed, `NIGHTLINE DIALER 1.2` | No actual auto-dialer program; instead it explains the manual method for working through a range of numbers by hand. |
| GAMES | Printed, `SHAREWARE GAMES 2.1` | A guess-the-number game, hangman, and a small five-room text adventure. |
| BBS | Printed, `BBS SYSOP KIT 1.0` | Five programs and a README for running your own one-machine bulletin board. |
| HOME AUTOMATION | Printed, `CeroSec HOME 1.0` | Six programs for running a building's lights and doors, and a README on installing them with cron. |
| BACKUP | Handwritten | A stranger's backed-up home directory: a diary, unsent letters, family phone numbers. |
| CEROSEC OS 1.0 DIST | Printed, `CeroSec OS 1.0 DIST` | The in-fiction install media: the machine's manual pages and the programs that restore a system. |
| LEDGER | Handwritten | A small shop's books, kept in whole cents, with a script that totals a column. |
| PERSONAL | Handwritten | Someone's private disk: unsent letters, a to-do list, a recipe, a poem, a handful of phone numbers. |
| RADIO LOG | Handwritten | A ham radio club's packet log: stations heard over the past week, the net schedule, and their own callsign. |

Each handwritten disk has a few different wordings of the same idea depending on who supposedly wrote it; the label and the story stay consistent for that copy of the disk.

<!-- src: 42/media/lua/shared/CeroSec/CeroSecContent.lua:2056-3491 -->

## When BBS LIST is "late"

Of the eleven, only BBS LIST ships with a file that is deliberately unfinished: `NUMBERS.TXT`, the board phone numbers. A freshly rolled copy of it just says nothing has been written on that side yet, because a floppy manufactured as loot doesn't know where in the world it is.

The first time that disk is put into any machine, the game fills `NUMBERS.TXT` in for real, using the phone numbers of whatever telephone exchange that machine actually belongs to. After that first fill it is left alone for good: the game only ever overwrites the placeholder text itself, so if you've already written your own numbers over it, nothing touches it again. In effect, the numbers on any given copy of BBS LIST are the numbers of wherever it was first plugged in, for good.

<!-- src: 42/media/lua/shared/CeroSec/CeroSecContent.lua:2090-2128,3799-3830,3899; 42/media/lua/server/CeroSec/SCeroSecNet.lua:1001-1027; 42/media/lua/server/CeroSec/SCeroSecSystem.lua:1403 -->

## Not verified yet

The catalogue also has a true blank entry and one label, `CEROSEC DIAGNOSTICS`, that the code only ever hands out from the mod's developer debug window, never from ordinary loot; it isn't included above since a player can't actually find it in a normal game.

## See Also

- [[Floppy Disks]]
- [[Prefilled Machines]]
- [[Notes and Passwords]]
