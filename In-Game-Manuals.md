# In-Game Manuals

CeroSec Systems shipped every machine with three books, and the machine itself can tell you about its own commands. This page covers both.

## The three volumes

CeroSec Systems' documentation was a set, not a single book: three items, one each.

| Item | Volume | Covers |
| --- | --- | --- |
| User's Guide | Volume 1 | The screen, the prompt, the disk and floppy drive, the editor, and the small tools. Written for someone who has never sat in front of one of these. |
| Admin's Guide | Volume 2 | Accounts, groups, `sudo`, the system files, and the devices. |
| Programmer's Guide | Volume 3 | Everything past that. |

An older, single "the manual" item still exists in some saves from before the set of three; opening it converts it into the User's Guide the moment you read it, and it is not a fourth book anyone else in the world has.

<!-- src: 42/media/lua/shared/CeroSec/CeroSecManualUser.lua:26-30;42/media/lua/shared/CeroSec/CeroSecManualAdmin.lua:38;42/media/lua/shared/CeroSec/CeroSecManualProgrammer.lua:33;42/media/lua/client/CeroSec/CeroSecManualMenu.lua:27-70 -->

## Reading a book

Right-clicking one of the three books in your inventory offers "Read the [book's own title]"; double-clicking it does the same thing. Both paths open the same reader, a two-page spread like a book lying open, one leaf a page at a time. A page that runs long spills onto a continuation page rather than getting cut off, but the writer, not the reader, decides where each authored page ends.

Text that starts two spaces in on a line is a screen example: it is shown in the machine's own monospaced font, is never wrapped or trimmed, and must fit within the sixty columns the actual glass has, because a shell line broken across two rows on the page would be a shell line you would mistype at the real prompt.

<!-- src: 42/media/lua/client/CeroSec/CeroSecManualMenu.lua:154-270;42/media/lua/shared/CeroSec/CeroSecManualBook.lua:28-51 -->

## man, from the terminal

Once logged in, `man name` prints a short entry for any command the machine actually has: its one-line description and its usage form. This is not a fixed, hard-coded list of pages; `man` looks the name up as a real file in `/bin`, the same directory the shell resolves every command name against:

<!-- verify: fresh user=root -->
```console
$ man ls
ls - list a directory
usage: ls [-1laACF] [path]
```

Four names are documented the same way even though they have no file in `/bin` at all: `cd`, `exit`, `jobs`, and `wait`. These are words the shell itself understands (a program cannot move the shell that ran it, so there is nothing an executable named `cd` could ever have contained), and `man` says exactly that:

<!-- verify: continue -->
```console
$ man cd
cd - change the working directory
usage: cd [dir]
a word of the shell itself: no file in /bin
```

Because `man` is reading a real file, it follows whatever is actually on the disk. A command `root` has deleted from `/bin`, or made unreadable with `chmod`, has no manual entry any more on that machine, whatever a fresh one would say:

<!-- verify: continue -->
```console
$ rm /bin/ls
$ man ls
man: ls: no manual entry
```

<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSShell.lua:4593-4626 -->

## help, and the full list

`help` prints the same information for every command in `/bin` all at once, again read live off the directory rather than off a fixed table, followed by the shell's own built-in words. This build ships just over a hundred documented commands and words in total (81 files in `/bin` plus 25 shell words, per a fresh machine's `help`), and a full dump does not belong on this page; run `help` yourself, or see the [[Command Index]] on this wiki for the browsable list.

<!-- src: vmrun `help` on a fresh machine -->

<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSShell.lua:1098-1130 -->

**Not verified yet:** whether there is a distinct physical "book" item beyond the four textures already named (`Item_CeroSecManual`, `Item_CeroSecManualUser`, `Item_CeroSecManualAdmin`, `Item_CeroSecManualProgrammer`); nothing in the code suggests a fifth form, but the item and loot tables themselves were not audited page by page for this wiki page.

## See Also
- [[The Terminal]]
- [[Command Index]]
- [[Accounts and Login]]
- [[Glossary]]
