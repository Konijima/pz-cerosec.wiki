# Hardware Modules

A hardware module is a small box you screw onto something in the world so a
computer can reach it. Without one, a door is just a door: the machine has no
wire into it.

## What a module is

A module is one line in the mod's own list of nine boxes. Each one names the
item you carry, the Electricity skill you need, how long the job takes, and
the experience it pays:

| id | item | fits on | skill | job time | XP |
| --- | --- | --- | --- | --- | --- |
| contact | Magnetic Contact | a door or a window | 1 | shortest | 3 |
| relay | Relay | a light switch | 1 | short | 3 |
| strike | Electric Strike | a door whose lock actually bites | 2 | medium | 5 |
| operator | Door Operator | a door, a double door and a garage door included | 3 | long | 8 |
| curtain | Curtain Motor | a curtain, or a door's own hung sheet | 2 | short | 5 |
| appliance | Appliance Switch | an oven, microwave, coffee machine, washer, dryer or combo machine | 2 | medium | 5 |
| window | Window Operator | a window | 3 | long | 8 |
| genset | Generator Switch | a generator | 3 | long-ish | 8 |
| tuner | Tuner Control | a television or a radio set | 2 | medium | 5 |

"Job time" and "skill" are relative: a contact is two wires and a magnet, an
operator is a motor, an arm and a limit switch, and the timed action's real
length comes down as your Electricity skill goes up (see below).

<!-- src: 42/media/lua/shared/CeroSec/CeroSecModules.lua:528-613 -->

## What each box actually buys

- **Magnetic Contact**, on a door or window: the machine can *read* it (open
  or closed) but not move it, unless something else on the same fixture can
  move it too.
- **Relay**, on a light switch: the machine can read and switch the light.
- **Electric Strike**, on a door whose lock bites: the machine can lock and
  unlock it. A door where the lock does nothing (`nolock`) refuses this box.
- **Door Operator**, on a door: the machine can open and close it. A double
  door or a garage door takes one too (see the next section).
- **Curtain Motor**, on a curtain or a door's own hung sheet: the machine can
  open and close it.
- **Appliance Switch**, on a stove-class or washer-class appliance: the
  machine can switch it on and off.
- **Window Operator**, on a window: the machine can open and close the sash.
  Opening it also throws the catch and can set off the house alarm, exactly
  as a survivor's own hand on the window would.
- **Generator Switch**, on a generator: the machine can switch it on and
  off, but only once "Link to computer" has cabled it there. Standing near
  the generator, even inside the same building, never earns it a place on
  `/dev` the way it would a lamppost or a door. See [[Cables and Wiring]].
- **Tuner Control**, on a television or a radio set: the machine can switch
  it and dial a channel.

<!-- src: 42/media/lua/shared/CeroSec/CeroSecModules.lua:1096-1191 -->

A door or window with only a Magnetic Contact and nothing that can move it
still shows up as a device, but a write to it is refused with "operation not
supported": the machine can see it, not touch it.

<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSDev.lua:28-34 -->

See [[The dev Directory]] for what each module turns into under `/dev`, and
[[Controlling Devices]] for reading and writing them.

## Double doors and garage doors

A double door or a garage door is one opening with several leaves, and the
machine treats it as **one** door. (A leaf is one of its panels.) There is one `door` and one `lock` for the
whole opening, however many leaves it has, and the number does not change
when the door is worked. A Door Operator, an Electric Strike and a Magnetic
Contact each go on it once, on whichever leaf you right-click. Before 0.6.0
a computer refused an operator on either kind.

<!-- src: 42/media/lua/shared/CeroSec/CeroSecModules.lua:906-958,1182-1184; 42/media/lua/server/CeroSec/SCeroSecDevices.lua:319-336,623-644 -->

Every leaf moves together. `dev door0 open` works the whole opening the way
a hand on the door would, and `lock` locks or unlocks every leaf. A door
still refuses in the words a hand would meet: `barricaded`, `locked` or
`blocked` (a car across a garage door's line stops it closing). Game rules
do not let a survivor barricade a double door or a garage door
(`IsoDoor.isBarricadeAllowed` answers false for both), so `barricaded` cannot
come up on one of them by hand.

<!-- src: 42/media/lua/server/CeroSec/SCeroSecDevices.lua:137-146,2001-2007,2270-2300; docs/DEVICES.md:866-871 -->

The boxes are written on one leaf that the game never takes away (the hinge
leaves of a double door, the first leaf of a garage door), and read from every
leaf, so a box already fitted to some other leaf in an older world is not
lost. A cable run to the opening counts once, against the same four cables
any fixture may carry. If the same box turns up on several leaves of an old
world, taking it off hands you one item per box that came off.

<!-- src: 42/media/lua/shared/CeroSec/CeroSecModules.lua:690-713,849-870,408-428,216 -->

## Getting one

Nine recipes teach these boxes, one book: `CeroSec.WiringGuide` (the Home
Automation floppy points you at it). The right-click menu only ever lists a
module of a sort that could physically go on the thing you clicked, AND that
you are actually carrying (or one already fitted there, for Remove): a box
you have never found or crafted gets no line at all, not even a greyed one.

<!-- src: 42/media/lua/client/CeroSec/CeroSecModuleMenu.lua:361-396 -->

Carrying the right box but lacking the Electricity level for it still earns
the line, greyed, with the level you need underneath.

<!-- src: 42/media/lua/client/CeroSec/CeroSecModuleMenu.lua:280-305 -->

Every greyed line on any of CeroSec's menus, not just this one, says why on
its own row, in red, under the line itself: never run into the sentence
before it.

<!-- src: 42/media/lua/client/CeroSec/CeroSecMenu.lua:181-196 -->

The whole **CeroSec: <thing>** entry only shows up at all if there is at
least one thing you could DO right now: a box you are carrying and have the
Electricity level for, or a box already fitted that you have the level to
take off, or (see [[Cables and Wiring]]) enough level to run a cable from it.
A box you are carrying but do not yet have the level for still earns the
entry, greyed, as long as something else on the same fixture is doable.

<!-- src: 42/media/lua/client/CeroSec/CeroSecModuleMenu.lua:380-402; 42/media/lua/client/CeroSec/CeroSecLinkMenu.lua:293-304 -->

A fixture that lost its module but still has a cable on it keeps its entry
too: "Unlink loose cable" is offered regardless of whether anything is
fitted, so a cable is never stranded past the point you could ever cut it.

<!-- src: 42/media/lua/client/CeroSec/CeroSecLinkMenu.lua:284-304 -->

Fitting one needs a screwdriver (`Base.Screwdriver`) in your bag. The
screwdriver is never consumed or worn down by this job.

<!-- src: 42/media/lua/shared/CeroSec/CeroSecModules.lua:609-613 -->
<!-- src: 42/media/lua/server/CeroSec/SCeroSecSystem.lua:1577-1582 -->

## Installing and removing

Right-click the door, window, light switch, curtain, appliance, generator,
television or radio and open the **CeroSec: <thing>** submenu, for example
**CeroSec: Door**. Pick Install for a box you are carrying, or Remove for one
already fitted. The same submenu also holds **Link to computer** (see
[[Cables and Wiring]]): a fixture with a module and a cable both get one entry,
not two. Hovering the submenu itself highlights the fixture; hovering a line
under "Link to computer" highlights the computer that line points to instead.

<!-- src: 42/media/lua/client/CeroSec/CeroSecModuleMenu.lua:229-243 -->

On a fixture like this, **CeroSec: <thing>** sits at the BOTTOM of the
right-click menu, after Open, Turn on, Grab and whatever else the game's own
menu already offers: you right-clicked the door to use the door, and this
mod's entry is something added to somebody else's object, not the object
itself. The computer is the opposite: it is this mod's own thing, so every
entry the computer's menu gets, CeroSec's own included, stays at the TOP,
ahead of the game's Grab, Equip and the rest.

<!-- src: 42/media/lua/client/CeroSec/CeroSecMenu.lua:106-136; 42/media/lua/client/CeroSec/CeroSecModuleMenu.lua:223-229 -->


Fitting one is a timed action: the same generic "Loot" motion the game uses
for repairing a generator, at waist height. The length is the module's own
job time, brought down by three ticks per level of Electricity you have.
Taking one off is the same action run the other way, and it is instant work
that teaches you nothing: only fitting one pays Electricity experience.

<!-- src: 42/media/lua/client/CeroSec/ISCeroSecModuleAction.lua:69-113 -->

Three things about the *fixture itself* have to be true before you can start,
and they are checked twice, once for the menu and once by the server when the
job finishes:

- **You are indoors, for three fixtures only, and only where there is an
  indoors.** A door, a window, or a curtain that has a room on either face
  has to be worked from inside the building it belongs to, not from the
  street; otherwise the menu greys the line with "This has to be done from
  inside." A door, window or curtain with open air on BOTH faces, a yard gate
  or a fence door for one, has no inside to stand in, so it takes a module
  from wherever you stand. If the game cannot say what is on a face (the
  ground there has not loaded), the rule stays on. A light switch, an
  oven/washer/dryer, a television or radio set, and a generator can all be
  fitted or stripped wherever they stand, outdoors included: nothing checks
  for a room around any of them.
- **The thing is in the right state.** A door, a window or a curtain has to
  be OPEN (the curtain drawn back); an oven, a washer, a set or a generator
  has to be OFF. Taking the box off asks the same question. A light switch
  asks for nothing at all: the plate comes off with the light burning.

| Fixture | State to install or remove | If it is not |
| --- | --- | --- |
| Door, window (contact, strike, operator) | Open | "Open it first." |
| Curtain, or a door's own sheet | Drawn back (open) | "Draw the curtain back first." |
| Oven, washer/dryer, television/radio set | Switched off | "Switch it off first." |
| Generator | Stopped | "Switch it off first." |
| Light switch (relay) | Any | (never refused) |

The "you are indoors" rule above only ever applies to the door, window and
curtain rows: an appliance, a set, or a generator asks about its OWN state
(off, or stopped) and nothing about the room around it. A yard gate is
spared the standing-inside rule and nothing else: it still has to be open.

<!-- src: 42/media/lua/shared/CeroSec/CeroSecModules.lua:1331-1379,1385-1426,1457-1476; 42/media/lua/shared/Translate/EN/Tooltip.json:13-15 -->

One limit: the door or window of a base you built yourself, with the roof not
on yet (or in a spot the game has not worked out a room for), reads as having
no room on either face and is treated like a gate. On a server, the
`SafehouseModules` option is what protects a claimed base.

<!-- src: docs/DEVICES.md:744-759 -->

Taking a module off hands you the item back, whole; the server gives it back
into your hands before it changes anything, and undoes that if the removal
itself fails, so you never end up with two copies or none.

<!-- src: 42/media/lua/server/CeroSec/SCeroSecSystem.lua:1620-1651 -->

## When the fixture goes away

A module comes off automatically when its fixture is picked up, dismantled,
sledged, or broken down, or the wall it was on comes down: the box ends up on
the floor where the fixture stood, not lost. Two exceptions deliberately keep
their box: a window somebody smashes is still a window and keeps its contact
(it now reads `smashed`), and a fixture in a neighbourhood that unloads while
you walk away loses nothing.

<!-- src: 42/media/lua/server/CeroSec/SCeroSecFixtures.lua:75-76,141,265 -->

All nine boxes look the same small circuit board on the ground, whichever one
it is: a Magnetic Contact dropped from a smashed window looks exactly like a
Door Operator dropped from a sledged door, instead of one of them turning up
as a lump of scrap metal.

<!-- src: common/media/scripts/items_cerosec.txt:326-449 -->

## The sandbox options

- **`HardwareRequired`** (default on). Turn it off and every door, window,
  lock and light in the building is on `/dev` for free, exactly as if it
  already had a module on it. This is the switch that turns the whole of
  this page off.
- **`SafehouseModules`** (default off). Turn it on and installing, removing,
  or wiring a cable in somebody else's claimed safehouse is refused.

<!-- src: 42/media/lua/shared/CeroSec/CeroSecModules.lua:525-526,1284-1298; 42/media/sandbox-options.txt:24,77 -->

## Not verified yet

The exact in-game names of the "Loot" animation's visible motion, and whether
the sound of the screwdriver at work differs between modules. Nothing in the
code distinguishes them beyond the timed action's length.

## See Also

- [[Cables and Wiring]]
- [[The dev Directory]]
- [[Controlling Devices]]
- [[Sandbox Options]]
