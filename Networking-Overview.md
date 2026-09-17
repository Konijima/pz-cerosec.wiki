# Networking Overview

CeroSec machines can talk to each other three ways. This page is the map: what
each link needs, how far it reaches, and how to pick the right one.

## The three links

| link | what you need | reach | speed | what runs on it |
| --- | --- | --- | --- | --- |
| Ethernet (coax) | a computer in the same premises | one premises | fast, no wait shown | `rlogin`, `rsh`, `rcp`, `ping`, `arp`, `ruptime`, `rwho` |
| Telephone | a phone line and a number | the whole county (one exchange per town) | 2400 baud (4 lines of text a second) | `cu <number>`, then a session on the far machine |
| Radio (TNC) | a two-way radio near the machine, on the right frequency | line of sight, roughly a ham set's or a walkie's transmit range | 1200 baud | `cu -l /dev/radio0`, then the TNC's own commands |

A **premises** is not always a building: a house is one premises, but a mall is
many, one per shop.

<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSNet.lua:15-30 -->

## How to choose

- Talking to another machine in the same building (or the same shop)? Use
  Ethernet: [[Ethernet]].
- Talking to a machine anywhere else in the county, and you have its number?
  Use the telephone: [[Telephone and Modem]].
- No wire, no phone line, but a radio set nearby? Use the TNC: [[Radio and TNC]].

Only Ethernet and the telephone are "network" commands in the Unix sense
(`rlogin`, `rsh`, `rcp`): they need a route, not a dial tone or a frequency, so
they never work over the phone or the radio.

<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSNet.lua:420-423 -->

## Minimal vocabulary

- **Address**: `10.<b1>.<b2>.<n>`, one per machine on a premises. Derived from
  where the building is and which computer of it this is; nothing sets it.
- **Hostname**: what a machine calls itself (`hostname`). What OTHER machines
  call it is a separate thing: their own `/etc/hosts` file.
- **Phone number**: `NNN-NNNN`, one per premises (not per machine). Everyone on
  one premises answers on the same line.
- **Callsign**: like `KD4AXR`, one per machine with a radio. Kept in
  `/etc/callsign`, unlike the address or the number.
- **Session**: what you get after `rlogin`, `cu <number>`, or connecting over
  radio and logging in: a shell running on the far machine, showing on your
  screen.

<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSNet.lua:209-219,589-601; 42/media/lua/shared/CeroSec/OS/CeroSecOSRadio.lua:363-376 -->

## What none of the three links do

There is no automatic network. Nothing dials or connects on its own, and
nothing gives you a stranger's address, number, or callsign for free: you find
those by reading a screen (`ifconfig`, the BIOS phone line, `/etc/callsign`),
asking `arp`, or reading a physical phone book.
[[Recipes Network]] shows the short version of each.

## See Also

- [[Ethernet]]
- [[Telephone and Modem]]
- [[Radio and TNC]]
- [[Remote Sessions]]
- [[Commands Devices and Network]]
- [[Glossary]]
