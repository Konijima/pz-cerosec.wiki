# Functions and Parameters

Shell functions, positional parameters, `read`, `exit`, and what this shell's control flow does not have. See [[Control Flow]] for `if`, `test`, loops and `case`.

## Functions

`name() { ... }` defines a function; calling `name` later runs its body,
with its own `$1`, `$2`, `$#` and `$@` set from whatever was passed.

<!-- verify: fresh user=root -->
```console
# pwd
/root
```
<!-- verify: file=/root/f.sh -->
```sh
#!/bin/sh
greet() {
  echo hello $1 count=$#
}
greet world extra
echo all=$@
```
<!-- verify: continue -->
```console
# chmod +x /root/f.sh
# ./f.sh x y
hello world count=2
all=x y
```

Note that `$1`, `$#` and `$@` inside the function belong to the CALL to
`greet` (`world extra`), not to the script itself (`x y`); they go back to
the script's own once the function returns.

<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSVM.lua:585,606-611,2186,2213,2222 -->

## Parameters: `$1`, `$#`, `$@`

Inside a script (or a function), `$1`..`$9` are the arguments it was
called with, `$#` is how many there are, and `$@` is all of them, space
separated. `$0` is the script's own name. These are read-only; you cannot
assign to `$1`.

A positional parameter is a plain string, but it drops straight into
`$(( ))` like any other variable, so arithmetic on an argument works with
no extra step:

<!-- verify: fresh user=root -->
```console
# pwd
/root
```
<!-- verify: file=/root/mod.sh -->
```sh
#!/bin/sh
echo $((5 % $1))
```
<!-- verify: continue -->
```console
# chmod +x /root/mod.sh
# ./mod.sh 3
2
```

<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSVM.lua:924-927,978-997 -->

## `read`

`read NAME` waits for a line typed at the keyboard and stores it in
`NAME`. It needs a real player at the terminal, so this wiki's own
verification harness (which drives the machine without a screen behind
it) cannot answer the prompt and cannot replay this one; it surfaces the
wait exactly as the terminal would, as an unhandled interactive prompt.

<!-- verify: skip reason="read blocks on real keyboard input (job.control == 'prompt'); the harness has no way to answer a live prompt" -->
```console
# read v
```

<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSVM.lua:1522-1531 -->

## `exit`

`exit` ends the running script (or, at the prompt, closes the session)
with a status: `exit 0` for success, `exit N` for any other status. With
no number, it uses the status the last command left in `$?`.

<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSVM.lua:1488,1754 -->

## What is not here

There is no subshell with `( ... )`: parentheses are not shell grammar on
this machine, they are just ordinary characters, so `(read v; echo $v)`
tries to run a command literally named `(read` and fails with "command
not found" rather than opening a subshell.

<!-- verify: fresh user=root -->
```console
# echo abc | (read v; echo got=$v)
(read: command not found
got=)
```

<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSScript.lua:32 -->


## See Also

- [[Control Flow]]
- [[Shell Basics]]
- [[Script Limits]]
