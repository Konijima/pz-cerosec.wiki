# The Terminal

The window that opens when you use a computer: how big it is, what the keys do, and how to paste and copy.

## Size

The screen is 60 columns by 20 rows. When a line you are typing wraps onto a second row, the view shrinks by that many rows so the input line always has room under the last line printed.

<!-- src: 42/media/lua/shared/CeroSec/CeroSecDefs.lua:1570-1571;42/media/lua/client/CeroSec/CeroSecTerminal.lua:1267-1268 -->

## Typing and the prompt line

At an ordinary shell prompt, the input line takes up to 240 typed characters. That is a different, smaller ceiling than the one inside the editor (see [[The Editor]] and the note on pasting below); it belongs to this one text box.

<!-- src: 42/media/lua/shared/CeroSec/CeroSecDefs.lua:1268;42/media/lua/client/CeroSec/CeroSecTerminal.lua:660 -->

## History

Up and Down walk the logged-in account's own shell history, exactly as `~/.sh_history` remembers it: the window keeps no history of its own, and switching to a different account (`su`, a fresh login) resets it to that account's history.

<!-- src: 42/media/lua/client/CeroSec/CeroSecTerminal.lua:192-196;42/media/lua/client/CeroSec/CeroSecTerminal.lua:491-499 -->

## Tab: completion

Tab is free to the shell to use (the editor's Tab is bound to nano's ^O instead, and is not completion there). Pressing it sends the half-typed word and the cursor position to the machine, which answers with what the word could become:

- **First press:** completes as far as every match still agrees.
- **Second press, same word, several names still match:** prints the full list of candidates, packed into columns exactly the way `ls` packs a directory listing.

Nothing is guessed in the window itself; the machine's own filesystem and command table decide what a word may become.

<!-- src: 42/media/lua/client/CeroSec/CeroSecTerminal.lua:1143-1222 -->

## Escape (there is no Ctrl+C)

The game only ever hands a focused text box two keys: Escape and Tab. Every other key is either typed into the box directly or swallowed by the game itself, so there is no separate interrupt key like a real terminal's Ctrl+C. Escape stands in for it:

- If the machine is in the middle of something (a running job, a remote connection, a question being asked), Escape interrupts it. This is the "^C" of a 1993 terminal: it does not close anything.
- If the machine is idle at a shell prompt, Escape closes the window instead.
- **Exception:** at an idle prompt on a remote session (see [[Remote Sessions]]), Escape still means "give up on the connection", because there is a connection to hang up even though the local window has nothing running.

Which of the two behaviors applies is always the machine's own answer, never something the window guesses from what is printed on the screen (it cannot tell an ordinary prompt from a `passwd`-style question by looking at the text).

<!-- src: 42/media/lua/client/CeroSec/CeroSecTerminal.lua:1224-1265 -->

## Scrolling

The mouse wheel scrolls the screen back three rows per notch. Inside the editor the wheel does nothing to the view (the editor always follows the cursor, the way `nano` does) and the scroll is swallowed rather than passed to whatever is behind the window.

<!-- src: 42/media/lua/client/CeroSec/CeroSecTerminal.lua:1275-1284 -->

## Clicking the window

There is no click-to-select text anywhere in the terminal. A mouse press anywhere on the window (not just on the input line) does two things: it hands the keyboard back to the input box, and it settles your character back at the keyboard, sitting in the chair in front of the screen if there is one, or standing at the desk if there is not.

<!-- src: 42/media/lua/client/CeroSec/CeroSecTerminal.lua:576-608;42/media/lua/client/CeroSec/CeroSecTerminal.lua:775-802 -->

## Copy and paste

The input line and the editor are both a vanilla game text box (`ISTextEntryBox` wrapping `UITextBox2`), so pasting uses the engine's own paste handling; CeroSec adds nothing for it and cannot add a paste shortcut of its own.

- Paste with the normal game/OS shortcut (Ctrl+V on the platforms this mod ships on).
- At the shell prompt, the box's real ceiling is 240 typed characters (above). In the editor the box's real ceiling is 4096 bytes; "Buffer full: 2000 typed characters" past 2000 characters is only an early warning message, not a stop.
- The editor's own file limits are smaller and separate: 60 columns per line (no wrapping; a 61st character is refused) and 4096 bytes per file, the same 4096 as the box's own ceiling in edit mode. A script meant to be pasted into `edit` has to fit both.
- There is no confirmation dialog or "pasted" indicator beyond the character count changing.

<!-- src: 42/media/lua/client/CeroSec/CeroSecTerminal.lua:270;42/media/lua/shared/CeroSec/CeroSecDefs.lua:1378-1387;42/media/lua/client/CeroSec/CeroSecTerminal.lua:1011-1012 -->

**Not verified yet:** what a multi-line paste into the shell prompt does (no CeroSec code hooks a paste event; the vanilla box's own behaviour was not exercised here), whether a paste that already exceeds a box's ceiling the moment it lands is truncated or rejected outright, and the exact paste key or gesture on every platform this mod ships on.

## clear

`clear` wipes the screen without switching the machine off or ending your session; it is one of the shell's ordinary commands. It hands back a `clear` control for the terminal WINDOW to act on (there is nothing in the OS core's own state for it to change), so vmrun cannot replay it:

<!-- verify: skip reason="clear returns a control for the terminal window to wipe its own screen buffer; there is no window in vmrun, only the OS core" -->
```console
$ clear
```

<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSShell.lua:1198;42/media/lua/server/CeroSec/SCeroSecJobs.lua:1124-1126 -->

## Closing the window without switching off

Closing the terminal window (the close box, or walking away from the computer) ends your session's view of the machine, but it does not turn the computer off. The machine keeps running whatever it was running; only your window on it is gone. Anyone else standing at the same computer keeps their own window open.

<!-- src: 42/media/lua/client/CeroSec/CeroSecTerminal.lua:1290-1309 -->

## See Also
- [[Machines and Power]]
- [[Accounts and Login]]
- [[The Editor]]
- [[Remote Sessions]]
