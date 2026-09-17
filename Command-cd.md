# Command cd

Changes the current directory. With no argument, it goes to your home directory.

## Usage

```text
cd [dir]
```

## Example

<!-- verify: fresh user=root -->
```console
$ pwd
/root
$ cd /etc
$ pwd
/etc
$ cd
$ pwd
/root
```

## Errors

| Message | Why |
| --- | --- |
| `cd: NAME: no such file` | The directory is not there. |
| `cd: NAME: not a directory` | It exists, but it is a file. |
| `cd: NAME: permission denied` | You may not enter it. |

## See Also

- [[Commands Files]]
- [[Command pwd]]
- [[Shell Basics]]

<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSShell.lua:1226 -->
