# Command jobs

`jobs` lists the background jobs on this machine: what `&` started, and what nobody is watching right now.

## Usage

```text
jobs
```

`jobs` is one of the words the shell itself is, like `cd` and `exit`: there is no file in `/bin` called `jobs` (see [[Shell Basics]]).

## Options

None. `jobs` takes no arguments at all.

## Example

With nothing running in the background, `jobs` prints nothing:

<!-- verify: fresh user=root -->
```console
# jobs
```

<!-- verify: skip reason="a listed background job needs a real '&' to exist; vmrun surfaces '&' as an unhandled 'job' control the harness cannot answer yet (see _verify/vmrun.lua's Vmrun.exec)" -->
```console
$ sleep 30 &
[1] 2
$ jobs
[2] sleeping sleep 30
```

The bracketed number is the job's slot (what `fg %1` and `kill %1` take), the word after it is its state (`running`, `sleeping`, `waiting`, `output` or `remote`), and the rest of the line is the command that started it, cut to 45 characters.

`jobs` never lists the prompt's own line or a crontab job: only what a survivor (any survivor logged in on this machine) put in the background.

## Errors

| Message | When |
| --- | --- |
| `jobs: usage: jobs` | any argument given |

<!-- verify: continue -->
```console
# jobs extra
jobs: usage: jobs
```

## Who can run it

Anybody. `jobs` lists every background job on the machine, whoever started it: there is one job book per computer, not one per account or per shell (see [[Commands Shell and Processes]]).

## See Also

- [[Command ps]]
- [[Command fg]]
- [[Command kill]]
- [[Commands Shell and Processes]]

## Not verified yet

The exact wording of a listed job's state word while it is really running (as opposed to the empty list shown above) is written from the code but not replayed by the harness; see the skip block above.

<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSVM.lua:3736-3748; 42/media/lua/shared/CeroSec/OS/CeroSecOSVM.lua:3857-3886; 42/media/lua/shared/CeroSec/OS/CeroSecOSShell.lua:738-739 -->
