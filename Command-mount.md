# Command mount

`mount` lists the mounted filesystems, or mounts the floppy drive on a directory.

## Usage

```text
mount [<device> <dir>]
```

## Options

None; with no operands it lists, with two it mounts.

## Example

<!-- verify: fresh user=root -->
```console
$ mount
/dev/hda on / type ufs (rw)
$ mount /dev/fd0 /mnt
mount: /dev/fd0: no such file
```

A machine's own disk (`/dev/hda`) is always mounted on `/` and cannot be listed as absent; a floppy drive only exists as a device once one is present in the world, so on a bare machine (or one with no floppy drive built into it) `/dev/fd0` is simply not there.

<!-- verify: skip reason="a floppy drive is a world device (mountDev/env.devices); vmrun mounts no floppy drive to format or mount" -->
```console
$ newfs /dev/fd0
/dev/fd0: 4096 bytes, 32 inodes
$ mount /dev/fd0 /mnt
$ mount
/dev/hda on / type ufs (rw)
/dev/fd0 on /mnt type ufs (rw)
```

## Errors

| Message | When |
| --- | --- |
| `mount: <dir>: Device busy` | something is already mounted there, this very drive is mounted elsewhere, or `<dir>` is `/` or `/dev` |
| `mount: <device> on <dir>: Incorrect super block` | the disk in the drive has never been formatted, see `newfs` |
| `permission denied` | the caller cannot read the drive |
| `not a directory` | `<dir>` is not a directory |

## Who can run it

Reading the drive is what mounting is, and the drive is 660 root/sudo like every other device: root or the sudo group.

## See Also

- [[Commands Devices and Network]]
- [[Command newfs]]
- [[Command umount]]
- [[Floppy Disks]]

<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSDisk.lua:721-838 -->
