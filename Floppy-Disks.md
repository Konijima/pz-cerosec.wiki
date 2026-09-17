# Floppy Disks

A 3.5 inch floppy is an item in the world, and also the machine's second,
tiny filesystem.

## What the disk actually is

What is written on a floppy lives in the ITEM, not in the computer: carry
the disk to another machine and everything on it, and who owns it, is still
there. The computer's own state only ever holds the disk that is in its
drive right now. The disk's saved shape carries its own version number,
`FLOPPY_VERSION`, separate from the hard disk's; a disk from an older
release stays readable as long as its version is at least
`OLDEST_FLOPPY_VERSION`.

Putting a disk in the slot and taking it back out are actions on the
computer object in the world, from the disk's own right click menu:
"Insert floppy" and "Eject floppy". This is a walk to the machine and a
timed action, the same shape as flipping the power switch, and it needs no
power: a spring and a lever work in a machine that has been off for weeks.

<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSDisk.lua:4-20; 42/media/lua/shared/CeroSec/OS/CeroSecOSDisk.lua:145-153; 42/media/lua/client/CeroSec/ISCeroSecDiskAction.lua:1-15; 42/media/lua/shared/Translate/EN/ContextMenu.json:10-11 -->

## The drive only exists with a disk in it

`/dev/fd0` is not a permanent file: it is mounted onto `/dev` for the length
of one command, and only while a disk is actually in the drive. A machine
with an empty drive, or no floppy drive built into it at all, answers about
`/dev/fd0` exactly the way it answers about anything else that is not
there.

<!-- verify: fresh user=root -->
```console
$ mount
/dev/hda on / type ufs (rw)
$ mount /dev/fd0 /mnt
mount: /dev/fd0: no such file
$ newfs /dev/fd0
newfs: /dev/fd0: no such file
```

<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSDisk.lua:22-25; 42/media/lua/shared/CeroSec/OS/CeroSecOSDisk.lua:693-699 -->

A disk this bare still has to be formatted before anything can be mounted
or copied onto it: see [[Formatting and Disk Limits]] for `newfs`, the
4096 byte / 32 inode ceiling, and what `df` shows for it.

## Mounting it

`mount /dev/fd0 <dir>` puts the root of the disk's own tiny filesystem at
`<dir>`, the same as mounting any device on any Unix. `mount` with no
arguments lists what is mounted, hard disk first:

```text
/dev/hda on / type ufs (rw)
/dev/fd0 on /mnt type ufs (rw)
```

Reading the drive is what mounting is, so mounting needs the same
permission as reading `/dev/fd0` itself: root or the sudo group (the drive
is mode 660, root:sudo). `umount <dir>` takes it back off, and refuses if
any session has its current directory inside the mount, or if the disk was
never formatted.

**Errors:** `mount: <device>: no such file` (no disk in the drive);
`mount: <device> on <dir>: Incorrect super block` (not formatted, see
`newfs`); `mount: <dir>: Device busy` (something already there, this drive
mounted elsewhere, or `<dir>` is `/` or `/dev`); `permission denied`;
`not a directory`.

<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSDisk.lua:788-838 -->

## Copying files to and from it

There is no special copy command for a floppy: once it is mounted, its
files sit under the mount point like any other directory, so `cp`, `mv`
and `cat > file` all work on it exactly as they do on the hard disk.

<!-- verify: skip reason="cp onto a mounted floppy needs the disk mounted first, a world state vmrun cannot create" -->
```console
$ cp notes.txt /mnt
```

`tar` is the practical way to move more than one file at once, because a
disk only holds 4096 bytes and mounting one, copying files in one at a
time, then unmounting is slow to play out by hand. The archive itself does
not need a floppy to make or read; only carrying it there does:

<!-- verify: fresh user=root -->
```console
# echo one > a.txt
# echo two > b.txt
# tar cf pack.tar a.txt b.txt
# tar tf pack.tar
a.txt
b.txt
# rm a.txt b.txt
# tar xf pack.tar
# cat a.txt
one
# cat b.txt
two
```

A real tar packs each member in 512 byte blocks behind a 512 byte header,
which would cost a ten line note a quarter of this machine's whole floppy.
So this tar's container is a text file instead, a header line per member
and the bytes after it: see [[What Is Not Unix Here]].

<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSShell.lua:4186-4230; 42/media/lua/shared/CeroSec/OS/CeroSecOSShell.lua:923-928 -->

## The label

A disk can carry a sticker, up to 24 characters, letters, digits, spaces,
hyphens and periods only. It is not written from the shell: it comes from
the disk's own inventory menu, "Label floppy" on a blank sticker,
"Change the floppy's label" or "Erase the floppy's label" once one is
written. The label shows at the end of the `mount` and `df` lines for that
disk, in its own brackets, after the mount options.

<!-- verify: skip reason="writing a label is an inventory menu action (CeroSecFloppyMenu) on an item, not a shell command; vmrun has no inventory" -->
```console
$ mount
/dev/fd0 on /mnt type ufs (rw) (payroll)
```

<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSDisk.lua:155-188; 42/media/lua/shared/CeroSec/OS/CeroSecOSDisk.lua:761-768; 42/media/lua/client/CeroSec/CeroSecFloppyMenu.lua:1-14 -->

## Not verified yet

- No hard links exist anywhere on this machine, the floppy included (see
  [[What Is Not Unix Here]]), but this page has not separately confirmed
  that a floppy's own filesystem enforces the same rule the hard disk does.
- What happens to a mounted floppy's files if the disk item is ejected from
  the world while still mounted (not chased down in the code for this page).

## See Also

- [[Formatting and Disk Limits]]
- [[The Floppy Disks of the World]]
- [[Files and Permissions]]
- [[Commands Devices and Network]]
- [[What Is Not Unix Here]]
