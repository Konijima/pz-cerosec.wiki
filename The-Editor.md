# The Editor

`edit` opens a file in a full-screen buffer you type into directly, the
console's own screen editor.

## Opening a file

`edit <path>` on an existing file you may read opens it with the file's own
text already in the buffer. On a path that does not exist yet, but that you
could create, it opens an empty buffer instead. The machine hands the
terminal three things when you do: the path, the buffer's starting text, and
whether you may save it at all.

<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSShell.lua:5022-5063 -->

<!-- verify: skip reason="edit puts the terminal into its own control ('edit'), which the harness surfaces as an unhandled control and cannot step through keystrokes; a save's actual effect on disk is shown further down through a staged file instead" -->
```console
$ edit /root/notes.txt
```

If you may read a file but not write it, the buffer opens anyway, marked
read-only, so you can look at something without a way to damage it
(`/etc/motd`, owned by root and mode `644`, opened by an ordinary account,
opens this way: text filled in, `readonly = true`).

<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSShell.lua:5025-5041 -->

A path you have no permission to create at all is refused before the buffer
ever opens, the same as any other write on this machine:

<!-- verify: fresh user=survivor password=x -->
```console
$ edit /root/notes.txt
edit: /root/notes.txt: permission denied
```

## The screen

Twenty rows: a title bar (`EDIT <path>`, with `[modified]` or `[read-only]`
pinned to the right when either is true), seventeen rows of your text, a bar
naming the two keys, and one message line underneath for whatever the
machine last had to say.

<!-- src: 42/media/lua/shared/CeroSec/CeroSecDefs.lua:1458-1497 -->

## The keys

There are exactly two, because the editor only ever does two things:

| Key | Does |
| --- | --- |
| Tab | Save. Refused with a message on the line below if the file is read-only. |
| Escape | Leave. If the buffer has unsaved changes, asks "Save modified buffer? (y/n)" first; `y` saves and leaves, `n` leaves without saving, Escape again cancels the question. |

<!-- src: 42/media/lua/shared/CeroSec/CeroSecDefs.lua:1470-1473; 42/media/lua/shared/CeroSec/CeroSecDefs.lua:1548-1570 -->

This is nano's `^O`/`^X` under different keys, not `ex`, and the manual page
in the machine says so: see [[What Is Not Unix Here]]. Every other key
(letters, arrows, Backspace, Enter) is the vanilla text box's own editing,
not something this mod adds.

## Pasting a script in

There is no special paste command. You paste into the box with the normal
game shortcut (Ctrl+V on the platforms this mod ships on) the same as any
other text field; CeroSec adds nothing for it and gates nothing about it
except the length messages below. See "How players paste code" in the
wiki's own style notes if you are writing a recipe that walks someone
through this.

<!-- src: 42/media/lua/client/CeroSec/CeroSecTerminal.lua:270 -->

## The ceilings

Two limits, and they are not the same one:

- **A line is a screen line.** The editor does not wrap: the 61st character
  on a row is refused rather than folded onto the next one, with
  "Line too long: 60 characters" on the message line.
- **A file is 4096 bytes.** The same ceiling every file on this machine's
  hard disk has (`CeroSecOS.MAX_FILE_BYTES`). Past it the editor answers
  "Buffer full: 4096 bytes".

<!-- src: 42/media/lua/shared/CeroSec/CeroSecDefs.lua:1386-1390; 42/media/lua/shared/CeroSec/CeroSecDefs.lua:1530-1546 -->

A third number is cosmetic, not a ceiling: past 2000 typed characters the
editor starts showing "Buffer full: 2000 typed characters" on the message
line, as an early warning. Typing is NOT stopped there; the box's real
ceiling in edit mode is 4096 bytes, the same `CeroSec.EDIT_MAX_BYTES` as the
file ceiling above (`configureEntry` sets
`self.entry:setMaxTextLength(CeroSec.EDIT_MAX_BYTES)` in edit mode),
enforced together with the 60-character line rule.

<!-- src: 42/media/lua/shared/CeroSec/CeroSecDefs.lua:1392-1398; 42/media/lua/client/CeroSec/CeroSecTerminal.lua:646-660,1008-1013 -->

A script meant to be pasted into `edit` has to fit both of the editor's own
ceilings at once: every line at or under 60 characters, and the whole file
at or under 4096 bytes.

Deleting is never refused, even over a ceiling: the editor undoes a
keystroke that does not make things better, and a backspace always does,
because a buffer whose Backspace key stopped working on a bad line could
never be fixed from inside itself.

<!-- src: 42/media/lua/shared/CeroSec/CeroSecDefs.lua:1499-1524 -->

## What a save actually does

Tab writes the buffer through the same call every other write on this
machine goes through (`CeroSecOS.writeFile`); there is nothing editor-specific
about how the bytes land in the file. Staging a script this way (the way a
floppy or an `edit` session both eventually leave it) and then running it
shows the same file a save would produce:

<!-- verify: fresh user=root -->
```console
# pwd
/root
```
<!-- verify: file=/root/hello.sh -->
```sh
#!/bin/sh
echo hello from the editor
```
<!-- verify: continue -->
```console
$ chmod +x hello.sh
$ ./hello.sh
hello from the editor
$ cat hello.sh
#!/bin/sh
echo hello from the editor

```

## Without write permission

Opening a file you may read but not write shows it to you, read-only, rather
than refusing outright: this machine's editor never lets you type into a
buffer it can never save, but it also never hides a file's contents just
because you cannot change them.

## Not verified yet

- The exact on-screen sequence of a save and an Escape-with-unsaved-changes
  prompt: `edit` hands the terminal a control the harness cannot step
  through keystroke by keystroke (see the skip blocks above), so the
  save/ask/leave flow is described here from `CeroSecDefs.lua`'s
  `editKeyAction` and not from a replayed session.
- Whether a paste that already exceeds 4096 bytes when it lands (rather
  than being typed up to that point) is truncated or rejected outright by
  the vanilla widget itself; only the Lua-side ceilings above were checked
  here.

## See Also

- [[Files and Permissions]]
- [[What Is Not Unix Here]]
- [[Script Limits]]
- [[The Terminal]]
