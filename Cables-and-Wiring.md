# Cables and Wiring

A computer standing inside a building reaches all of it for free. One
standing outside reaches a plain ten-tile radius and nothing that is in a
room or on a room's wall: a building belongs to its own machine, or to a
cable, never to whoever happens to stand near it. A porch lamp, a lamppost, a
gate, a generator across the yard, anything one tile past that reach, needs a
cable somebody paid for and ran by hand, up to 30 tiles.

<!-- src: 42/media/lua/server/CeroSec/SCeroSecDevices.lua:1534-1576,1511-1523 -->
<!-- src: 42/media/lua/shared/CeroSec/CeroSecManualAdmin.lua:2145 -->

Once a street lamppost's relay is cabled to a machine, it switches on and
off from that machine exactly like a light switch inside a house.

<!-- src: 42/media/lua/server/CeroSec/SCeroSecDevices.lua:2209-2225,2253-2260 -->

## What a cable is

A cable, called a "link" in the code, connects one fixture (something with a
[[hardware module|Hardware Modules]] already fitted to it) to one machine's
square. It is written on both ends: the fixture remembers which machines it
answers to, and the machine remembers which squares to go and look at, so
neither side has to walk the whole map to find the other.

<!-- src: 42/media/lua/shared/CeroSec/CeroSecModules.lua:177-210 -->

A cable to a fixture with nothing on it buys nothing and is refused: a link
carries a module's device to a machine, and a bare fixture has no device to
carry.

<!-- src: 42/media/lua/shared/CeroSec/CeroSecModules.lua:1636-1639 -->

## Requirements and limits

| | |
| --- | --- |
| item consumed | `Base.ElectricWire`, one per tile of the run |
| range | 30 tiles, flat distance (straight line on the floor, not around corners) |
| extra cost per floor | 4 tiles of wire for every storey between the fixture and the machine |
| cables on one fixture | 4 at most |
| skill needed | the highest Electricity level any module already on that fixture needs |
| tool | a screwdriver (`Base.Screwdriver`), not consumed |

<!-- src: 42/media/lua/shared/CeroSec/CeroSecModules.lua:211-293,1695-1709 -->

The distance is rounded UP to the next whole tile before the floors are
added, so a run of twelve and a bit tiles on the flat costs thirteen, and a
one-tile hop up a single storey costs five (one flat tile plus four for the
floor). The game never uses a fraction of a tile of wire.

<!-- src: 42/media/lua/shared/CeroSec/CeroSecModules.lua:248-293 -->

Anybody who could fit the module in the first place can run the cable to it;
nobody who could not fit it can re-route somebody else's wiring.

<!-- src: 42/media/lua/shared/CeroSec/CeroSecModules.lua:1690-1703 -->

## Running one

For most fixtures you do not need to be indoors to run a cable, and the
fixture does not need to be open, closed, on or off: a cable lands on the
terminals of a box that is already fitted, not on the moving part itself.

<!-- src: 42/media/lua/shared/CeroSec/CeroSecModules.lua:1436-1455 -->

A door, a window or a curtain is the exception: running a cable to one, or
cutting it loose, now asks the SAME envelope a module's own fitting or
removal asks -- you have to be standing inside the room it belongs to, and
the door or window has to be open (the curtain drawn back). A closed front
door can no longer be wired, or unwired, from the street: without that
check, a stranger could stand on the pavement, run a cable to your shut
front door, and unlock it from a computer he never had to walk in to reach.
A lamppost, a light switch, an appliance, a generator, a television or a
radio still asks none of this.

Standing inside is only asked where there is an inside. A door, window or
curtain with open air on both faces, such as a yard gate or a fence door,
is wired and unwired from wherever you stand, the same as it takes a module
(see [[Hardware Modules]]); it still has to be open. One with a room on
either face keeps the rule, and so does one the game cannot place (the
ground has not loaded).

<!-- src: 42/media/lua/shared/CeroSec/CeroSecModules.lua:1346-1379,1436-1454,1647 -->

The machine you are cabling to does not have to be switched on either: you
are wiring a terminal block, not logging in.

<!-- src: 42/media/lua/server/CeroSec/SCeroSecSystem.lua:1689-1693 -->

Right-click the fixture and choose to run a cable to a machine (the menu
lists machines by hostname; the cable itself remembers the machine's
position, not its name, so renaming a machine later does not break the run).
Paying out the reel is a timed action: twelve ticks a tile, capped at 240
ticks for the longest runs, brought down by three ticks a level of
Electricity, the same way fitting a module is.

<!-- src: 42/media/lua/client/CeroSec/ISCeroSecLinkAction.lua:100-111 -->

A machine already sees some fixtures for free, cable or not: everything in
the same building it stands in, or, for a machine outdoors or in a base with
no vanilla room around it, everything within 10 tiles on the same floor and
still outdoors itself. Point that machine at a fixture it already sees this
way and the row is greyed out: "<hostname> already sees this on its own
/dev. No cable needed." A wire only buys reach the machine does not already
have.

<!-- src: 42/media/lua/shared/CeroSec/CeroSecModules.lua:1582-1628; 42/media/lua/shared/Translate/EN/Tooltip.json:43 -->

**A generator is the one fixture that "sees for free" never applies to
(0.5.0).** Standing right in the machine's own building, or well inside its
10-tile outdoor radius, buys a generator nothing: cable is the only way in,
the same as a lamppost across the yard. The row for one is never greyed out
with "already sees this on its own /dev" either, because the refusal itself
is carved out for a generator before it is ever asked. Fit the Generator
Switch, then "Link to computer" like any lamppost's relay; the power a
generator feeds the house is a different wire entirely from this control
cable.

<!-- src: 42/media/lua/server/CeroSec/SCeroSecDevices.lua:686-691 -->
<!-- src: 42/media/lua/shared/CeroSec/CeroSecModules.lua:1595-1601 -->

The wire leaves your bags before the cable is written, one item per tile of
the price, taken from whichever bag it is actually sitting in.

<!-- src: 42/media/lua/server/CeroSec/SCeroSecSystem.lua:1722-1740 -->

## Cutting one

Cutting a cable asks less than running one: nothing about range, nothing
about how full the fixture's four slots are, and nothing about what you are
carrying. It asks whose house it is, that a cable actually runs between
that fixture and that machine, and -- for a door, window or curtain -- the
same envelope running one asks: open (or drawn back) and, where there is an
inside, from the inside.

<!-- src: 42/media/lua/shared/CeroSec/CeroSecModules.lua:1507-1528,1684 -->

A bare fixture is not refused here, even though running a cable to one is: if
the module comes off a fixture that still has a cable on it, cutting the
cable is still allowed, so you are never forced to tear the door down just to
get your wire back.

<!-- src: 42/media/lua/shared/CeroSec/CeroSecModules.lua:1671-1674 -->

Cutting it hands the wire back, one item a tile, into your hands before
anything else changes.

<!-- src: 42/media/lua/server/CeroSec/SCeroSecSystem.lua:1742-1753 -->

## What breaks a link

- **You cut it yourself**, from the fixture's own menu.
- **A stranger cannot.** With `SafehouseModules` on, only the safehouse's
  owner, its members, or a player with admin rights over safehouses may
  run or cut a cable there, the same rule that gates fitting a module. <!-- src: 42/media/lua/shared/CeroSec/CeroSecModules.lua:1254-1277;1108-1109;1118-1133 -->
- **The two ends stay in step on their own.** The fixture's list and the
  machine's list are kept true to each other the next time the machine's
  discovery walks: whichever side no longer names the other is dropped.

<!-- src: 42/media/lua/shared/CeroSec/CeroSecModules.lua:203-209 -->

## A cable a moved computer leaves behind

A cable is written against the SQUARE the machine stood on when you ran it,
never against the machine itself. Carry the computer off that tile -- to
another room, another house, or just the next tile over -- and the run does
not follow it: the fixture's line still points at the empty square, and the
cable sitting there is now loose.

<!-- src: 42/media/lua/client/CeroSec/CeroSecLinkMenu.lua:343-373 -->

The fixture's own "Link to computer" submenu shows this as "Unlink loose
cable", with the distance the machine used to be at, instead of making up a
hostname for an empty tile. Choosing it cuts the cable and hands the wire
back, one item a tile, same as cutting any other. Put a computer back down
on that exact square and the run reconnects on its own, the next time the
machine's discovery walks.

<!-- src: 42/media/lua/shared/CeroSec/CeroSecModules.lua:273-293,374-393 -->

## Not verified yet

Whether picking up, sledging, or dismantling a machine (rather than the
fixture) leaves a stale entry in the fixture's own link list until the next
discovery walk notices, or clears it immediately. The comment above the link
table says the two sides "drop what the other no longer carries, on the next
walk," which reads as eventual rather than immediate, but this was not
exercised against a real world object.

## See Also

- [[Hardware Modules]]
- [[The dev Directory]]
- [[Sandbox Options]]
