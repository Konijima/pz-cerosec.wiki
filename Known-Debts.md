# Known Debts

One sentence: old bug reports and docs about
[[What Is Not Unix Here]] that this page rechecks against the current
code, so a claim that is no longer true does not keep circulating.

## Rechecked against the code

**No hard links.** `ln` without `-s` is refused outright:

<!-- verify: fresh user=root -->
```console
$ ln a b
ln: usage: ln -s <target> <name>
```

The reason is not stylistic: the game copies a saved state by recursion, so
two names pointing at one file would become two independent files the first
time the machine was picked up. See [[Files and Permissions]].

<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSShell.lua:923-935 -->

**`sudo cd` is silent.** Checked above: this is no longer true. The code
refuses it by name (`sudo: cd: command not found`) since `SYSTEM_VERSION 18`.
A page or note that still calls this a live bug is describing an old build.

**Tab completion reads `/bin`, not `PATH`.** Also not true in the current
code. `CeroSecOS.complete` walks every directory the console's own `PATH`
variable names, in order, the same list a bare word would be looked up on --
so a command in `~/bin` completes once `PATH` names that directory, exactly
as a real ksh's Tab has done since the eighties. This cannot be shown as a
replayed `console` block (the wiki's harness drives command lines, not the
Tab key's own `complete` order), so it is written here from the code, not
from a transcript.

<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSComplete.lua:242-251; 42/media/lua/server/CeroSec/SCeroSecSystem.lua:2257-2262 -->

**`$((5 % $1))` with a positional parameter.** Also not a real limit: this
machine's arithmetic reader recognises `$1`..`$9`, `$#`, `$?`, `$$` and
`${name}` directly inside `$(( ))`, the same four the word reader already
knows, specifically because a real shell expands them before arithmetic runs
and a reader that only knew bare names would answer "bad arithmetic" for
every one of them.

<!-- verify: file=/root/mod.sh -->
```sh
#!/bin/sh
echo $((5 % $1))
```
<!-- verify: continue -->
```console
$ chmod +x mod.sh
$ ./mod.sh 3
2
```
<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSVM.lua:907-926 -->

## Not verified yet

- `jobs` really being one book per machine and not per session: true in the
  code cited above, but not reproduced through the harness (see the skip
  block on [[What Is Not Unix Here]]).
- The exact TNC banner text `cu -l /dev/radio0` prints, and whether it
  differs by machine: needs a world radio object this harness does not have.
- Whether any other debt beyond the four checked above is still declared in
  `CeroSecOS.DEVIATIONS` and has since been fixed the way `sudo cd` was; only
  the four the mandate for this page named were rechecked.

## See Also

- [[What Is Not Unix Here]]
- [[Files and Permissions]]
- [[Command Index]]
