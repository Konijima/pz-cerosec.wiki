# Recipes: Files and Text

Short scripts and one-liners built from [[Commands Files]] and [[Commands Text]]. Copy one, paste it at your own prompt, and change the names for your own files.

## Search every file under a folder for a word

`grep` alone only looks at the files you name; to search a whole tree, hand it every file `find` turns up. The `+` at the end gathers every match onto one `grep` line, which is also what makes `grep` show which file each hit came from.

<!-- verify: fresh user=root -->
```console
$ mkdir notes
$ echo shift starts at 8am > notes/monday.txt
$ echo nothing scheduled > notes/tuesday.txt
$ find notes -type f -exec grep shift {} +
notes/monday.txt:shift starts at 8am
```

<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSShell.lua:3630 -->

## Count how many lines, words and characters are in a file

`wc` with no flags prints all three, in that order.

<!-- verify: continue -->
```console
$ wc notes/monday.txt
     1      4     19 notes/monday.txt
```

<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSShell.lua:2739 -->

## Sort a list and drop the duplicates

`sort` puts equal lines next to each other; `uniq` needs that to find the duplicates at all, which is why the two are almost always run together.

<!-- verify: continue -->
```console
$ printf "bob\nalice\nbob\ncarol\nalice\n" > names.txt
$ sort names.txt | uniq
alice
bob
carol
```

<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSShell.lua:2859 -->

## Back up a folder into one file, and get it back

`tar` folds a whole directory into one archive file, and unfolds it again later.

<!-- verify: continue -->
```console
$ tar cf notes-backup.tar notes
$ tar tf notes-backup.tar
notes
notes/monday.txt
notes/tuesday.txt
$ rm -r notes
$ tar xf notes-backup.tar
$ cat notes/monday.txt
shift starts at 8am
```

<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSShell.lua:4184 -->

## Save a command's output while it still scrolls by

`tee` writes to the screen and to a file at the same time, so you keep a copy without losing sight of what ran.

<!-- verify: continue -->
```console
$ ls notes | tee notes-listing.txt
monday.txt
tuesday.txt
$ cat notes-listing.txt
monday.txt
tuesday.txt
```

<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSShell.lua:3298 -->

## Pull one column out of a colon-separated file

`cut -d: -f` is how `/etc/passwd`'s own format is meant to be read: pick the delimiter, then the field.

<!-- verify: fresh user=root -->
```console
$ cut -d: -f1 /etc/passwd
root
admin
```

<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSShell.lua:3076 -->

## Find the biggest files under a folder

There is no single command for this here; `find` lists the files and `wc -c` weighs each one, and `sort -rn` puts the heaviest first.

<!-- verify: fresh user=root -->
```console
$ mkdir logs
$ printf "a short line\n" > logs/small.txt
$ printf "a rather longer line than the other one\n" > logs/big.txt
$ find logs -type f -exec wc -c {} \; | sort -rn
    39 logs/big.txt
    12 logs/small.txt
```

<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSShell.lua:2739 -->

## See Also
- [[Commands Files]]
- [[Commands Text]]
- [[Recipes Index]]
- [[Shell Basics]]

Not verified yet: byte-for-byte behavior under Kahlua (this page's examples were only run under lua5.1; see `_verify/README.txt`).
