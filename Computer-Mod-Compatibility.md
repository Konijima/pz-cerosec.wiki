# Computer Mod Compatibility

Yes, CeroSec and the Workshop mod *Computer Mod* (id `ComputerModkum`, Workshop
3725497089) work side by side. Both mods build their machine on the same
eight vanilla desktop computers, so this page says who gets the right-click.

<!-- src: 42/media/lua/client/CeroSec/CeroSecCompatComputerMod.lua:4-8;43-45 -->

## Who owns a computer

A desktop belongs to whichever mod switched it on, until it is switched off
again. Right-clicking it shows only that owner's menu while it is running.

| Computer's state | What right-clicking it offers |
| --- | --- |
| Off | Both mods' menus: "Turn on computer" from CeroSec, and Computer Mod's own entry, side by side. |
| Booted by CeroSec | CeroSec's menu only. Computer Mod adds nothing to it. |
| Booted by Computer Mod | Computer Mod's menu only. CeroSec adds nothing to it. |

CeroSec asks Computer Mod's own power flag on the machine first, and only
falls back to reading its own lit sprite if that flag is not set. That order
is what tells the two mods' machines apart at all, since a machine Computer
Mod lit reads as "on" to CeroSec's own sprite check too.

<!-- src: 42/media/lua/client/CeroSec/CeroSecCompatComputerMod.lua:68-96 -->

On a computer Computer Mod has booted, CeroSec's own context menu code checks
that same ownership and adds nothing at all to the menu.

<!-- src: 42/media/lua/client/CeroSec/CeroSecContextMenu.lua:311-322 -->

## Switching from one to the other

There is no menu option to hand a running computer from one mod to the
other. Turn it off first (from whichever mod's menu is currently offered),
then right-click again and choose the other mod's "on" entry. Once it is off,
both menus are back, exactly as on a computer neither mod has ever touched.

<!-- src: 42/media/lua/client/CeroSec/CeroSecCompatComputerMod.lua:91-96 -->

Turning it off is always a gesture in the mod that owns it: CeroSec's own
shutdown for a CeroSec machine, Computer Mod's own for one of theirs. CeroSec
never sets Computer Mod's power flag, in either direction; it only ever reads
it.

<!-- src: 42/media/lua/client/CeroSec/CeroSecCompatComputerMod.lua:33-34;68-77 -->

## What is not shared

The two mods do not share a session, a filesystem, or any saved data on a
computer. CeroSec never writes a single `ComputerMod*` key; the only thing it
reads from Computer Mod's side is that one power flag, to decide who currently
owns the machine.

<!-- src: 42/media/lua/client/CeroSec/CeroSecCompatComputerMod.lua:33-34;68-77 -->

Loading order between the two mods does not matter. CeroSec looks for
Computer Mod once, at game start, by its `mod.info` id rather than by any
global it might or might not have set up yet.

<!-- src: 42/media/lua/client/CeroSec/CeroSecCompatComputerMod.lua:171-192 -->

## Known limits

**Two computers stacked on one tile.** If a square holds more than one of the
eight vanilla desktop objects, CeroSec keeps the click for itself and Computer
Mod's menu does not appear there at all, regardless of which one (if either)
is switched on.

<!-- src: 42/media/lua/client/CeroSec/CeroSecCompatComputerMod.lua:100-125;158-165 -->

**A future Computer Mod update.** This only works because CeroSec found
Computer Mod's context menu code exactly where it expects it, at game start.
This is the code that stopped Computer Mod's own menu from switching a
CeroSec-run computer's screen back off on the next right-click. If a later
Computer Mod release moves or renames that code, CeroSec notices, logs it
once, and does not step in at all: both menus may show on a running computer
again, and that is worth a note on this mod's Workshop page for other
players.

<!-- src: 42/media/lua/client/CeroSec/CeroSecCompatComputerMod.lua:171-190 -->

**The Laptop addon.** None of this touches Computer Mod's separate Laptop
addon. It is not one of the eight desktop tiles, so CeroSec never sees it and
never adds anything to its menu either.

## See Also

- [[Machines and Power]]
- [[Troubleshooting]]
- [[Glossary]]
