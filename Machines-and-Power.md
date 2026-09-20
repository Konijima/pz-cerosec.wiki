# Machines and Power

Which objects in the world are CeroSec computers, and what happens when one gets power, loses power, or gets carried off.

## Which objects are computers

A CeroSec computer is not a special item type. It is one of vanilla's own desktop computer sprites, recognised by name: any sprite in the mod's lit/unlit table counts, and nothing else does.

```text
CeroSec.SPRITES_OFF = { ... }
CeroSec.SPRITES_ON = { ... }
```

Each sprite name also encodes which way the computer is facing (`facingByName`) and which of the four cardinal directions is "the front", i.e. the square a player has to stand on to use it. A sprite that is not in either table is not a CeroSec machine at all, whatever it looks like.

<!-- src: 42/media/lua/shared/CeroSec/CeroSecDefs.lua:175-206;42/media/lua/shared/CeroSec/CeroSecDefs.lua:345-376 -->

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

The power switch itself is mechanical, the way an old AT machine's was: an
outage does not touch it, only a hand does. A machine that loses power this
way comes back on **by itself**, the same minute the wire is live again, no
player needed: BIOS, any `@reboot` crontab job, all the way to a `login:`
prompt. See [[halt, shutdown, and reboot|#halt-shutdown-and-reboot]] below for
what actually turns the switch off.

<!-- src: 42/media/lua/server/CeroSec/SCeroSecObject.lua:365-412;42/media/lua/server/CeroSec/SCeroSecObject.lua:940-943;42/media/lua/server/CeroSec/SCeroSecSystem.lua:3380-3408 -->

## What the screen looks like

The "on" and "off" sprites are two different textures, and on top of that a lit machine casts an actual glow: a dim, bluish-white light, one square wide, that lights the room the moment the screen comes on. Turning the machine off swaps back to the dark sprite and takes the glow away with it, and the mod never stacks a second glow on a square that already has one.

<!-- src: 42/media/lua/shared/CeroSec/CeroSecDefs.lua:175-191; 42/media/lua/client/CeroSec/CCeroSecObject.lua:7-11,49-61,88-94 -->

## halt, shutdown, and reboot

All three are `root`-only, typed at a logged-in prompt. None of them ask a client to do anything: the shell hands back an order, and the server, which owns the sprite and the power, carries it out.

| Command | What it does |
| --- | --- |
| `halt` | Switches the machine off immediately, and switches the power switch itself off with it. Same as `shutdown -h now`. |
| `shutdown` | `shutdown [-h\|-r] now\|+N`. With no flag, halts (switch off too). `-r` reboots instead. `now` (or nothing) acts immediately; `+N` schedules it N minutes out (up to 1440) and broadcasts a warning, the way a real BSD `shutdown` does. |
| `reboot` | Switches the machine off, waits three real-world seconds with the screen dark, then boots it back up. Does not touch the power switch: a machine mid-reboot that loses room power in those three seconds still comes back up on its own once the wire is live, no window included. |

A machine turned off this way, whether at the terminal or with the "Turn off
computer" menu entry, stays off no matter how many times the power comes and
goes afterward: the switch, not the wire, is what decided.

<!-- src: 42/media/lua/server/CeroSec/SCeroSecSystem.lua:1167-1174;42/media/lua/server/CeroSec/SCeroSecObject.lua:992-1013 -->

`halt`, `shutdown`, and `reboot` print the same warning line Unix has printed since the seventies, then hand back an order for the SERVER to carry out (there is no machine object in the OS core itself for the line to act on):

<!-- verify: skip reason="halt hands back a power control for the server object to carry out; vmrun drives only the OS core, which has no machine to switch off, so the control cannot be applied here" -->
```console
$ halt
The system is going down for halt NOW!
```

A pending `shutdown +N` is a real scheduled job, not a timer bolted onto the command: it shows up in `jobs` and in `ps`, under the account that gave the order, and is called off with `kill` like any other job. There is no `shutdown -c` on this machine; that flag belongs to a later, Linux `sysvinit`, which nobody in Knox County in 1993 was running.

<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSShell.lua:4873-4975 -->

A reboot is the power actually going and coming back: the screen goes dark, the BIOS runs again, and anything that was mounted comes back unmounted (a disk in the drive is still in the drive, but a fresh `mount` is needed). Three seconds is the real-time length of that dark interval.

<!-- src: 42/media/lua/shared/CeroSec/CeroSecDefs.lua:699-710;42/media/lua/server/CeroSec/SCeroSecSystem.lua:1080-1125 -->

## What survives being switched off

Turning a machine off is not the same as forgetting it. The filesystem, accounts, and every file on disk are part of the machine's persistent state and are untouched by power going away. What does NOT survive a power-off:

- Every running job (`CeroSecJobs.killAll`) and the crontab's memory of the last minute it checked.
- Every open session and window (survivors watching the screen are told why, not just disconnected).
- Anything mounted (unmounted; the disk stays in the drive, but needs `mount` again after power comes back).
- The list of stations the TNC has heard (`MHEARD`), which is memory with no battery behind it on a real TNC-2 too.
- The screen itself: a dark machine has no console object at all until it is switched on again.

<!-- src: 42/media/lua/server/CeroSec/SCeroSecObject.lua:992-1038 -->

## What survives leaving the game

Saving and loading the world is not a power cycle: a machine that was on when you quit is still on when you load. The book of running jobs is written when the game saves and read back when the world loads, so a job you left running with `&` comes back where it was, at the same step of the script (a job caught halfway down a pipeline included, with what a sleeping stage still had left to sleep). `@reboot` does not fire on a load, because nothing rebooted.

Not everything a job can be waiting on comes back. These are left out of the save, and the job with them:

- a script that had put a question on the screen;
- a call or a radio link it was holding open, and a shell logged in from another machine;
- a shutdown ordered for later (`shutdown +N`);
- a job so large that its saved form goes over the size limit of the book.

<!-- src: 42/media/lua/server/CeroSec/SCeroSecJobs.lua:1251-1329,2341-2352 -->

### A dedicated server stopped with nobody on it

A dedicated server gets no save event the mod can hear, so it writes the book
onto each machine every five seconds instead, and a job comes back at the step
it had reached at most five seconds before the server stopped. That timer is
the game's own tick, and a server with the "pause when empty" option
(`PauseEmpty`) on fires no tick while nobody is connected.

<!-- src: 42/media/lua/shared/CeroSec/CeroSecDefs.lua:821-829; 42/media/lua/server/CeroSec/SCeroSecJobs.lua:1229-1240,1300-1303,2258-2264 -->

So a book that came back at load stays on the machine's saved state, as a copy
of each job that came back, until the next snapshot or save replaces it. A
server that is started and stopped again with nobody on it therefore keeps
every running job, and an `@reboot` daemon such as `autoclose.sh` with them,
which a load does not start a second time. Only jobs that came back are kept:
a job the load had to drop is not in the copy, and neither is one that
somebody stopped. Switching the machine off drops the copy at once, and `kill`
drops it at the next snapshot or save.

<!-- src: 42/media/lua/server/CeroSec/SCeroSecJobs.lua:197-216,2048-2058,2133-2147,2258-2276 -->

A machine that lost its jobs in an empty restart under an earlier release is
not repaired by this. One `reboot` on it starts its `@reboot` lines again.
When a job is missing after a restart, the server log says why: see
[[Sandbox Options]].

<!-- src: 42/media/lua/server/CeroSec/SCeroSecJobs.lua:2191-2250; 42/media/sandbox-options.txt:85-107 -->

## Picking it up and moving it

A computer is vanilla furniture underneath, and vanilla's own moveable-item code carries the machine's state along when it is picked up and put back down: the mod mirrors its state into the item's own `modData` on every change, and vanilla's pickup and placement code (`copyTable`, which follows nested tables) carries that mirror with the item, filesystem and all.

<!-- src: 42/media/lua/server/CeroSec/SCeroSecObject.lua:73-90 -->

A computer that gets picked up is treated exactly like one that lost its power:

- It is always off when it lands again, whatever it was doing before, and its
  power switch is set to off with it: put back down, it will not restart on
  its own when it gets power again. A hand has to switch it on, same as a
  brand new machine.
- Its facing is reset to whatever the new sprite the player placed says.
- Any jobs recorded in the carried state are dropped: a job book from a client's copy of the item is not trusted on the server.
- The floppy disk that was in the drive travels with the machine (it is part of the OS state), but it is unmounted, the same as after any power-off.

<!-- src: 42/media/lua/server/CeroSec/SCeroSecObject.lua:169-181 -->

## See Also
- [[The Terminal]]
- [[Accounts and Login]]
- [[Hardware Modules]]
