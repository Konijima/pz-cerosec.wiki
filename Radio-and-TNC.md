# Radio and TNC

The radio reaches anything in earshot, with no wire and no exchange, which
makes it the only link that keeps working when the county's power does not.
This page covers the hardware, the TNC's own commands, and what everybody else
on the frequency hears.

## What you need

A **two-way radio** near the machine (a ham set, a walkie, a man-pack) becomes
its TNC, the box that turned a computer into a radio station in 1993. There is
one per machine, on the serial port, and it is read-only from the shell (the
knob is on the set, not the computer). With no set in the room, `/dev` has no
node for it:

<!-- verify: fresh user=root -->
```console
# cat /dev/radio0
cat: /dev/radio0: no such file
```

<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSRadio.lua:396-398 -->

A machine standing indoors finds any set anywhere in its own room. One
standing outdoors, with no room of its own, only ever looks one tile around
itself, and skips any of those tiles that turns out to have a room: a
computer set down against the outside of a house wall does not pick up the
set standing in the room on the other side of it.

<!-- src: 42/media/lua/server/CeroSec/SCeroSecRadio.lua:305-349 -->

On a real machine with a set in the room, the same command instead prints the
frequency in megahertz and one of `on`, `off`, `no power`:

```text
144.390 on
```

`dev radio` shows the same information the way every other device does, and
`dev find radio0` outlines the set when there is more than one in the room.

<!-- src: 42/media/lua/server/CeroSec/SCeroSecRadio.lua:301-394 -->

Every station needs a **callsign**, kept as a real file, unlike the address or
the phone number:

```text
admin@ksp-04-11:~$ cat /etc/callsign
KD4AXR
```

It ships seeded from the premises key and the machine's own number, root's and
`644` so root may rewrite it to anything.

<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSRadio.lua:55-95,367-390 -->

With no radio at all in the room, `cu -l /dev/radio0` refuses before doing
anything else:

<!-- verify: continue -->
```console
# cu -l /dev/radio0
cu: /dev/radio0: no such device
```

<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSRadio.lua:396-398,540-552 -->

## Opening the TNC

There is no `call` command. A TNC was a box with its own firmware and its own
prompt, so you reach it the way any serial device was reached in 1993, with
`cu`'s other form:

```text
admin@ksp-04-11:~$ cu -l /dev/radio0
CeroSec Systems TNC-200 (TNC-2 compatible)
cmd: MYCALL
MYCALL KD4AXR
cmd: C KE4QWZ
*** CONNECTED to KE4QWZ
login:
```

Lines with three stars are the TNC talking, not a command you typed:
`*** CONNECTED to <call>`, `*** DISCONNECTED`, `*** retry count exceeded`, and
`*** BUSY` for a station that already has a link up.

<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSRadio.lua:280-321,548-570 -->

## Commands at `cmd:`

Case-insensitive, cut to six, each with the TNC-2's own abbreviation:

| at `cmd:` | does |
| --- | --- |
| `MYCALL` / `MY` | print the callsign (`MYCALL NOCALL` if none is set) |
| `MYCALL <call>` | set it, which writes `/etc/callsign` (root only) |
| `CONNECT <call>` / `C` | connect, then converse: what you type goes to the far station |
| `DISCONNE` / `D` | drop the link, staying at `cmd:` |
| `CONV` / `K` | go back into converse on a link you stepped out of |
| `MHEARD` / `MH` | stations heard since power-up, newest first, up to 18 |
| `MHCLEAR` | empty that list |
| anything else | `?EH`, the box's own answer to a line it did not understand |

<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSRadio.lua:354-398,378-380 -->

Three different ways out of a link: **Escape** is the TNC's interrupt key
(back to `cmd:`, link still up, `K` goes back in); **`D`** drops the link and
stays at `cmd:`; **`~.`** alone on a line is `cu`'s own escape and hangs up
the whole line, link and `cu` together, and gives the shell back. `exit` on
the far machine ends it from that end.

<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSRadio.lua:280-330 -->

## Frequencies and range

Both sets have to be switched on, powered, and on the same frequency; the knob
is on the radio, not the computer, so agreeing a frequency happens off the
air. The link holds out to the smaller of the two transmit ranges: 7500 tiles
for a ham set, 8000 for a walkie, measured on x and y with no floor
difference counted.

<!-- src: 42/media/lua/server/CeroSec/SCeroSecRadio.lua:85-87; 42/media/lua/server/CeroSec/SCeroSecNet.lua:1679-1723 -->

`*** retry count exceeded` is the single answer to every way a connect goes
unanswered: no such station, either set switched off or unpowered, the wrong
frequency, out of range, or a part of the county the server has not loaded. A
station that hears nothing cannot say which.

<!-- src: 42/media/lua/server/CeroSec/SCeroSecNet.lua:1674-1723 -->

A password is asked every time a connect succeeds: a callsign is a file
anyone with a radio and a text editor can set, so no trust file is ever
consulted over the air.

<!-- src: 42/media/lua/server/CeroSec/SCeroSecNet.lua:1577 -->

## What everybody hears

Every connect and disconnect is a real transmission, on the real frequency,
heard by anybody nearby with a set tuned to it: `KE4QWZ de KD4AXR ***
CONNECTED`. Changing the eavesdropping risk means changing frequency and
agreeing the new one off the air; there is no encryption and no private
channel.

<!-- src: 42/media/lua/server/CeroSec/SCeroSecRadio.lua:109-133 -->

There is no sandbox option for radio range: the ranges are the game's own
numbers for the game's own sets.

<!-- src: 42/media/lua/server/CeroSec/SCeroSecRadio.lua:85-87 -->

## Not verified yet

Everything about actually hearing a transmission, reaching a real station,
range, and `MHEARD` filling up with real traffic depends on the game's radio
subsystem (two sets in the world, in range, on the same frequency, their
chunks loaded), none of which exists in this wiki's single-machine harness.
Those facts are read off `SCeroSecRadio.lua` and `SCeroSecNet.lua`, which
themselves cite the game's `javap`'d radio classes; none of it can be
driven through this wiki's harness, which has no world at all.

## See Also

- [[Networking Overview]]
- [[Remote Sessions]]
- [[Commands Devices and Network]]
- [[Recipes Network]]
- [[Hardware Modules]]
