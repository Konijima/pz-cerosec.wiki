# Remote Sessions

`rlogin`, dialling with `cu`, or connecting a TNC and logging in all end the
same way: a shell on another machine, showing on your screen. This page covers
what that looks like from both ends, and its limits.

## One glass, one stream

A session is a shell on the FAR machine, but the screen it shows on is yours.
Your own prompt, the `rlogin` (or `cu`, or TNC connect) you typed, everything
the far machine prints, and then your own prompt again on top of all of it
still above: because a real terminal never had a second screen to put anything
on. Your own history keeps the line you typed to connect and nothing you
typed over there; the far machine's history keeps that, in its own home. The
editor travels too: `edit` down a session opens the far machine's file and
saves it there.
<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSNet.lua:803-816 -->

## Who is logged in

`who` lists every session on THIS machine: the console, and anyone who has
come in over a wire, each on their own line (`ttyp0`, `ttyp1`...) with where
they came from in parentheses. `who am i` prints only the line you asked from.
On a machine nobody has reached over a wire, the list is just whoever is at
the console (empty, if nobody has logged in through this wiki's harness at
all):

<!-- verify: fresh user=root -->
```console
# who
```

<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSNet.lua:1690-1730 -->

`w` adds what each session is running and how long it has sat idle, under an
uptime line:

<!-- verify: continue -->
```console
# w
 12:00PM  up 0 mins,  0 users,  load 0.00 0.00 0.00
USER     TTY      FROM        LOGIN@ IDLE  WHAT
```

<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSShell.lua:4575-4589 -->

Sessions that come in over a wire are counted by the world (which machines are
switched on, whose chunk is loaded), so a full picture with real remote users
needs two machines actually connected, which this wiki's single-machine
harness cannot show.

## Where a session came from

The receiving machine decides what to call you, never the other way round:
it takes the address the session actually arrived from and looks THAT up in
its own `/etc/hosts`. A caller with a name in that file shows the name; one
without shows the bare address or phone number. This is also why nothing your
own `/etc/hostname` says can be used to talk your way past a trust file (see
[[Ethernet]]).
<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSNet.lua:276-286 -->

## wtmp and last

Every login and logout is a line in `/var/log/wtmp` (root's, `644`, two
hundred lines deep, oldest dropped first), and `last` reads it newest first:

<!-- verify: fresh user=root -->
```console
# last
```

<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSNet.lua:1745-1770 -->

A session still open shows `still logged in`; one that has ended shows how
long it lasted:

```text
admin    ttyp0    gate       Jul  8 14:35 - 14:40  (00:05)
admin    console             Jul  8 14:32  still logged in
```

The host column names whatever the far end was: a machine name over Ethernet,
a phone number over a call, a callsign over the radio.
<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSNet.lua:1133-1157 -->

`wtmp begins` is a real, meaningful line here, unlike on an old real Unix box:
two hundred lines is not many, so a busy machine really does wrap around and
lose its earliest logins.
<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSNet.lua:1745-1755 -->

## What the person at the console sees

Nothing hides that a session is open: `who` and `w` on the far machine show it
like any other session, and anything the incoming session types happens as
loudly (and as visibly, in `last` afterward) as if someone were sitting there.
There is no silent or hidden connection.

## Limits

- **Four sessions at once.** A fifth inbound connection is refused
  (`rlogin: connect: Connection refused` over Ethernet, the modem's `BUSY`
  over the phone, `*** BUSY` over radio).
  <!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSNet.lua:86,1846-1867 -->
- **Two machines deep.** A chain of `rlogin`s (or a call, or a radio connect
  used the same way) can only go two hops before the third is refused the
  same way.
  <!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSNet.lua:92,2087-2088 -->
- **A session costs the FAR machine, never yours.** A loop left running on
  another computer slows that computer down and leaves yours sitting at an
  idle prompt.
  <!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSNet.lua:270-274 -->
- **A session needs a real terminal to hand over.** A crontab line, a
  background job (`&`), or a stage of a pipeline gets a refusal instead of a
  session, because there is nobody there to hand the far machine's screen to.
  <!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSNet.lua:1920-1928 -->

## Ending a session

`exit` on the far machine, or Escape at an idle prompt on yours, ends it
cleanly (`Connection closed.` over Ethernet). Escape while something is
running over there is that job's own Escape/`^C` and does not end the
session. The far machine going dark (power lost, picked up, switched off) or
a `shutdown` typed inside the session ends it too.
<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSNet.lua:220-226 -->

## Not verified yet

Every example on this page with a second, real machine at the other end
(real `who`/`w` rows, real `last` entries with a host column, an actual
refusal at the session or hop ceiling) needs two machines connected, which
this wiki's harness cannot do; only the empty/local cases above were run
against the engine.

## See Also

- [[Ethernet]]
- [[Telephone and Modem]]
- [[Radio and TNC]]
- [[Commands Devices and Network]]
- [[The Terminal]]
