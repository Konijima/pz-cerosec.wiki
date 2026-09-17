# Command more

Shows a file a screenful at a time. On a screen too small to hold it all, it stops with a `--More--` prompt; a space shows the next screenful, Enter shows one more line, and `q` quits.

## Usage

```text
more [file]...
```

## Example

<!-- verify: fresh user=root -->
```console
$ printf "one\ntwo\nthree\n" > short.txt
$ more short.txt
one
two
three
```

## Errors

| Message | Why |
| --- | --- |
| `more: usage: more [file]...` | No file was named and there is no pipe into it either. |
| `more: NAME: no such file` | The file is not there. |
| `more: not a terminal` | Nothing is at the keyboard to answer the `--More--` prompt. |

## See Also

- [[Commands Text]]
- [[Command head]]
- [[Command tail]]
- [[Shell Basics]]

## Not verified yet

Not verified yet: what the `--More--` prompt itself looks like on screen, since that only appears once a file is longer than one screen; this page's harness (`_verify/vmrun.lua`) shows a short file printing straight through.

<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSShell.lua:4934 -->
