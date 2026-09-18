# Your First Computer

Finding a computer, switching it on, and getting to a login prompt.

## Finding one

CeroSec runs on the game's own vanilla desktop computers, the ones already
standing on desks in offices, homes, and shops across Knox County. It does
not add a new item to look for; it puts a small Unix machine behind a
computer object that was already there.

<!-- src: 42/mod.info:4 -->

## Does it need power?

Yes. A computer can only be switched on at a square that has electricity,
the same test the game uses for a car battery charger: either the square is
wired to a running generator, or it has grid power and is inside a room.
If neither is true, the right-click menu still shows **Turn on computer**,
but it is greyed out with the tooltip "This computer has no power."

<!-- src: 42/media/lua/shared/Translate/EN/Tooltip.json:2 -->

<!-- src: 42/media/lua/client/CeroSec/CeroSecContextMenu.lua:12-16; 42/media/lua/server/CeroSec/SCeroSecObject.lua:366-376 -->

The floppy drive is the one thing on the machine that does not care about
power: you can insert or eject a disk in a dark computer exactly as you can
in a lit one, because the slot is mechanical.

<!-- src: 42/media/lua/client/CeroSec/CeroSecContextMenu.lua:62-64 -->

If the world's sandbox option `CeroSec.HardwareRequired` is on (the
default), reaching a door, light or other device from the terminal later
still needs a module fitted to it; that has nothing to do with turning the
computer on itself. See [[Sandbox Options]].

## The right-click menu

Right-clicking a computer offers, among other options:

| Menu entry | What it does |
| --- | --- |
| **Turn on computer** / **Turn off computer** | Flips the power switch. The label changes depending on whether the machine is already on. |
| **Use computer** | Only appears once the machine is on. Walks you to the machine (sitting down in a chair in front of it, if there is one) and opens the terminal. |
| **Insert floppy** / **Eject floppy** | Works whether the machine is on or off. |

<!-- src: 42/media/lua/shared/Translate/EN/ContextMenu.json:2-4,10-11; 42/media/lua/client/CeroSec/CeroSecContextMenu.lua:25-56,358-360 -->

Both **Turn on/off computer** and **Use computer** are greyed out with a
tooltip if the computer is too high to reach, or if you cannot stand at the
square in front of it.

<!-- src: 42/media/lua/client/CeroSec/CeroSecContextMenu.lua:346-377; 42/media/lua/shared/Translate/EN/Tooltip.json:3-4 -->

These entries, and every other one this mod puts on a computer, sit at the
TOP of the right-click menu, ahead of the game's own Grab, Equip and the
rest: the computer is this mod's own object, unlike a door or a light switch,
where CeroSec's entry sits at the bottom instead (see [[Hardware Modules]]).

<!-- src: 42/media/lua/client/CeroSec/CeroSecMenu.lua:106-136 -->

## Switching it on and sitting down

1. Right-click the computer and choose **Turn on computer** (it needs
   power, as above). Your character walks to the square in front of the
   screen and throws the switch.
2. Right-click it again and choose **Use computer**. If there is a chair on
   that same front square, your character sits in it first. <!-- src: 42/media/lua/client/CeroSec/CeroSecContextMenu.lua:31-56 -->
   The terminal window opens.

## The login screen

The screen you get is not decoration: the lines it shows are the same ones
the server wrote the first time anyone opened this particular machine after
it was switched on, so every player who looks at it sees the same boot.
It reads something like:

<!-- src: 42/media/lua/shared/CeroSec/CeroSecDefs.lua:842-845 -->

```text
CeroSec BIOS 1.0 -- (c) 1993 CeroSec Systems
Memory test: 640K OK
Detecting drives ... hda 64K
Booting from hda ...

login:
```

<!-- src: 42/media/lua/shared/CeroSec/CeroSecDefs.lua:846-860; 42/media/lua/shared/CeroSec/OS/CeroSecOS.lua:167,499-504 -->

A machine standing on a wired network card, phone line or radio prints an
extra line under "Booting from hda" for each of those, but a bare, offline
machine shows exactly the five lines above.

<!-- src: 42/media/lua/shared/CeroSec/CeroSecDefs.lua:904-933 -->

## Logging in for the first time

Type a login name at `login:` and press Enter, then a password at
`password:` (typed characters are not shown).

<!-- src: 42/media/lua/shared/CeroSec/CeroSecDefs.lua:1093-1095 -->

What you type in depends on the sandbox option `CeroSec.PrefilledMachines`
(on by default, see [[Sandbox Options]]):

- **A machine nobody has switched on before, with that option off**, or any
  machine on a server that turns it off: two open accounts, `root` and
  `admin`, both with an **empty password**. <!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSUsers.lua:487-496 -->
  Log in as `admin` and press Enter at the password prompt.
- **A machine nobody has switched on before, with the option on (the
  default)**: the machine comes up prefilled as somebody's, with that
  somebody's own accounts on it. There is no single login that always
  works; the game world has to give you one (a note, a name and a guess, or
  a wiped `admin` account left for the finding). See [[Prefilled Machines]].
- **A machine somebody (another player, or a previous session) has already
  switched on**: it is already whatever it was left as. Nothing here
  changes that.

Once the password is accepted, the prompt changes to
`<user>@<hostname>:<path>$ ` (or `# ` if you are logged in as an account
with administrator rights), and that is the first prompt covered in
[[Your First Session]].

## See Also
- [[Machines and Power]]
- [[Accounts and Login]]
- [[Your First Session]]
- [[Sandbox Options]]
