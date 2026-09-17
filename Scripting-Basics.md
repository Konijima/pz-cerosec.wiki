# Scripting Basics

Command substitution, arithmetic, wildcards, comments, and how to write and run a script on this machine. See [[Shell Basics]] for variables, quoting and `$?`, and [[Pipes and Redirection]] for `|`, `>`, `>>`, `;`, `&&`, `||`.

## Command substitution

`$(command)` runs `command` and drops its output, with the trailing
newline removed, into the line around it.

<!-- verify: fresh user=root -->
```console
# echo $(echo nested)
nested
# z=$(echo 7)
# echo $z
7
```

<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSScript.lua:45,132-169 -->

## Arithmetic

`$((expression))` computes with whole numbers: `+ - * /` and `%` (the
remainder), and parentheses to group.

<!-- verify: fresh user=root -->
```console
# echo $((2+3))
5
# echo $((10 / 3))
3
# echo $((10 % 3))
1
# echo $((2*(3+4)))
14
```

Division is integer division: `10 / 3` is `3`, not `3.33`. There is no `**`
(power), no bitwise operators, and no comparison inside `$(( ))` (`$((1==1))`
is a syntax error here, unlike in a real `sh`); use `test`/`[ ]` for
comparisons instead, see [[Control Flow]].

<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSVM.lua:978-997 -->

## Wildcards: `*` and `?`

There is no filename wildcard expansion at the shell prompt. Typing `*` or
`?` on a command line is passed through literally, exactly as typed; the
shell never looks at the disk to expand it.

<!-- verify: fresh user=root -->
```console
# echo *
*
# echo ?
?
# echo he?lo
he?lo
```

The one place `*`, `?` and `[...]` mean something is inside `find`'s own
`-name` argument, which reads them itself: see
[[Command find]].

<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSShell.lua:3377-3386 -->

## Comments

A `#` that starts a word, and is not inside quotes, begins a comment that
runs to the end of the line. A script's first line, `#!/bin/sh`, is a
comment for exactly this reason: the shell that reads the file skips it
like any other.

<!-- verify: fresh user=root -->
```console
# echo hi # this is a comment
hi
```

<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSScript.lua:54-56 -->

## Making a script and running it

Write your commands to a file and give it a `#!/bin/sh` first line, the
way every script on this machine is expected to start (see
[[The Editor]] for how to create the file at the keyboard). A freshly
written file is not executable yet:

<!-- verify: fresh user=root -->
```console
# pwd
/root
```
<!-- verify: file=/root/hi.sh -->
```sh
#!/bin/sh
echo hello-from-script
```
<!-- verify: continue -->
```console
# ./hi.sh
./hi.sh: permission denied
# chmod +x /root/hi.sh
# ./hi.sh
hello-from-script
```

`chmod +x` sets the file's execute bit; after that, `./hi.sh` (the file in
the current directory) or `/root/hi.sh` (its full path) both run it. There
is a second way that skips the permission entirely: `sh path/to/script`
runs the file's text without needing the execute bit at all, the same way
a real `sh scriptname` does.

<!-- verify: file=/root/hi2.sh -->
```sh
#!/bin/sh
echo hi2
```
<!-- verify: continue -->
```console
# sh /root/hi2.sh
hi2
```

Typing just `hi.sh`, with no `/` in front of it, does not find a script
sitting in your own directory, even though it is now executable:

<!-- verify: continue -->
```console
# hi.sh
hi.sh: command not found
```

<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSShell.lua:5674-5684 -->

## `PATH`

`PATH` is the list of directories the shell searches for a plain command
name (one with no `/` in it, like `ls`), separated by `:`. On this
machine it defaults to `/bin:/usr/local/bin`, set once at login; a script
run from that shell inherits it. A word that contains a `/`, like `./hi.sh`
or `/root/hi.sh` above, is a path already and is never looked up in `PATH`
at all, which is why a script of your own always needs one of those forms,
or `sh`, rather than its bare name.

Not verified yet: the harness this wiki checks its examples against logs a
session in directly, without going through the machine's own login step
that sets `PATH`, so `echo $PATH` cannot be shown here matching a real
session. The default path itself is read straight from the source cited
below.

<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOS.lua:227,235,250; 42/media/lua/shared/CeroSec/OS/CeroSecOSShell.lua:5705-5709 -->

## See Also

- [[Shell Basics]]
- [[Pipes and Redirection]]
- [[Control Flow]]
- [[Script Limits]]
- [[The Editor]]
- [[Command Index]]
