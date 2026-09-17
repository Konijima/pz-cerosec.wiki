# Shell Basics

The shell is the program that reads what you type at the terminal and runs
it. This page covers the small pieces every script and every command line
is built from.

## Variables

A variable holds text. Set one with `name=value` (no spaces around the
`=`), read it back with `$name` or `${name}`.

<!-- verify: fresh user=root -->
```console
# x=5
# echo $x
5
# y=hello
# echo ${y}world
helloworld
```

`${name}` is only needed when the variable name would otherwise run into
the text after it, as in `${y}world` above: `$yworld` would look for a
variable called `yworld`, which does not exist.

<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSScript.lua:38 -->

## Quoting

Double quotes (`"..."`) still let `$variables` expand inside them, and keep
the result as one piece even if it contains spaces. Single quotes (`'...'`)
turn off all expansion: what you see is what you get.

<!-- verify: fresh user=root -->
```console
# echo a b   c
a b c
# echo "a b   c"
a b   c
# echo 'value is $x'
value is $x
```

Unquoted text is split on blanks and repeated blanks collapse, which is why
the first `echo` above lost the extra spaces and the quoted ones did not.

<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSScript.lua:49 -->

## `$?`, the exit status

Every command leaves behind a status: `0` for success, anything else for a
failure. `$?` reads the status of the last command.

<!-- verify: fresh user=root -->
```console
# false
# echo $?
1
# true
# echo $?
0
```

<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSScript.lua:40,284 -->

## See Also

- [[Pipes and Redirection]]
- [[Scripting Basics]]
- [[Control Flow]]
- [[Script Limits]]
- [[Command Index]]
