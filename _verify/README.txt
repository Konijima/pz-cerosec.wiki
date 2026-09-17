_verify: the wiki's own proof that it is telling the truth
===========================================================

Nothing in this file is a wiki page. In a GitHub wiki every *.md, even in a
subfolder, becomes a page, so this folder holds only .txt, .lua and .sh.

What it is
----------
vmrun.lua   loads the real CeroSecOS engine (from CEROSEC_MOD, defaulting to
            the live mod folder the game itself loads) and drives it exactly
            the way the terminal does: log a session in, run one command
            line at a time as a real job, hand back the exact lines the
            glass would show. It is a thin copy of the driving loop in
            tests/os_test.lua's local `exec` helper, because a second
            implementation of "how a line becomes output" would be a second
            engine, not a bench of the first one.

checkrunner.lua  parses every *.md at the wiki root for fenced ```console```
            and ```sh``` blocks, replays each console block through vmrun,
            and diffs the page's claimed output against the real thing.

check.sh    the entry point. Checks lua5.1 and CEROSEC_MOD are usable, then
            runs checkrunner.lua.

selftest.sh the harness testing itself: replays deliberately broken and
            deliberately correct fixtures (_verify/selftest-fixtures/,
            *.fixture so they never become real wiki pages) through
            check.sh and fails if a known hole (bare fence, stacked
            directives, a malformed console block) is not caught, or if a
            good page is wrongly rejected.

Run it
------
    _verify/check.sh                  # every page
    _verify/check.sh Some-Page.md     # one page
    CEROSEC_MOD=/path/to/mod _verify/check.sh   # against another checkout
    _verify/selftest.sh                          # the harness tests itself

Exit code 0 means every classified example matched. Exit code 1 means at
least one block failed, or the parser itself found nothing where a page
plainly has a ```console``` fence (a silent zero is treated as a bug in the
harness, not a clean page). Exit code 2 means the environment itself is
wrong (no lua5.1, or CEROSEC_MOD does not point at the mod).

The block convention
---------------------
A fenced block is classified by an HTML comment sitting directly above its
fence (no blank line between the two):

    <!-- verify: fresh user=root -->
    ```console
    $ whoami
    root
    ```

  fresh user=NAME [password=PW]
      Starts a brand new machine (CeroSecOS.newState, deterministic clock,
      see vmrun.lua's Vmrun.FIXED_TIME) and logs NAME in. user=root needs no
      password (root's factory password is empty). Any other NAME is added
      to the fresh machine's /etc/passwd before login (Vmrun.addUser) --
      this is a shortcut for standing the machine up, not a recorded
      `useradd`; a page that wants to SHOW `useradd` running should do that
      inside the console block itself, as root, on a `fresh user=root`
      machine.

  continue
      Same machine and the same logged-in session as the page's previous
      block. Session variables ($x=5), shell functions, cwd and su stack all
      carry over, the same as they do at a real prompt that has not logged
      out.

  skip reason="..."
      Not replayed. Counts toward "skipped", never toward "checked" or
      "failed". Use this for anything the VM alone cannot prove: a real
      in-world device (a door, a light switch), two machines talking over
      wired coax or the phone network, anything that needs a human at the
      glass (an interactive prompt such as `passwd`'s "New password:" --
      vmrun surfaces these as an unhandled `control` and the block fails
      unless it is marked skip).

  file=/path/to/file
      Sits above a ```sh``` block, not a ```console``` one. The block's text
      is written verbatim to that path on the CURRENT machine (from the
      nearest earlier fresh/continue), the way a floppy brought in from
      elsewhere would arrive -- NOT the way a player types it into `edit`.
      The console block that follows should still show `chmod +x` on camera
      if the recipe needs it, so the wiki shows the real command rather than
      hiding it inside staging.

  (nothing)
      A ```console``` block with no directive above it is a hard failure:
      every example on this wiki must be classified. A ```sh``` block with
      no directive above it is inert sample text (a script shown for
      reading) and is not run or counted at all -- UNLESS the page uses
      `run` anywhere on it (see `run` below), in which case that page has
      opted into the new step-by-step recipe format and an undirected
      ```sh``` block becomes a hard failure too: no block passes unseen once
      a page is in that format.

  run fresh [user=NAME] [password=PW]   / run continue
      Sits above a ```sh``` block, not a ```console``` one. The block's body
      is typed commands, ONE PER LINE, with no '$ '/'# ' prompt in front --
      exactly the text a copy-paste button hands the game, since the prompt
      itself already shows who is logged in. Each line is replayed in the
      session in order (same machine rules as fresh/continue above). If the
      very next fenced block is a ```text``` one carrying its own
      `<!-- verify: expect -->` directive, that block's body is the expected
      COMBINED output of every line in the sh block, byte for byte. With no
      such block, the combined output must be empty -- this is what a page
      leans on to honestly claim "nothing is printed". Byte-for-byte, except
      trailing blank lines on both sides are ignored (see "Trailing blanks"
      below). See _verify/STYLE.txt, "Recipe format", for the reasoning and
      a full example.

  run skip reason="..."
      Same shape of block (a command shown to the reader, no prompt), but
      never replayed -- for a command whose real effect needs something
      vmrun does not have (a clock tick driving cron/at, a keystroke-by-
      keystroke editor session such as `edit` or `crontab -e`). Counts as
      skipped, same as a plain `skip` on a console block.

  expect
      Sits above the ```text``` block right after a `run` sh block; see
      `run` above. A ```text``` block with no directive above it, anywhere
      else on the wiki, is unaffected -- inert sample text, same as always.

  fresh ... + file=... (stacked)
      The only two directives that may stack above one block. Puts them
      together: opens a fresh machine, then stages that same block's body
      to `file`'s path, in one shot at the top of a page, without a
      throwaway login block first. Any other stack of two or more
      directives over one block is a hard failure -- write one directive
      per block instead of layering comments (a second comment used to
      silently replace the first; it is now refused, not swallowed).

Every fence, of any language, must carry a label. A bare ``` opening fence
(no word after the backticks) is a hard failure, not a silent skip -- it
used to make the checker walk straight past the fence's whole body,
terminal-looking transcripts included, without a word. Label anything not
meant to be replayed ```text; label real sessions ```console or ```sh.

On a page in the new recipe format (one that uses `run` anywhere), a
4-space indented code block (the plain Markdown kind, no fence at all) is
also a hard failure, for the same reason a bare fence is: it is invisible
to this parser, so a block written that way could carry anything and never
be checked. A line under a list item ('- ' or '1. ') is an ordinary
paragraph continuation, not flagged. Pages still in the old format may use
indentation freely, exactly as before.

Trailing blanks
----------------
A `run`/`expect` pair ignores blank lines at the very END of both sides
before comparing. Several commands (writing then `cat`-ing a file, `crontab
-l`) leave one last empty line as an artifact of how the engine stores
text, not something a recipe should have to explain to a beginner as part
of "what you should see". Leading and inner blank lines still count.

Inside a ```console``` block, a line starting with "$ " is a command typed
by an ordinary user and "# " is a command typed by root; everything up to
the next such prompt line is that command's expected output, matched byte
for byte, including blank lines. Which prompt character a line uses is
cosmetic (it tells the reader who is notionally at the keyboard) -- it is
the fresh/continue directive that actually controls who vmrun is logged in
as. Keep the two in agreement by hand; the harness does not cross-check them
against each other.

Three controls the checker already answers
-------------------------------------------
Most controls (see "What this does NOT prove" below) are still unhandled and
force `skip`. Three are not, because checkrunner.lua knows their whole
meaning without a real terminal window behind it:
  exit / clear   hand back no lines of their own; the block just needs to
                 show the command with nothing after it.
  wall (success) hands back the exact broadcast lines this console's own
                 glass would show (CeroSecOS.fit'd, deterministic under
                 vmrun's fixed clock); the checker appends them to that
                 command's actual output and diffs them like anything else.
A block whose last command is `exit` should use `continue` (or `fresh`) like
any other block; there is nothing special to write. Do not mark these three
`skip` any more -- a page that still does is stale, not cautious.

What this DOES prove
---------------------
Every ```console``` example on the wiki was actually run against the real
CeroSecOS engine loaded straight from the mod's own .lua files, under
lua5.1, on a deterministic fresh (or continued) machine, and produced the
exact lines shown on the page. That covers: the shell, the filesystem, users
and permissions, the editor's file-level effects (via `edit`-equivalent
writes and the `cat`/`ls` commands that show them), cron/at *scheduling
syntax* (crontab lines, `at` parsing, listing), and any command whose
behaviour depends only on the machine's own state and clock.

What this does NOT prove (and why)
-----------------------------------
- Anything wired into the game world: a door, a light, a curtain motor, a
  television, a generator, a floppy physically inserted by a player,
  anything behind a `dev` module that only exists as an IsoObject on a
  square. vmrun has no world; these examples are marked `skip` and stay
  that way until a future wave adds a world stub. Never claim these as
  green.
- Two machines actually talking. CeroSecOSNet exists in the shared code
  (coax framing) and two vmrun machines could in principle exchange a
  handful of frames in pure Lua for cheap, but that transport does not
  exist in this harness yet -- wiring it is real work (session state on
  both ends, timing between two independent job loops), not a free
  extension of vmrun.exec. Left as `skip` for this wave; a later wave should
  either build it properly or keep declaring it skip, never fake it with two
  calls into the same in-process state pretending to be two machines.
- Interactive prompts mid-command (`passwd`'s two "New password:" lines,
  `read` waiting on stdin, anything that leaves the job in `job.control ==
  "prompt"`). vmrun.exec surfaces these as an unhandled control and the
  block goes red unless marked `skip`; teaching the harness to answer a
  prompt is a small, separate piece of work for whoever needs the first
  example that requires it.
- Advancing the clock past a cron/at line's due time does NOT fire it.
  env.now is just a number this harness hands the engine on every call
  (CeroSecOS.clockOf reads exactly that field, nothing more) -- there is no
  server tick walking the queue minute by minute in between. A jump from
  12:00 to 12:05 only reaches whatever the next `Vmrun.exec` call asks the
  engine to do at 12:05; it does not replay everything that would have
  happened at 12:02. Pages about cron should show the crontab line and a
  direct run of the job's own command, not claim the harness demonstrated
  the timer firing on its own.
- Anything the game's random number generator or wall clock would touch
  outside CeroSecOS's own env.now/env.nowMs (there should not be any left in
  the OS core by design -- `docs/notes/` and CeroSecOS.DEVIATIONS are where
  a genuine exception would be declared).

Kahlua vs lua5.1
-----------------
This harness runs on lua5.1, and lua5.1 is not the game's VM. The game runs
Kahlua, whose standard library differs in real, documented ways (see the
mod's CLAUDE.md and tests/kahlua-probe.lua) -- most famously `tonumber(s,
16)` behaving differently under Kahlua's `Integer.parseInt`. The mod's own
tests/kahlua-run.sh exists specifically to re-run the same OS core under a
Kahlua-compatible interpreter for exactly this reason.

An example that passes here has been proven correct on lua5.1. It has not
been proven byte-identical under Kahlua unless someone has also run it
through tests/kahlua-run.sh (or the equivalent) and compared. In practice
almost everything the shell and filesystem do is unaffected -- string
formatting, table logic, arithmetic on small integers -- but a page whose
example leans on a standard-library corner (base conversion, string
patterns beyond the small subset Kahlua supports) should say so and, if
possible, be spot-checked against the game itself before being trusted as
gospel.
