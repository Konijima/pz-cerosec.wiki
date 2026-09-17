# Command tar

Stores files in one archive, or lists or extracts one. The letters are written together as one word, the way tar has always taken them (`tar cvf`, not `tar -c -v -f`).

## Usage

```text
tar c|x|t[v]f <archive> [path]...
```

## Options

| Letter | Meaning |
| --- | --- |
| `c` | Create an archive. |
| `x` | Extract an archive. |
| `t` | List an archive's contents. |
| `v` | Verbose: name each file as it is stored, listed or extracted. |
| `f` | Required: an archive filename follows. |

## Example

<!-- verify: fresh user=root -->
```console
$ mkdir project
$ echo hello > project/a.txt
$ echo world > project/b.txt
$ tar cf backup.tar project
$ tar tf backup.tar
project
project/a.txt
project/b.txt
$ rm -r project
$ tar xf backup.tar
$ cat project/a.txt
hello
```

## Errors

| Message | Why |
| --- | --- |
| `tar: usage: tar c|x|t[v]f <archive> [path]...` | No `c`/`x`/`t`, no `f`, or two of `c`/`x`/`t` together. |
| `tar: LETTER: unknown option` | A letter that is not `c`, `x`, `t`, `v` or `f`. |
| `tar: NAME: no such file` | With `x` or `t`, the archive is not there. |
| `tar: NAME: not a tar archive` | The file named is not one this `tar` wrote. |

## See Also

- [[Commands Files]]
- [[Command cp]]
- [[Command find]]
- [[Files and Folders]]

<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSShell.lua:4184 -->
