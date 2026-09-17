# Command umount

`umount` unmounts a filesystem.

## Usage

```text
umount <dir>
```

## Example

<!-- verify: fresh user=root -->
```console
$ umount /mnt
umount: /mnt: not mounted
```

<!-- verify: skip reason="unmounting a real floppy needs one mounted first, which needs the world's floppy device" -->
```console
$ umount /mnt
```

`umount` refuses to unmount the ground under anybody: a session (this one, or another logged in over the wire) whose working directory is the mount point or below it keeps the drive busy.

## Errors

| Message | When |
| --- | --- |
| `umount: <dir>: not mounted` | nothing is mounted there |
| `umount: <dir>: Device busy` | somebody is standing in it |
| `permission denied` | the caller cannot read the drive |

## Who can run it

Reading the drive is what unmounting checks: root or the sudo group (mode 660).

## See Also

- [[Commands Devices and Network]]
- [[Command mount]]
- [[Command newfs]]
- [[Floppy Disks]]

<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSDisk.lua:840-912 -->
