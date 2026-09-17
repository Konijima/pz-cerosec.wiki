# Command newfs

`newfs` puts a fresh, empty filesystem on the floppy in the drive.

## Usage

```text
newfs <device>
```

## Example

<!-- verify: fresh user=root -->
```console
$ newfs /dev/fd0
newfs: /dev/fd0: no such file
```

<!-- verify: skip reason="the floppy drive is a world device vmrun does not mount" -->
```console
$ newfs /dev/fd0
/dev/fd0: 4096 bytes, 32 inodes
```

Everything that was on the disk is gone. Unlike a real newfs, which prints a block of cylinder-group and super-block figures no machine this small has, this one prints only the two numbers this disk has: its size and its inode count (see [[What Is Not Unix Here]]).

## Errors

| Message | When |
| --- | --- |
| `newfs: <device>: not a floppy drive` | the device named is not a floppy drive |
| `permission denied` | the caller cannot write the drive |
| `newfs: <device>: Device busy` | the disk is already mounted somewhere |

## Who can run it

Writing the drive's super block needs `w` on it: root or the sudo group (mode 660).

## See Also

- [[Commands Devices and Network]]
- [[Command mount]]
- [[Command umount]]
- [[Floppy Disks]]

<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSDisk.lua:702-736 -->
