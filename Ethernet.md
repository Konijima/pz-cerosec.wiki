# Ethernet

Every computer sharing a premises (a house, or one shop of a mall) is wired to
the others on one length of coax. This page covers who is on your wire, how to
name them, and how to get a shell on one of them.

## Who you are wired to

A **premises** is not always a whole building: a house is one premises, but a
shopping mall is split into one premises per shop, because that is how a real
building like that was wired and phoned in 1993. Every computer of one
premises shares the same coax and answers on the same phone line; a computer
in the shop next door is on neither.

<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSNet.lua:15-30 -->

Your own address and interface come from `ifconfig`. A computer standing in a
base you built yourself, with no premises the map knows about, has no wire at
all:

<!-- verify: fresh user=root -->
```console
# ifconfig
eth0: flags=2<BROADCAST>
lo0: flags=8<LOOPBACK>
      inet 127.0.0.1 netmask 0xff000000
```

<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSNet.lua:1328-1358 -->

A machine standing on a real premises instead prints an address under `eth0`,
something like `10.4.17.3`, and the BIOS shows the same address between the
drive check and the login prompt. (Not shown here as a live example: this
wiki's verification harness has no map, so it can only stand up a machine
with no premises at all, the case above.)

## Carrying a computer outside

The address never moves, because it is a fact about the card, the way a
hostname is a fact about the machine -- but the wire it is on can. A machine
carried out of the building it was numbered in keeps its two address bytes
(somebody may have written them into `/etc/hosts`) and loses the coax: to be
on a premises' wire, a machine has to be standing IN that premises. Set it
down on the pavement and `rlogin` to it, or from it to the house, answers
`No route to host`, and its own `arp -a` comes back empty.

Two machines carried out of the SAME premises and set down together, in a
base you build or on the same stretch of street, are on a wire again with
each other, as long as they are within ten tiles of one another on the same
floor -- and on nobody else's. Nothing is renumbered by any of this: no
address and no netmask changes.

<!-- src: 42/media/lua/server/CeroSec/SCeroSecNet.lua:1257-1288 -->

## Hostnames: /etc/hosts

`/etc/hosts` is your OWN list of who is who; nobody publishes one for you.
Root's, mode `644`, seeded with only the loopback and your own line:

```text
10.4.17.3 gate
10.4.17.4 office pump
```

Nothing on this rung has a name server, so `ping office` on a machine whose
`/etc/hosts` has never heard the name fails:

<!-- verify: fresh user=root -->
```console
# rlogin office
rlogin: office: unknown host
```

<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSNet.lua:2030-2039 -->

You find the addresses to write down with `arp -a`, below, then add them
yourself with `echo "10.4.17.4 office" >> /etc/hosts`.

**An address works everywhere a name does**, with no lookup at all: `ping
10.4.17.4`, `rlogin 10.4.17.4`, `rsh 10.4.17.4 date`, `rcp log 10.4.17.4:/tmp`
and `arp 10.4.17.4` all work with an empty `/etc/hosts`. A route still has to
exist to reach it, so an address on nobody's wire still fails, just with a
different reason:

<!-- verify: fresh user=root -->
```console
# rlogin 10.4.17.4
rlogin: 10.4.17.4: No route to host
```

<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSNet.lua:688-706,2030-2039 -->

`ruptime` and `rwho` are the one exception: they always show names, because
they are reports the machines broadcast about themselves, not something you
look up.

<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSNet.lua:178-179 -->

## Seeing your neighbours: arp

`arp -a` lists every other switched-on machine of your premises, address by
address, with a `?` where your `/etc/hosts` has no name for it yet:

```text
admin@ksp-04-11:~$ arp -a
gate (10.4.17.9) at 8:0:20:1e:2a:4b
? (10.4.17.4) at 8:0:20:3c:7f:11
```

Run alone, with nobody else on the wire (or off it entirely, as the harness
is), it prints nothing:

<!-- verify: fresh user=root -->
```console
# arp -a
```

<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSNet.lua:1478-1504 -->

Ask about one address or name directly, and an address nothing has answered
yet gets arp's own line for it:

<!-- verify: continue -->
```console
# arp 10.4.99.5
10.4.99.5 (10.4.99.5) -- no entry
```

<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSNet.lua:1505-1520 -->

The card address (the three pairs of hex after `at`) is derived from the
network address, not stored: the same machine always answers the same card,
and there is no `arp -d`, `-s` or `-f` to change one, because there is nothing
to change.

<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSNet.lua:1367-1440 -->

A working `arp -a` with real neighbours needs two machines actually wired
together, which this wiki's verification harness cannot do: it runs one
machine at a time with no link layer under it, so `arp`, `ruptime` and `rwho`
only ever see the empty case here.

Once you can name or address a neighbour, see [[Remote Login and Copy]] for
`rlogin`, `rsh` and `rcp`, the commands that actually reach it.

## Not verified yet

Whether two vmrun machines can be made to actually exchange Ethernet frames
inside this wiki's harness is an open question for a later verification wave;
right now the harness has no link layer at all, so every neighbour-facing
example above is either the empty/no-wire case or marked `skip`.

## See Also

- [[Remote Login and Copy]]
- [[Networking Overview]]
- [[Remote Sessions]]
- [[Commands Devices and Network]]
- [[Recipes Network]]
