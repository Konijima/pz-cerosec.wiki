# Machines and Power

Which objects in the world are CeroSec computers, and what happens when one gets power, loses power, or gets carried off.

## Which objects are computers

A CeroSec computer is not a special item type. It is one of vanilla's own desktop computer sprites, recognised by name: any sprite in the mod's lit/unlit table counts, and nothing else does.

```text
CeroSec.SPRITES_OFF = { ... }
CeroSec.SPRITES_ON = { ... }
```

Each sprite name also encodes which way the computer is facing (`facingByName`) and which of the four cardinal directions is "the front", i.e. the square a player has to stand on to use it. A sprite that is not in either table is not a CeroSec machine at all, whatever it looks like.

<!-- src: 42/media/lua/shared/CeroSec/CeroSecDefs.lua:163-194;42/media/lua/shared/CeroSec/CeroSecDefs.lua:322-353 -->

## Turning it on and off

There are two independent ways to change a machine's power state:

- **The physical switch.** Right-clicking a computer offers "Turn on computer" or "Turn off computer", depending on its current state. This calls the same toggle the terminal commands do.

<!-- src: 42/media/lua/shared/Translate/EN/ContextMenu.json:2-3 -->
- **From the terminal**, once logged in as `root`: `halt`, `shutdown`, and `reboot` (see below). An ordinary account gets "permission denied".

A computer only turns on if its square actually has power: vanilla's own electricity check, the same one the car battery charger uses.

```text
function SCeroSecObject:hasPower()
	local square = self:getSquare()
	if not square then return false end
	return square:haveElectricity() or (square:hasGridPower() and square:getRoom() ~= nil)
end
```

A machine that is already on and loses power (grid goes down, generator runs dry) is switched off the same way, once a minute, by the server's own sweep. A machine whose chunk is not loaded is left alone rather than treated as unpowered: the sweep cannot tell "no wire" from "nobody has looked lately", so it waits until the chunk, and the question, come back.

<!-- src: 42/media/lua/server/CeroSec/SCeroSecObject.lua:354-396;42/media/lua/server/CeroSec/SCeroSecObject.lua:924-927 -->

## What the screen looks like

There is no separate light source: the "on" and "off" sprites are two different textures, and the glow of a lit screen is the sprite's own art, not a dynamic light the mod adds. Turning a machine off swaps back to the dark sprite and the glow goes with it.

<!-- src: 42/media/lua/shared/CeroSec/CeroSecDefs.lua:676-687 -->

**Not verified yet:** whether a lit computer sprite contributes to a room's light level the way a lamp does. Nothing in the mod's own code adds a light source, but this was not checked against the sprite's own definition file.

## halt, shutdown, and reboot

All three are `root`-only, typed at a logged-in prompt. None of them ask a client to do anything: the shell hands back an order, and the server, which owns the sprite and the power, carries it out.

| Command | What it does |
| --- | --- |
| `halt` | Switches the machine off immediately. Same as `shutdown -h now`. |
| `shutdown` | `shutdown [-h\|-r] now\|+N`. With no flag, halts. `-r` reboots instead. `now` (or nothing) acts immediately; `+N` schedules it N minutes out (up to 1440) and broadcasts a warning, the way a real BSD `shutdown` does. |
| `reboot` | Switches the machine off, waits three real-world seconds with the screen dark, then boots it back up. |

`halt`, `shutdown`, and `reboot` print the same warning line Unix has printed since the seventies, then hand back an order for the SERVER to carry out (there is no machine object in the OS core itself for the line to act on):

<!-- verify: skip reason="halt hands back a power control for the server object to carry out; vmrun drives only the OS core, which has no machine to switch off, so the control cannot be applied here" -->
```console
$ halt
The system is going down for halt NOW!
```

A pending `shutdown +N` is a real scheduled job, not a timer bolted onto the command: it shows up in `jobs` and in `ps`, under the account that gave the order, and is called off with `kill` like any other job. There is no `shutdown -c` on this machine; that flag belongs to a later, Linux `sysvinit`, which nobody in Knox County in 1993 was running.

<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSShell.lua:4636-4738 -->

A reboot is the power actually going and coming back: the screen goes dark, the BIOS runs again, and anything that was mounted comes back unmounted (a disk in the drive is still in the drive, but a fresh `mount` is needed). Three seconds is the real-time length of that dark interval.

<!-- src: 42/media/lua/shared/CeroSec/CeroSecDefs.lua:676-687;42/media/lua/server/CeroSec/SCeroSecSystem.lua:1080-1121 -->

## What survives being switched off

Turning a machine off is not the same as forgetting it. The filesystem, accounts, and every file on disk are part of the machine's persistent state and are untouched by power going away. What does NOT survive a power-off:

- Every running job (`CeroSecJobs.killAll`) and the crontab's memory of the last minute it checked.
- Every open session and window (survivors watching the screen are told why, not just disconnected).
- Anything mounted (unmounted; the disk stays in the drive, but needs `mount` again after power comes back).
- The list of stations the TNC has heard (`MHEARD`), which is memory with no battery behind it on a real TNC-2 too.
- The screen itself: a dark machine has no console object at all until it is switched on again.

<!-- src: 42/media/lua/server/CeroSec/SCeroSecObject.lua:965-1008 -->

## Picking it up and moving it

A computer is vanilla furniture underneath, and vanilla's own moveable-item code carries the machine's state along when it is picked up and put back down: the mod mirrors its state into the item's own `modData` on every change, and vanilla's pickup and placement code (`copyTable`, which follows nested tables) carries that mirror with the item, filesystem and all.

A computer that gets picked up is treated exactly like one that lost its power:

- It is always off when it lands again, whatever it was doing before.
- Its facing is reset to whatever the new sprite the player placed says.
- Any jobs recorded in the carried state are dropped: a job book from a client's copy of the item is not trusted on the server.
- The floppy disk that was in the drive travels with the machine (it is part of the OS state), but it is unmounted, the same as after any power-off.

<!-- src: 42/media/lua/server/CeroSec/SCeroSecObject.lua:65-90;42/media/lua/server/CeroSec/SCeroSecObject.lua:159-192 -->

## See Also
- [[The Terminal]]
- [[Accounts and Login]]
- [[Hardware Modules]]
