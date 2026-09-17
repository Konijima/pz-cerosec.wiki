# Telephone and Modem

Any computer with a phone line can call any other computer with one, anywhere
in the county, if you know its number. This page covers where a number comes
from, how to dial one, and what the modem's own messages mean.

## Your number

The number belongs to the **line**, not to a machine: everyone on one premises
(a house, or one shop of a mall) answers on the same line, one call at a time.
It is seven digits, `NNN-NNNN`:

- the first three (the exchange) are a fact about the *town* your premises is
  in, shared by every subscriber nearby;
- the last four are derived from the same two numbers your Ethernet address's
  middle is made of, so nobody can type a new one.

<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSNet.lua:293-314 -->

The BIOS shows it under the drive check, with the premises name behind it when
there is room:

```text
Phone line: 555-0417 (CoffeeShop)
```

A computer in a base you built has no premises the map knows, so it has no
line at all: `cu` refuses to dial before it even tries.

<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSNet.lua:315-326,1998 -->

<!-- verify: fresh user=root -->
```console
# cu 555-0102
cu: no phone line
```

<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSNet.lua:2179-2196 -->

## Dialling

There is exactly one command: `cu <number>`. There is no separate dialer or AT
command set to type, because a call has exactly one thing to say: the number.

```text
admin@ksp-04-11:~$ cu 555-0102
CONNECT 2400
Connected.
login:
```

`CONNECT 2400`, `BUSY`, `NO DIALTONE` and `NO CARRIER` (four words, capitals)
are the **modem** talking, not this machine: they are a Hayes-compatible
modem's own result codes. `Connected.` and `Disconnected.` are `cu`'s own two
lines.

<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSNet.lua:1919-1950 -->

Dialling a real machine over a live phone line needs the world (the exchange,
the far premises, the far machine's own power) behind it, which this wiki's
single-machine harness has none of.

<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSNet.lua:2210-2230 -->

## The ring, and what each outcome means

A dial is a wait, with nothing on the screen until it is over:

| outcome | how long | why |
| --- | --- | --- |
| `CONNECT 2400` | 4 seconds | a 2400-baud handshake: off-hook, tones, the far modem's answer tone, agreeing a speed |
| `BUSY` | 2 seconds | the exchange returns busy tone as soon as it looks the number up |
| `NO CARRIER` | 15 seconds | the modem's S7 register: how long it waits for a carrier before giving up (this modem is set to 15) |
| `NO DIALTONE` | none | the receiver says so the instant it is lifted: the exchange itself is dead |
| `cu: no phone line` | none | the machine never lifted a receiver at all |

The wait costs the machine nothing while it lasts.

<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSNet.lua:1952-1980 -->

Escape while a dial is ringing aborts it with `NO CARRIER`, the same word a
real modem prints when the receiver goes down before a carrier comes up.

<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSNet.lua:2011-2022 -->

## Once you're through

From `login:` on, it is a session exactly like `rlogin`'s (see
[[Remote Sessions]]), with two differences:

- **A password every time.** A call carries no machine, only a number, so the
  trust files that skip a password for `rlogin` never apply to a call.
- **It is slow.** 2400 baud on a sixty-column screen is four lines of text a
  second, well under the machine's own twenty. Nothing is dropped, it just
  arrives in handfuls.

<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSNet.lua:452,1919-1950 -->

`~.` typed alone on a line at the far machine's prompt hangs up the whole call
from your end (`cu`'s own escape; it is read here and never sent down the
line). `exit` on the far machine ends it from that end.

<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSNet.lua:2011-2022 -->

`rsh` and `rcp` never dial: they need a route, and a phone call is not one.
`rsh gate date` on a machine on another premises is `No route to host`,
whether or not you could have called it.

## Busy and no answer

Both ends are busy for as long as the ring lasts. There are two ways to reach
a busy line: the machine you are calling is already mid-call, or your call
hashed onto the same number as another premises (a **party line**: whichever
premises has the lowest address answers, every time). Neither is something
this wiki's harness can show without two machines on the same exchange.

## The phone book

`Base.Phonebook`, the vanilla item, is now the Knox County directory:
right-click a copy and *Look up numbers* opens a generated volume of one
exchange's yellow pages, `NAME ..... NNN-NNNN` a line. The first time a copy
is opened it is stamped with the exchange of wherever it was opened, and that
never changes afterwards, so a book found in one town and read in another is
still the first town's book. It lists every premises of that exchange:
zones the map tags as shops, and, separately, the tenancies of buildings with
no such zone (the malls).

<!-- src: 42/media/lua/server/CeroSec/SCeroSecNet.lua:787-945; 42/media/lua/shared/CeroSec/OS/CeroSecOSNet.lua:525-550 -->

Houses are never listed (a white pages line needs a family name the map does
not have), and neither are coordinates: a directory prints names and numbers,
not addresses. [[Prefilled Machines]] has anything specific to the shipped
world.

## Not verified yet

Every example past the `no phone line` refusal needs an actual call between
two machines, on a live exchange, which this wiki's harness cannot open
(there is no world behind it: no exchange, no far premises, no far modem).

## See Also

- [[Networking Overview]]
- [[Remote Sessions]]
- [[Commands Devices and Network]]
- [[Recipes Network]]
