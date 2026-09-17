# Command find

Walks a directory tree and prints (or acts on) what it finds.

## Usage

```text
find <path>... [expression]
```

## Options

| Expression | Meaning |
| --- | --- |
| `-name PATTERN` | Only entries whose name matches the glob pattern. |
| `-type f` | Only files. |
| `-type d` | Only directories. |
| `-print` | Print the matches. Implied when no other action is given. |
| `-exec CMD ARGS ; ` | Run `CMD` once per match, with `{}` standing for the match's path. |
| `-exec CMD ARGS {} +` | Run `CMD` once, with every match gathered onto the end of the line. |

A bare `;` ends a shell line here, exactly as it does on a real Unix, so the `;` after `-exec` has to be written `\;` (backslash then semicolon) to reach `find` at all.

## Example

<!-- verify: fresh user=root -->
```console
$ mkdir logs
$ touch logs/a.log
$ touch logs/b.log
$ touch logs/notes.txt
$ find logs -name "*.log"
logs/a.log
logs/b.log
$ find logs -type f -exec cat {} \;
```

<!-- verify: continue -->
```console
$ find / -bogus
find: -bogus: unknown option
```

## Errors

| Message | Why |
| --- | --- |
| `find: NAME: no such file` | The starting path is not there. |
| `find: NAME: permission denied` | A directory in the tree could not be entered; the walk keeps going past it. |
| `find: FLAG: unknown option` | A flag `find` does not know. |
| `find: usage: find <path>... [expression]` | A `-exec` with no terminator, an empty `-name`/`-type` value, or no starting path. |

The `+` form is what makes `grep` (which has no `-r` of its own) show which file each hit came from: see the search recipe on [[Recipes Files and Text]].

## See Also

- [[Commands Files]]
- [[Command ls]]
- [[Command grep]]
- [[Files and Folders]]

<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSShell.lua:3630 -->
