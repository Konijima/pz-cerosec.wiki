# Control Flow

Scripts do more than run one command after another. This page covers the
pieces that make a script branch and repeat. See [[Shell Basics]] first if
you have not read it: this page assumes you know `$?`, quoting and
`$(( ))`. See [[Functions and Parameters]] for functions, `$1`/`$#`/`$@`,
`read` and `exit`.

## `if` / `elif` / `else`

<!-- verify: fresh user=root -->
```console
# pwd
/root
```
<!-- verify: file=/root/t1.sh -->
```sh
#!/bin/sh
if [ "$1" = a ]; then
  echo is-a
elif [ "$1" = b ]; then
  echo is-b
else
  echo is-other
fi
```
<!-- verify: continue -->
```console
# chmod +x /root/t1.sh
# ./t1.sh a
is-a
# ./t1.sh b
is-b
# ./t1.sh z
is-other
```

`elif` and `else` are both optional, and there can be as many `elif`
clauses as you want. `fi` (`if` spelled backwards) always closes it.

<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSScript.lua:24-25 -->

## `test` and `[ ]`

`[ ]` is another name for the `test` command; `[ expr ]` and `test expr`
are the same thing. Every operator below is what this machine actually
supports, derived straight from the code and proven one at a time:

| operator | true when |
| --- | --- |
| `-z S` | `S` is empty |
| `-n S` | `S` is not empty |
| `-e P` | `P` exists |
| `-f P` | `P` is a file |
| `-d P` | `P` is a directory |
| `-r P` | `P` is readable |
| `-w P` | `P` is writable |
| `-x P` | `P` is executable |
| `A = B` | strings equal |
| `A != B` | strings not equal |
| `A -eq B` / `-ne` / `-lt` / `-le` / `-gt` / `-ge` | numeric compare |
| `E1 -a E2` | both true (and) |
| `E1 -o E2` | either true (or) |
| `! E` | negate |

<!-- verify: fresh user=root -->
```console
# [ 1 -eq 1 ] && echo eq-ok
eq-ok
# [ 1 -lt 2 ] && echo lt-ok
lt-ok
# [ abc = abc ] && echo streq-ok
streq-ok
# [ -z "" ] && echo z-ok
z-ok
# [ -n abc ] && echo n-ok
n-ok
# [ -d /root ] && echo d-ok
d-ok
# [ 1 -eq 1 -a 2 -eq 2 ] && echo and-ok
and-ok
# [ 1 -eq 2 -o 2 -eq 2 ] && echo or-ok
or-ok
# [ ! 1 -eq 2 ] && echo not-ok
not-ok
```

There is no `-a`/`-b`/`-c`/`-p`/`-s`/`-u`/`-g`/`-k`/`-L`/`-S` file test
beyond `-e`, `-f`, `-d`, `-r`, `-w`, `-x` above, and no `-lt`/`-gt` string
comparison (`<` and `>` inside `[ ]`, quoted or not, are not operators
here at all): if it is not in the table, it does not exist.

<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSVM.lua:1173-1252 -->

## `for`

`for NAME in word word word; do ... done` runs the body once per word,
with `NAME` set to that word each time.

<!-- verify: fresh user=root -->
```console
# for i in 1 2 3; do echo n=$i; done
n=1
n=2
n=3
```

<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSScript.lua:26 -->

## `while` and `until`

`while` repeats as long as its test succeeds; `until` repeats as long as
its test fails (that is, until it finally succeeds).

<!-- verify: fresh user=root -->
```console
# i=0; while [ $i -lt 3 ]; do echo w=$i; i=$((i+1)); done
w=0
w=1
w=2
# i=0; until [ $i -ge 3 ]; do echo u=$i; i=$((i+1)); done
u=0
u=1
u=2
```

<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSScript.lua:27-28 -->

## `break` and `continue`

`break` leaves the innermost loop immediately. `continue` skips straight
to the loop's next round.

<!-- verify: fresh user=root -->
```console
# for i in 1 2 3 4; do if [ $i -eq 3 ]; then break; fi; echo b=$i; done
b=1
b=2
# for i in 1 2 3 4; do if [ $i -eq 2 ]; then continue; fi; echo c=$i; done
c=1
c=3
c=4
```

<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSVM.lua:1516-1517,3270 -->

## `case`

`case` matches one word against a list of patterns, running the first
clause that matches. `|` inside a clause tries several patterns at once,
and `*` matches anything and is the usual catch-all last clause.

<!-- verify: fresh user=root -->
```console
# x=cat; case $x in cat) echo meow;; dog|wolf) echo bark;; *) echo other;; esac
meow
```

<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSScript.lua:29-30 -->


## See Also

- [[Functions and Parameters]]
- [[Shell Basics]]
- [[Script Limits]]
- [[Command test]]
