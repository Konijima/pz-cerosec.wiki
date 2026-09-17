# Self-Test and Diagnostics

CeroSec can check its own arithmetic and its own shell, and tell you the exact
verdict instead of a shrug. This page is for admins and modders reporting a
problem; an ordinary player never needs it to use the computer.

## Why this exists

The game runs a Lua interpreter called Kahlua, close to but not identical
with the plain `lua5.1` the mod is developed against: a handful of
standard-library corners answer differently between the two. CeroSec keeps
one shared list of small checks and runs it on whichever VM it finds itself
on, comparing every answer against a value pinned down in advance
<!-- src: 42/media/lua/shared/CeroSec/CeroSecSelfTest.lua:1-19 -->. There
are two separate self-tests, checking two different halves of the mod:

- **The engine self-test** checks pure arithmetic and parsing: hex parsing,
  the password-hashing mixer, content generation, date and string handling,
  shell arithmetic and pattern matching, and a save/load round trip.
- **The diagnostics floppy** checks the shell and filesystem from the
  outside, as a player would: pipes, `sort`, `grep`, `cut`, permissions,
  scheduling, `df`, `/dev`, and finally the same password hash the engine
  self-test checks. See [[The Diagnostics Disk]] for how to get one and run
  it.

Neither one calls the other. They exist because the same bug once passed one
kind of check and failed the other on the same day
<!-- src: 42/media/lua/shared/CeroSec/CeroSecContent.lua:3345-3350 -->.

## Running it from the Debug Window

The Debug Window is a developer and admin tool, not something an ordinary
player sees. It only appears on the right-click menu, under a **CeroSec Dev**
submenu, for a player whose connection is an admin (or who has the game's own
debug mode on); for anyone else, that submenu entry does not exist at all
<!-- src: 42/media/lua/client/CeroSec/CeroSecContextMenu.lua:410-441; 42/media/lua/shared/CeroSec/CeroSecDefs.lua:141-155 -->.

1. Right-click a CeroSec computer (or empty ground, for a window with nothing
   selected).
2. Open **CeroSec Dev**, then its last entry, which opens the Debug Window
   <!-- src: 42/media/lua/client/CeroSec/CeroSecContextMenu.lua:452-461 -->.
3. Pick the machine to test in the **Machines** tab, then press the
   **Self-Test** button.

Pressing it sends a request to the server, which runs every check against
the VM the game is actually on, plus a save/round-trip check of the selected
machine, and adds the two counts together
<!-- src: 42/media/lua/client/CeroSec/CeroSecDebugUI.lua:1645-1658; 42/media/lua/server/CeroSec/SCeroSecSystem.lua:2828 -->.
The verdict line looks like this:

```text
selftest: PASS 118 FAIL 0
```

(The real pass count depends on the build; only the shape, `PASS n FAIL m`,
is fixed
<!-- src: 42/media/lua/shared/CeroSec/CeroSecSelfTest.lua:793-796 -->.)
Every failing check also gets its own line, in the form:

```text
selftest: <name>: want [<expected>] got [<got>]
```

<!-- src: 42/media/lua/shared/CeroSec/CeroSecSelfTest.lua:575-578 -->

Those lines are not typed onto the glass; they go to the client's own **Log**
tab in the same Debug Window, where the level filter can be set to
**Warnings** to find them quickly
<!-- src: 42/media/lua/client/CeroSec/CeroSecDebugUI.lua:195;233-237;1645-1653 -->.

Only **Machines** and **Log** matter for a self-test; the window's other
four tabs, and its **Reset** button (destructive, not part of a self-test),
are covered in [[The Debug Window]].

## Reading a failure

- A `PASS n FAIL 0` line means everything that ran matched what was expected.
  A `FAIL` above zero means at least one check disagreed, and the lines above
  the verdict say which ones and what they expected versus what they got.
- The engine self-test and the floppy check different things, so a report
  should say which of the two produced the failure.
- If the floppy's script exits with a failure, the shell's own `$?` after
  running it will be `1`
  <!-- src: 42/media/lua/shared/CeroSec/CeroSecContent.lua:3467 -->.

## A "FAIL 1" that is not a bug

The Debug Window's **Self-Test** button also runs one check no offline bench
can: it mirrors the selected machine's state into its real in-world object
and reads it back, the same round trip a chunk load and a pickup do. That
check needs the machine's own square loaded in the world first
<!-- src: 42/media/lua/shared/CeroSec/CeroSecSelfTest.lua:639-667 -->.

Running Self-Test on a machine whose part of the map is not currently loaded
answers exactly one failing line:

```text
selftest: save.chunk: want [loaded] got [its chunk is away -- teleport to it first]
```

followed by `PASS n FAIL 1`, and nothing else about that machine gets
checked that pass, since the round trip has nothing to read without a square
<!-- src: 42/media/lua/shared/CeroSec/CeroSecSelfTest.lua:664-668 -->. This is
not a fault; it proves the reporter itself works, since a self-test that
stayed quiet about a check it could not run would look identical to one that
passed by accident. Teleport to the machine and press **Self-Test** again:
the same line turns into `FAIL 0`
<!-- src: 42/media/lua/server/CeroSec/SCeroSecSystem.lua:2824-2841 -->.

## What to send the authors

CeroSec's source lives at `Konijima/pz-cerosec`
<!-- src: 42/mod.info:9 -->, where a bug report should be opened as an issue
with the build number, the mod list, a reproducing save if one exists, and,
for a self-test failure specifically: which of the Debug Window's button or
the `CEROSEC DIAGNOSTICS` floppy produced it, the full `PASS n FAIL m` line,
and every `selftest: <name>: ...` line that came with it.

## Not verified yet

- The exact wording of the Debug Window's own submenu entries and buttons
  (described here by position and function, not by on-screen label, since
  the translation strings were not found in this checkout).
- Whether the issue tracker has a dedicated template field for self-test
  output specifically, as opposed to the general bug-report template; only
  the general process was confirmed here.

## See Also
- [[The Diagnostics Disk]]
- [[Troubleshooting]]
- [[The Debug Window]]
- [[Running the Tests]]
- [[Contributing]]
