# The Diagnostics Disk

One sentence: the CEROSEC DIAGNOSTICS floppy runs the shell-side half of
[[the self-test|Self-Test and Diagnostics]] entirely inside the simulated
computer, with no Debug Window needed once it is in your drive.

## Getting one and running it

There is also a **CEROSEC DIAGNOSTICS** floppy that runs the shell-side
checks entirely inside the simulated computer, with no debug window needed
once it is in hand. It is never found in the world (it has no weight, so
nothing ever rolls it); the only way to get one is the Debug Window's own
"give diagnostics disk" action, gated the same way the rest of that window is.

<!-- src: 42/media/lua/shared/CeroSec/CeroSecContent.lua:3337-3343; 3376 -->

Once it is inserted, the exact procedure, straight from the floppy's own
`README.TXT`:

```text
mount /dev/fd0 /mnt
sh /mnt/selftest.sh
```

<!-- src: 42/media/lua/shared/CeroSec/CeroSecContent.lua:3475-3487 -->

`selftest.sh` runs twenty-six checks covering `echo`, pipes, `cut`, `sort`,
`wc`, `grep`, `tee`, arithmetic (including the same 32-bit overflow edge the
engine self-test checks), loops, `read`, `mkdir`/`chmod`/permissions, `rm`,
`find`/`which`, `date`, `df`, `/dev`, `who`/`hostname`/`id`, `uptime`, and
`mkpasswd`.
It prints a line for every check that failed, then the same `PASS n FAIL m`
shape, and writes that verdict into `RESULTS.TXT` on the same floppy, with
the failing lines underneath it:

<!-- src: 42/media/lua/shared/CeroSec/CeroSecContent.lua:3378-3453 -->

```text
CEROSEC SELFTEST PASS 26 FAIL 0
```

<!-- src: 42/media/lua/shared/CeroSec/CeroSecContent.lua:3458-3468 -->

`RESULTS.TXT` starts out world-writable on purpose, since `/mnt` itself
belongs to root: without that, an ordinary account running the script would
get `permission denied` on its last few lines.
The script cleans up its own scratch files in your home directory when it is
done, win or lose.

<!-- src: 42/media/lua/shared/CeroSec/CeroSecContent.lua:3471-3474 -->

## Not verified yet

Whether the floppy's own README.TXT wording differs across mod versions;
this page quotes the procedure as shipped in the current build only.

## See Also

- [[Self-Test and Diagnostics]]
- [[Floppy Disks]]
- [[The Floppy Disks of the World]]
