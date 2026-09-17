# Remote Login and Copy

One sentence: the three commands that reach across the
[[Ethernet]] wire to another machine, `rlogin`, `rsh` and `rcp`,
and the trust files that let them skip the password.

## Opening a session: rlogin

`rlogin <host|address> [-l user]` puts a shell on another machine on YOUR
screen: it asks `login:` and `password:` through the far machine's own
accounts, and from then on everything you type runs over there, in its own
files and its own budget.

<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSNet.lua:2077-2101 -->

`exit`, or Escape at an idle prompt, ends it and prints `Connection closed.`
The chain only goes two machines deep: `rlogin`ing a third time from inside a
session is refused the same way a machine with every session slot full is
(four sessions at once, `rlogin: connect: Connection refused`).

<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSNet.lua:86,1846-1867,2087-2088 -->

A real login exchange, and everything that follows it, needs a second machine
on the same wire: `rlogin` ends in an order the engine hands to whoever is
running the machine, and this wiki's harness only runs one machine at a time,
so it cannot be shown here.

## `rsh` and `rcp`

`rsh <host|address> [-l user] <command>...` runs one command over there and
brings the output back, with no password prompt (trust or refusal) and no
terminal handed over. `rcp <src> <dst>`, one end written as `<host>:<path>`,
copies one file, at about a kilobyte a second.

<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSNet.lua:1990-2020,2277-2335 -->

Both need a real second machine to answer, same as `rlogin`, so they are not
shown live here either.

## Trust: a password every time, or not

`/etc/hosts.equiv` (root's, `644`) and `~/.rhosts` (your own, unreadable by
anyone else) let a machine skip the password for `rlogin` and `rsh`: they name
a trusted MACHINE, matched by the address the session actually arrived from,
never by the name a caller claims about itself. See [[Remote Sessions]] for
what a session looks like once one is open.

<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSNet.lua:227-246 -->

## Not verified yet

None of the three commands above could be shown live: this wiki's
verification harness runs one machine at a time with no link layer
under it, so a real login, shell or copy exchange between two
machines was not exercised here.

## See Also

- [[Ethernet]]
- [[Remote Sessions]]
- [[Commands Devices and Network]]
