# Formatting and Disk Limits

One sentence: what `newfs` gives you on a fresh floppy, the fixed
4096 byte / 32 inode ceiling every disk shares, and what a full or
unformatted one answers back. See [[Floppy Disks]] for inserting,
mounting and copying.

## Capacity, and formatting a disk

Every floppy holds the same amount, whatever its colour or label: 4096
bytes and 32 inodes, the number `newfs <device>` prints back after it wipes
whatever was on the disk and gives it a brand new, empty filesystem owned
by whoever ran the command. It is the only way to clear a disk from the
shell: the file it just erased is gone, the same as any format on any
Unix. Once mounted, that same 4096/32 pair shows up as an extra pair of
rows in `df`.

<!-- verify: skip reason="both newfs and a mounted df row need a disk in the drive, a world state vmrun cannot create" -->
```console
$ newfs /dev/fd0
/dev/fd0: 4096 bytes, 32 inodes
$ mount /dev/fd0 /mnt
$ df
Filesystem   Size   Used  Avail  Use%
hda         65536   2796  62740    5%
nodes         512    107    405   21%
fd0           4096      0   4096    0%
fd0 nodes       32      0     32    0%
```

Without a disk in the drive, `df` only ever shows the hard disk, and never
an `fd0` row at all:

<!-- verify: fresh user=root -->
```console
$ df
Filesystem   Size   Used  Avail  Use%
hda         65536   2796  62740    5%
nodes         512    107    405   21%
```

<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOS.lua:175-176; 42/media/lua/shared/CeroSec/OS/CeroSecOSDisk.lua:715-733 -->

## Not verified yet

Whether a disk that fills its 32 inodes but not its 4096 bytes (many
tiny files) answers a different error than one that fills the bytes
first; only the two capacity numbers themselves were confirmed here.

## See Also

- [[Floppy Disks]]
- [[The Floppy Disks of the World]]
- [[Files and Permissions]]
