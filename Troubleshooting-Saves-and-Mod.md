# Troubleshooting: Saves and the Mod

Symptom, cause, what to do, for missing items or recipes and saves from another build. See [[Troubleshooting]] for the full symptom index.

## The mod's items or recipes are missing entirely

**Cause:** the mod folder under `mods/` is a symlink instead of a real
directory. Build 42's script loader resolves script files (where recipes and
items are defined) against the link's real target while still finding it
through the link, so every `.txt` script fails to load with a
`FileNotFoundException`, while the Lua code and translations load fine and
the mod otherwise looks installed correctly.

<!-- src: CLAUDE.md ("Where to work"); docs/CONTRIBUTING.md:379-386 -->

**What to do:** delete the symlink and clone or copy the repository itself
into `~/Zomboid/mods/CeroSec` as a real folder. See [[Installing]].


## A save from a newer build of the mod won't open

**Cause:** every computer's filesystem carries a state version number
(`STATE_VERSION`, currently 2); if it is higher than the build you are
running understands, that state is left exactly as it is, untouched, and the
terminal simply refuses to open on that machine rather than guessing at its
shape.
A floppy written by a newer build fails the same way, with
`floppy: newer than this mod`.
Nothing is lost or converted; the bytes are exactly what they were.

<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOS.lua:28; 42/media/lua/shared/CeroSec/OS/CeroSecOSState.lua:581; 42/media/lua/server/CeroSec/SCeroSecObject.lua:480-509; 42/media/lua/shared/CeroSec/OS/CeroSecOSState.lua:551; 42/media/lua/shared/CeroSec/OS/CeroSecOSDisk.lua:345 -->

**What to do:** update back to the build that saved it, or a newer one. Never
downgrade a save you want to keep working on that machine.


## A job or an `@reboot` daemon is missing after a server restart

**Cause:** one of these, machine by machine:

- the machine was switched off when the world loaded, so its saved book was
  ignored;
- the load had to drop a saved job (its saved form was refused as it was read back);
- the job was never saved: one that was waiting on a question, a call, a radio
  link or another machine's session is left out, and so is one too large for
  the book (see [[Machines and Power]] and [[Script Limits]]);
- somebody stopped it with `kill`, or the machine lost power, before the restart;
- the machine lost its jobs in an empty restart under a release before 0.6.0,
  which this release does not repair.

<!-- src: 42/media/lua/server/CeroSec/SCeroSecJobs.lua:2191-2250,2048-2118; 42/media/lua/server/CeroSec/SCeroSecObject.lua:396-412 -->

**What to do:** turn on the sandbox option **Log the mod to the server
console** (`CeroSec.ServerLog`, see [[Sandbox Options]]) and restart. The
server console then prints `CeroSec:` lines, and each machine that had a saved
book says one of these, where `x,y,z` is the machine's own position:

```text
CeroSec: the machine at x,y,z: 2 of 3 saved job(s) came back
CeroSec: the machine at x,y,z: a saved book of 2 job(s) ignored: the machine is off
CeroSec: the machine at x,y,z: a saved book was ignored: it is not a list
CeroSec: the machine at x,y,z dropped a saved job: <why>
CeroSec: the machine at x,y,z lost power and was switched off
```

A machine whose state carries no book says nothing, which is nearly every
machine, so silence for one machine means nothing was saved for it. Without
the option the mod keeps these lines only in a short list in memory, which a
dedicated server loses at every restart. A machine that lost its jobs under an
older release needs one `reboot` to start its `@reboot` lines again.

<!-- src: 42/media/lua/server/CeroSec/SCeroSecJobs.lua:2191-2250; 42/media/lua/server/CeroSec/SCeroSecObject.lua:406-411; 42/media/lua/shared/CeroSec/CeroSecDefs.lua:35-63; 42/media/sandbox-options.txt:85-100 -->

## See Also
- [[Troubleshooting]]
- [[State and Migrations]]
- [[Machines and Power]]
- [[Sandbox Options]]
