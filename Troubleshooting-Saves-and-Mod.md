# Troubleshooting: Saves and the Mod

Symptom, cause, what to do, for missing items or recipes and saves from another build. See [[Troubleshooting]] for the full symptom index.

## The mod's items or recipes are missing entirely

**Cause:** the mod folder under `mods/` is a symlink instead of a real
directory. Build 42's script loader resolves script files (where recipes and
items are defined) against the link's real target while still finding it
through the link, so every `.txt` script fails to load with a
`FileNotFoundException`, while the Lua code and translations load fine and
the mod otherwise looks installed correctly
<!-- src: CLAUDE.md ("Where to work"); docs/CONTRIBUTING.md:379-386 -->.

**What to do:** delete the symlink and clone or copy the repository itself
into `~/Zomboid/mods/CeroSec` as a real folder. See [[Installing]].


## A save from a newer build of the mod won't open

**Cause:** every computer's filesystem carries a state version number
(`STATE_VERSION`, currently 2); if it is higher than the build you are
running understands, that state is left exactly as it is, untouched, and the
terminal simply refuses to open on that machine rather than guessing at its
shape
<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOS.lua:28; 42/media/lua/shared/CeroSec/OS/CeroSecOSState.lua:581; 42/media/lua/server/CeroSec/SCeroSecObject.lua:464-493 -->.
A floppy written by a newer build fails the same way, with
`floppy: newer than this mod`
<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSState.lua:551; 42/media/lua/shared/CeroSec/OS/CeroSecOSDisk.lua:345 -->.
Nothing is lost or converted; the bytes are exactly what they were.

**What to do:** update back to the build that saved it, or a newer one. Never
downgrade a save you want to keep working on that machine.


## See Also
- [[Troubleshooting]]
- [[State and Migrations]]
