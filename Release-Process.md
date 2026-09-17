# Release Process

The ordered steps for putting a CeroSec version on the Steam Workshop.
Nothing here is optional and nothing here is reversible by itself; this page
follows `docs/RELEASE.md`, checked command by command against the actual
scripts in the repository.

## Before anything: state as of 2026-09-17

The mod is at version **0.5.0** and **is published on the Steam Workshop**
(item `3801094056`, `visibility=public`). This wiki documents the 0.5.0
release; it does not track Workshop version numbers.

<!-- src: 42/mod.info:12; workshop/workshop.txt:48,171 -->

## The version numbers involved

`modversion` in `42/mod.info` is the release version and never appears
anywhere in the world; it is what this page's steps move.
`CeroSecOS.VERSION` (the in-game OS build) and `CeroSec.BIOS_VERSION` are
separate numbers with their own homes, and neither one is what you change to
cut a release. See [[Contributing]] for when those two move instead.

## The checklist

1. Art: drop `workshop/art/poster.png` (4:3) and `workshop/art/banner.png`
   (16:5) in place, choose the square poster (see below), then
   `python3 tools/make-workshop-images.py && python3
   tools/make-workshop-headers.py`, and take the ten screenshots and two
   GIFs (`workshop/SHOTS.md`).
2. Turn the two dev flags off in `CeroSecDefs.lua`:
   `CeroSec.DEV_MANUAL_MENU = false`, `CeroSec.DEV_DEBUG_MENU = false` (see
   [[The Debug Window]]), then `grep -rn 'DEV_MANUAL_MENU\|DEV_DEBUG\|DEV_TEST'
   42/media/lua` to confirm none crept back in.
3. Set the version: `sed -i 's/^modversion=.*/modversion=<version>/'
   42/mod.info`.
4. **Before anything else changes the save shape**: `sh
   tools/capture-fixture.sh`, commit the new fixture.
5. Close `CHANGELOG.md` and write the Steam note by hand (see below).
6. `sh tests/run.sh; echo rc=$?` must be 0. See [[Running the Tests]].
7. **In game, before step 2 takes the door away**: run both Kahlua checks
   (Self-test in the debug window, then `selftest.sh` off the diagnostics
   disk) and paste both summaries into the release notes (see below), then
   walk `docs/PARCOURS-TEST.md`.
8. `python3 tools/check-workshop.py` (also run inside `tests/run.sh`, a
   reminder here, not a second gate), then `sh tools/workshop-sync.sh sync`.
9. Upload from the game's Workshop screen, paste the change note, copy
   Steam's `id=` line back into `workshop/workshop.txt`.
10. Upload the twelve item images in order (see below), turn the `# SHOT`
    slots into real `[img]` lines, commit, then `sh
    tools/workshop-sync.sh clean`.
11. Tag the commit, make the GitHub repository public, open the item page
    and check the media-repo images rendered, then flip the item public.

<!-- src: docs/RELEASE.md:31-61 -->

## Steps 8 and 9: the two the headless suite cannot do

`sh tests/run.sh` proves the mod against `lua5.1`. **The game runs Kahlua**,
and Kahlua has disagreed with `lua5.1` on real questions before while every
`lua5.1` suite stayed green (see [[Running the Tests]]). So no build goes up
until somebody has actually run the engine on the VM the player will have.

**Both of these happen before the debug window is taken away** (checklist
step 3 sets `CeroSec.DEV_DEBUG_MENU = false`). Doing them after step 3 means
launching in the game's own debug mode instead, which is a different build
from the one being shipped.

- **The engine.** Open the debug window from a computer's dev submenu,
  select a machine whose `chunk` column reads `here` on the Machines tab
  (teleport to it if not), press **Self-test**. The verdict prints as
  `CeroSec selftest: PASS 138 FAIL 0`, on the line under the list, in the
  Log tab at warn for any failure, and in `console.txt`. A failure here is
  a stop, never a note in the release.
- **The shell.** Press **Give diagnostics disk** (no machine needs to be
  selected), then at a computer: `mount /dev/fd0 /mnt` then
  `sh /mnt/selftest.sh`. Twenty-six checks, ending in `PASS 26 FAIL 0`,
  also written to `RESULTS.TXT` on the floppy.

Paste both summaries, with the build's own numbers, into the release notes.

<!-- src: docs/RELEASE.md:79-128 -->

## What each release changes in an existing world

The compatibility contract (see [[Contributing]]) only allows a new sandbox
option to change a world if the release notes say so.

- **0.5.0**: every machine gains `/usr/local/bin` on first load; `&` jobs
  save from now on, not retroactively; no new sandbox option.
- **0.4.0**: the strike and door operator recipes cost more from now on;
  new sandbox option `Safehouse members only` defaults **off**.
- **0.2.0**: `CeroSec.PrefilledMachines` defaults **on**: an untouched
  computer comes up prefilled next time it is switched on. A machine
  already in use is never touched.

<!-- src: docs/RELEASE.md:130-197 -->

## Closing the changelog and the fixture

**Close `CHANGELOG.md`**: `## Unreleased` stays at the top, empty; the
section under it takes its version, date and an intro paragraph on whether
an existing save needs anything. **Then write the Steam note by hand**,
into `tools/out/steam-note-<version>.txt`, under 8000 bytes: a short,
player-facing list grouped New / Fixed / Servers / Interface, ending with a
link to the full changelog. `python3 tools/changelog-steam.py` still prints
the newest section as BBCode for reading back, but that is not what goes on
Steam any more.

<!-- src: docs/RELEASE.md:200-224 -->
<!-- src: tools/changelog-steam.py:8-17 -->

`sh tools/capture-fixture.sh` writes the save shape this build produces to
`tests/fixtures/state-v<N>.lua` (`<N>` from `CeroSecOS.STATE_VERSION`).
**Capture before bumping `STATE_VERSION`**, so the next release has a real
older save to migrate; never hand-edit a fixture, it is a photograph.

<!-- src: docs/RELEASE.md:226-255 -->

## Three things that bite

- **The `id=` line in `workshop/workshop.txt` is Steam's.**
  `tools/workshop-sync.sh sync` overwrites the upload copy with the repo's
  file, so a release run without copying Steam's `id=` back into the repo
  first will offer to create a brand new item instead of updating this one.
- **That same rewrite drops the file's own comments.** Restore the header
  from git history if a pass through the submit screen ate it.
- **Nothing in the mod itself can be served as a Steam `[img]`.** The
  banner and section headers are fetched from the public GitHub repository
  `Konijima/pz-cerosec-media`; those URLs are already in
  `workshop/workshop.txt`, but they are 404 until that repository is made
  public (checklist step 16, before step 18).

<!-- src: docs/RELEASE.md:257-280 -->

## The description size ceiling

Valve's limit on a Workshop item description is **8000 UTF-8 bytes**. On
2026-09-13 an update was accepted by the submit screen and the published
page came back with 0 bytes, no preview, no description, because the real
description was 9502 bytes and nothing said why. `python3
tools/check-workshop.py`, run inside `sh tests/run.sh`, now checks the
joined description (including what it becomes once the ten `# SHOT` slots
turn into real `[img]` lines), the title and tag lengths, that every tag is
one the game knows, `visibility=`, and `workshop/preview.png`'s own shape.

<!-- src: docs/RELEASE.md:342-372 -->

## Not verified yet

Whether `docs/RELEASE.md`'s per-release "what this changes" list has been
kept in step with every release since 0.2.0, or whether entries for
versions before that exist elsewhere, was not checked page by page for this
wiki entry.

## See Also

- [[Contributing]]
- [[Running the Tests]]
- [[The Debug Window]]
