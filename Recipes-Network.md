# Recipes: Network

Short, copy-paste recipes for the three links. See [[Networking Overview]] for
the full picture and [[Commands Devices and Network]] for every flag.

## Write down a neighbour's address

You have `arp -a` output with a `?` where a name should be:

<!-- verify: skip reason="needs a real neighbour on the wire for arp to report" -->
```console
? (10.4.17.4) at 8:0:20:3c:7f:11
```

Add a name for it, as root:

<!-- verify: fresh user=root -->
```console
# echo "10.4.17.4 office" >> /etc/hosts
```

Now `ping office` and `rlogin office` both work. (This needs a real neighbour
on the wire to have an address `arp` can report; see [[Ethernet]] for the
checked no-neighbour case this wiki's harness can actually run.)

<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSNet.lua:143-160 -->

## Call another premises

You know the number:

<!-- verify: skip reason="needs a live exchange and a far machine to answer" -->
```console
$ cu 555-0102
CONNECT 2400
Connected.
login:
```

If the modem answers `BUSY`, either the line you're calling or your own is
already up on a call; wait and try again. `NO CARRIER` means nobody picked up,
or the call was cut off partway through. (Dialling a real number needs a live
exchange and a far machine, which this wiki's harness does not have; see
[[Telephone and Modem]] for the refusal it can actually run.)

## Hang up on a machine with no phone line

A machine with no premises (a base you built yourself) refuses before it ever
lifts the line:

<!-- verify: fresh user=root -->
```console
# cu 555-0102
cu: no phone line
```

<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSNet.lua:2179-2196 -->

## Leave a message for everyone at the terminal

`wall` reads a file or a pipe and puts it on every screen of THIS machine,
console included, banner and all:

<!-- verify: skip reason="wall hands the machine an order to broadcast; the harness has no other screens to diff the broadcast against" -->
```console
$ echo "Power going off in 5 minutes." | wall
```

prints, on every screen of the machine:

<!-- verify: skip reason="wall hands the machine an order to broadcast; the harness has no other screens to diff the broadcast against" -->
```console
Broadcast Message from admin@ksp-04-11
        (console) at 14:32 ...

Power going off in 5 minutes.
```

<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSShell.lua:3230-3295 -->
(`wall` hands the machine an order to broadcast; this wiki's harness does not
answer that kind of order, so this recipe is not run live here.)

## See who else is on the machine right now

<!-- verify: fresh user=root -->
```console
# who
```

<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSNet.lua:1714-1730 -->

Nothing prints when nobody else is logged in; see [[Remote Sessions]] for what
a line with a real remote session looks like.

## Open the TNC and check the frequency before calling

Before trying `CONNECT`, make sure both sets agree a frequency off the air,
then check yours:

<!-- verify: skip reason="connecting two real stations needs the game's world; two live radios cannot be faked in one process" -->
```console
$ cu -l /dev/radio0
CeroSec Systems TNC-200 (TNC-2 compatible)
cmd: MYCALL
MYCALL KD4AXR
cmd: C KE4QWZ
*** CONNECTED to KE4QWZ
login:
```

If it answers `*** retry count exceeded` instead, one of you is off, out of
range, or on the wrong channel; there is no way to tell which from here.
(Connecting two real stations needs the game's world; see [[Radio and TNC]]
for what this wiki's harness can check on its own.)

## Copy a file to another machine

<!-- verify: skip reason="rcp needs a second machine on the coax to copy with; vmrun has no net link" -->
```console
$ rcp notes.txt gate:/tmp/notes.txt
```

Judged by the FAR machine's own permissions and its own 64K disk; expect
about a kilobyte a second.

<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSNet.lua:2277-2335 -->
(`rcp` ends in an order to the server for a second machine; this wiki's
harness runs one machine at a time, so this recipe is not run live here.)

## See Also

- [[Networking Overview]]
- [[Ethernet]]
- [[Telephone and Modem]]
- [[Radio and TNC]]
- [[Remote Sessions]]
- [[Commands Devices and Network]]
