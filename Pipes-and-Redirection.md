# Pipes and Redirection

How output moves between commands and into files, and the operators that chain commands by their exit status. See [[Shell Basics]] for variables, quoting and `$?`.

## Pipes

`|` sends the output of one command into the input of the next.

<!-- verify: fresh user=root -->
```console
# echo one two three | wc -w
     3
```

<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSScript.lua:22,337-342 -->

## Redirection

`>` sends a command's output to a file, replacing what was there. `>>`
appends instead of replacing.

<!-- verify: fresh user=root -->
```console
# echo hi > /root/f1
# cat /root/f1
hi
# echo more >> /root/f1
# cat /root/f1
hi
more
```

That is the whole of it: `<` (reading a file as input) and a separate
redirect for errors (`2>`, as in a real `sh`) do not exist here. Typing `<`
is a syntax error, and `2>` is not a special two characters at all: the `2`
is read as an ordinary argument and the `>` after it still redirects
output, which is why `ls /nope 2> /root/e1` fails with `ls`'s own usage
message instead of writing anything to `/root/e1`.

<!-- verify: fresh user=root -->
```console
# cat < /root/f1
sh: syntax error: unexpected '<'
# ls /nope 2> /root/e1
ls: usage: ls [-1laACF] [path]
```

<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSScript.lua:32;42/media/lua/shared/CeroSec/OS/CeroSecOSScript.lua:353-354 -->

## `;`, `&&`, `||`

`;` runs one command after another, no matter what the first one did.
`&&` runs the second command only if the first succeeded. `||` runs the
second command only if the first failed.

<!-- verify: fresh user=root -->
```console
# true ; echo after-semicolon
after-semicolon
# true && echo yes-and
yes-and
# false && echo no-and
# false || echo yes-or
yes-or
```

<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSScript.lua:21,295,879-912 -->

## See Also

- [[Shell Basics]]
- [[Control Flow]]
- [[Command Index]]
