# Contributing

How to make a change to CeroSec that the maintainer can actually trust and
merge.

## Faithful to 1993 Unix, invent nothing

Where a real `/bin/sh`, `cron`, `rlogin` or a Hayes modem would answer a
certain way, this machine answers the same way, refusals and error wording
included. The commands wear the names 1993 gave them: `useradd`, `userdel`,
`usermod -G`, never Debian's `adduser` or `gpasswd`. In practice that means:
before writing a refusal or an error string, find the real manual page or
source it comes from and put that citation in the code comment next to it.

A behaviour with no 1993 model is only kept as a **declared deviation**:
listed in `CeroSecOS.DEVIATIONS` and on the in-game Volume 1 page *What is
not Unix here*. A test checks the two lists against each other in both
directions, so declaring a deviation in only one place is a red suite.

<!-- src: docs/CONTRIBUTING.md:56-77 -->

## Repository layout

The repository root **is** the mod folder, at a real directory under
`~/Zomboid/mods/` (never a symlink, see below).

- `42/`: `mod.info`, `media/lua/{shared,client,server}/CeroSec/`,
  translations, sandbox options.
- `common/`: sounds, textures, models, and the item/model/recipe/sound
  script files.
- `tests/`: the headless suite, `sh tests/run.sh`. See
  [[Running the Tests]].
- `docs/`: documentation and in-game checklists.
- `tools/`: generators and checks.
- `workshop/`: the Steam Workshop page's art and text.

<!-- src: docs/CONTRIBUTING.md:215-231 -->

## The Lua style, as the code shows it

- Vanilla only: no dependencies, no bundled libraries.
- Keep example lines and shell output inside **60 columns**: the terminal is
  60x20 and does not wrap a line.
- A comment explains *why*, with the proof (the manual page, the `javap`
  signature) sitting right beside the claim it backs. A comment that only
  restates the line under it is not worth the space; match the density of
  comments already around the code you are touching.
- Every game API call is proven against the sources of truth below before it
  is written, never guessed at.
- `luac5.1 -p <file>` on every file you touch, every time. It catches a
  syntax error and nothing else.

<!-- src: docs/CONTRIBUTING.md:233-253 -->

### Sources of truth, in order

1. **The game's own vanilla Lua**, under
   `<steam>/steamapps/common/ProjectZomboid/projectzomboid/media/lua/`.
2. **`javap` on the jar that is installed right now**
   (`javap -p -c -cp <path to>/projectzomboid.jar zombie.iso.IsoObject`),
   with the signature (and bytecode offsets, for anything about *when* a
   field is written) quoted in the comment.
3. **A real Unix manual page**, for what the simulated machine should
   answer.

Never a decompiled dump, another mod, or an answer that begins "it probably".
A call that was never proven to exist is a silent `nil` call, not a syntax
error `luac5.1` would catch.

<!-- src: docs/CONTRIBUTING.md:79-98 -->

### Kahlua, not lua5.1

The game runs **Kahlua**, a smaller Lua: no bit library, no `string.pack`,
no integer division, no `goto`, no `%b` patterns, and its standard library
has answered a real question differently from `lua5.1`'s more than once (see
[[Running the Tests]]). Never evaluate Lua from a file or player input in
either direction, and never let a player-supplied string reach Lua's own
pattern matching unescaped, a grep enforces this rule and not a reviewer.

<!-- src: docs/CONTRIBUTING.md:100-121 -->

## The symlink trap

**The mod folder must be a real directory, never a symlink.** Build 42's
`ScriptManager` resolves scripts against the canonical path even when it
found them through a link, so a symlinked mod folder loads its Lua fine and
fails every script (items, sounds) with `FileNotFoundException`. Work on a
branch or a `git worktree` off one instead:

```bash
git worktree add -b my-change ../cerosec-my-change
```

Never edit the folder the game is currently loading, and never reset a
shared branch.

<!-- src: README.md:37-41; docs/CONTRIBUTING.md:202-213 (worktree workflow) -->

## After a change in `shared/`

The client and the server both load their own copy of everything under
`shared/` at startup. Relaunch the game completely after any change there;
a change picked up by only one side is the two disagreeing about what a
byte on the wire means.

## Before you propose a change

1. `sh tests/run.sh` exits 0, and `luac5.1 -p` is clean on every file you
   touched. See [[Running the Tests]].
2. Every new or changed assertion has been seen **red for the reason it
   exists**: break the thing it guards on purpose, watch the suite fail for
   that reason and no other, put the code back, watch it pass. A suite that
   has never gone red on the bug it claims to catch might be green because
   the code is right, or green because the assertion never runs.

<!-- src: docs/CONTRIBUTING.md:159-174 -->
3. Update `CHANGELOG.md`, one line under **Unreleased**, in the words a
   subscriber reads, not the words a commit reads.
4. If your change touches anything a player sees on the glass, add or
   update the matching step in `docs/PARCOURS-TEST.md` (French; an English
   version is welcome as its own change).

<!-- src: docs/CONTRIBUTING.md:178-190 -->
5. If your change alters a behaviour the wiki documents, update that page
   too and run `_verify/check.sh` on it before you call the change done, see
   [[Running the Tests]].

## Sending it

A branch or worktree off `main`, small commits that each leave the mod
working, a message that says *why* rather than repeating the diff. Open a
pull request and say plainly what you could **not** verify, an unverified
claim costs more to unpick later than an honest gap does now.

<!-- src: docs/CONTRIBUTING.md:367-378 -->

## Not verified yet

Whether the repository currently enforces the Code of Conduct or bug-report
template mentioned in `docs/CONTRIBUTING.md` was not checked against the
actual `.github/` folder for this page.

## See Also

- [[Running the Tests]]
- [[Release Process]]
- [[Architecture]]
