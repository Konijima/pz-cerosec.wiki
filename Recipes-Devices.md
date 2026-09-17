# Recipes: Devices

Six small scripts that work the building through `/dev`. Read
[[Hardware Modules]] first: none of these do anything until the fixture they
touch has been fitted with the right box, and the sandbox option
`HardwareRequired` has to be respected the same way a survivor's hands are.

Every script here is under 4096 bytes and every line is 60 columns or
fewer, so it fits through the in-game editor (`edit`) as well as a floppy;
see [[The Editor]] for those two ceilings.

## Lock every door

One line. Needs an Electric Strike on at least one door. Type it straight
at the prompt, no file needed.

<!-- verify: fresh user=root -->
```console
$ dev lock lock
```
<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSShell.lua:1592-1699 -->

It locks every `lock` device the machine can reach, one line of output
per door. On a bare machine with none wired at all (as here), it prints
nothing and still succeeds: an empty set is not a refusal.

## Turn on every light

Needs a Relay on at least one light switch.

<!-- verify: continue -->
```console
$ dev light on
```

## Shut the building down before you leave

Needs whichever of a Relay, Appliance Switch or Tuner Control you have
fitted; `rx` here is a house radio set, not the machine's own `radio`
aerial reading (see [[Device Kinds]]). Save it as
`/usr/local/bin/allsafe.sh`, by copying it there with `cp` or typing it
straight into `edit /usr/local/bin/allsafe.sh`.

<!-- verify: file=/usr/local/bin/allsafe.sh -->
```sh
#!/bin/sh
dev light off
dev stove off
dev washer off
dev tv off
dev rx off
```

<!-- verify: continue -->
```console
$ chmod +x /usr/local/bin/allsafe.sh
$ allsafe.sh
```

Run it with `allsafe.sh` from any directory: `/usr/local/bin` is on every
machine's `PATH`.

<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOS.lua:231-245 -->

## Check whether the front door is open

Needs a Magnetic Contact (or better) on the door. Reads the device's own
state with `cat`, kept in a variable with `$( )`.

<!-- verify: file=/usr/local/bin/frontdoor.sh -->
```sh
#!/bin/sh
state=$(cat /dev/door0)
if [ "$state" = "open" ]; then
	echo "front door is open"
else
	echo "front door is shut"
fi
```

<!-- verify: continue -->
```console
$ chmod +x /usr/local/bin/frontdoor.sh
$ frontdoor.sh
front door is shut
```

On a real machine `door0` is whichever door the discovery numbered
first; check with `dev door` before you rely on this script. On the bare
machine this page's harness runs against there is no `door0` at all, so
`cat` quietly hands the script an empty reading rather than a refusal,
and the script reports "shut". A script that cares about the difference
should check `dev door0` for `no such device` first; see
[[Controlling Devices]] for what a missing device actually answers.

## Open or close every curtain from one script

Needs a Curtain Motor. Takes the direction as its first argument, the
way the mod's own Home Automation floppy shows.

<!-- verify: file=/usr/local/bin/curtains.sh -->
```sh
#!/bin/sh
if [ "$1" = "open" ]; then
	dev curtain open
elif [ "$1" = "close" ]; then
	dev curtain close
else
	echo "usage: curtains.sh open|close"
fi
```

<!-- verify: continue -->
```console
$ chmod +x /usr/local/bin/curtains.sh
$ curtains.sh close
$ curtains.sh open
$ curtains.sh sideways
usage: curtains.sh open|close
```

## Toggle one light without checking its state first

Needs a Relay. `toggle` reads the device itself and writes the opposite,
so you never have to know whether it is on or off before you ask.

<!-- verify: continue -->
```console
$ dev light0 toggle
dev: light0: no such device
```

On this bare harness `light0` does not exist, which is exactly the
refusal a real machine gives about a number nothing is wired to; try
`dev light` first to see which ids are really there before toggling one.

## Not verified yet

Whether a script left running with `&` and reading a device in a loop
(polling a sensor every few seconds, say) behaves the same as one run to
completion; the persistence of a backgrounded job is new in 0.5.0 and was
not exercised here against a device read.

## See Also

- [[Hardware Modules]]
- [[Cables and Wiring]]
- [[The dev Directory]]
- [[Controlling Devices]]
- [[Recipes Scheduling]]
