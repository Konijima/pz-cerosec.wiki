# Running the Tests

CeroSec has a headless test suite you can run without starting the game. This
page is for a first-time contributor who wants to run it, read a failure, and
add to it.

## What you need

- **`lua5.1`** on your `PATH`. Every suite but the last three runs on it.
- **A `javac`** on your `PATH` (any reasonably recent version), to compile the
  small Java bridge that loads the game's own Kahlua VM.
- **The game itself installed**, so the two Kahlua suites can load
  `projectzomboid.jar` and run under its bundled `jre64`. `tests/kahlua-run.sh`
  looks for it at the Steam default on Linux; set `GAME=` to your
  `projectzomboid` folder if it lives elsewhere.

<!-- src: tests/kahlua-run.sh:24-27 -->

If the game is not installed, the two Kahlua suites cannot run and the whole
thing will fail there. That is expected: say so in your pull request rather
than skipping or deleting the block.

## Running it

From the repository root:

```bash
sh tests/run.sh ; echo $?
```

`run.sh` is `set -e`: it stops at the very first failure, and several of its
own checks are deliberately not piped into anything else, so a pipe can never
swallow their exit status. Read the exit code, not the last friendly line it
printed. 0 is a pass; anything else is a fail somewhere above.

<!-- src: tests/run.sh:6 -->

## What each part of the suite covers

In the order `run.sh` runs them (sources: each file's own header comment):

| suite | what it covers |
| --- | --- |
| `defs_test.lua` | the shared definitions file loads and its tables hold the shapes the rest of the mod expects |
| `os_test.lua` | the OS core: filesystem, users, permissions, the shell, passwords |
| `migrate_test.lua` | every save shape photographed into `tests/fixtures/`, walked up to today's code, still opens; the one bench that reads bytes a real build actually wrote |
| `content_test.lua` | the world content: every profile the game can hand a machine, every shipped script run, each checked against the engine's own save-safety gate |
| `manual_test.lua` | the three in-game manual volumes, checked against the engine they describe |
| `terminal_test.lua` | the pure parts of the terminal: hostnames, the on-screen console, input history |
| `window_test.lua` | the terminal window wired to a real machine end to end, plus the network, telephone, premises and automation benches |
| `hostile_test.lua` | what a player's script can do to a server: an endless loop, an output flood, a hundred background jobs; asserts a flat cost per pass and prints the numbers |
| `manual_ui_test.lua` | the manual reader window: pagination, turning pages, opening a volume |
| `debug_ui_test.lua` | the debug window: its tabs, its columns, its buttons (see [[The Debug Window]]) |
| `selfcalls-check.sh` | every `self:method()` call in the codebase resolves to a method that actually exists, since Lua only resolves one when it is called and a missing one is a silent `nil` call, not a syntax error |
| stale-vector guard (inline in `run.sh`) | regenerates the self-test's answer table and diffs it against the committed one, so nobody ships a table they forgot to regenerate |
| `kahlua-check.sh` | a cheap grep pass: `luac5.1 -p` on every shipped file, plus a search for constructs the game's Kahlua is known to refuse |
| `kahlua-run.sh` | loads every shipped file on the real Kahlua out of the game's own jar, and runs the self-test's vectors on both VMs to compare the answers (see "Two VMs" below) |
| `public-check.sh` | this repository is public, so it greps every comment for anything that would identify the machine it was written on |
| `tools/check-workshop.py` | holds `workshop/workshop.txt` and `workshop/preview.png` to Steam's own size ceilings |

<!-- src: tests/defs_test.lua:1-2; tests/os_test.lua:1-5; tests/migrate_test.lua:2-8; tests/content_test.lua:1-8; tests/manual_test.lua:1-8; tests/terminal_test.lua:1-5; tests/window_test.lua:1-8; tests/hostile_test.lua:1-8; tests/manual_ui_test.lua:1-8; tests/debug_ui_test.lua:1-8; tests/selfcalls-check.sh:3-8; tests/run.sh:28-49; tests/kahlua-check.sh:3-8; tests/kahlua-run.sh:2-11; tests/public-check.sh:2-8; tools/check-workshop.py:2-10 -->

## Running just one suite

Any `lua5.1` suite runs on its own the same way `run.sh` calls it:

```bash
lua5.1 tests/os_test.lua
```

The three shell/Python checks run the same way: `sh tests/selfcalls-check.sh`,
`sh tests/kahlua-check.sh`, `sh tests/kahlua-run.sh`, `sh tests/public-check.sh`,
`python3 tools/check-workshop.py`.

<!-- src: tests/run.sh:9-90 -->

## Reading a failure

A `lua5.1` suite prints the assertion that failed, with the file and line it
lives on; fix the code or the test and re-run just that file until it is
clean, then run the whole suite again before you call it done. `kahlua-run.sh`
prints the shipped file, the line and the message for a compile or load-time
error; the stale-vector guard prints a diff and one instruction, run
`lua5.1 tools/make-selftest-vectors.lua`, never hand-edit the table.

<!-- src: tests/run.sh:36-40 -->

## Two VMs, and why both matter

Every suite above runs on `lua5.1`. The game itself does not: it runs Lua on
**Kahlua**, a different parser with a smaller standard library, and Kahlua
has answered a real question differently from `lua5.1` at least twice while
every `lua5.1` suite stayed green. `tonumber(s, 16)` returned `nil` for half
of all eight-digit hashes under Kahlua, and `%` on a big enough quotient gave
a different number outright, because Kahlua's modulo clamps through a 32-bit
Java `int` on the way. Both bugs shipped past a fully green `lua5.1` suite in
the same day before `kahlua-run.sh` existed.

<!-- src: docs/TESTING.md:316-402 -->

So `kahlua-run.sh` loads every shipped file on the real Kahlua out of the
game's jar, and then runs `CeroSecSelfTest.vectors` (a fixed set of pure
function calls) on both VMs and fails on any line where the two disagree.
Passing `lua5.1` alone only proves the mod is correct on the VM it was
written against; passing `kahlua-run.sh` too proves the same answers come
back from the VM a player's game actually runs.

## Adding a test

Add your assertions to the suite that already covers that area (see the list
above), following the style already in the file. If you are adding something
the engine's standard-library use depends on, add a line to
`CeroSecSelfTest.vectors` in
`42/media/lua/shared/CeroSec/CeroSecSelfTest.lua` and then run
`lua5.1 tools/make-selftest-vectors.lua`, or the stale-vector guard will fail
on your own change. Before trusting a new assertion, break the thing it
guards on purpose and watch it fail for that reason and only that reason,
then put the code back. See [[Contributing]].

## The wiki checks itself

This wiki has its own harness, in `_verify/`. Every console example fenced
on a page is replayed against the real `CeroSecOS` engine and its printed
output is compared byte for byte with what is on the page; `_verify/check.sh`
is the entry point, and it is what proves a wiki example did not come out of
memory. See `_verify/README.txt` if you are writing a page rather than code.

## See Also

- [[Contributing]]
- [[The Debug Window]]
- [[Self-Test and Diagnostics]]
