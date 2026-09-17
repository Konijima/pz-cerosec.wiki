# Recipes Index

Ready-to-paste lines and short scripts, one page per area. This page is
where to start: how to get text onto the machine at all, and where each
recipe page lives.

## Pasting a line at the prompt

The terminal's input line takes the ordinary paste shortcut (Ctrl+V on the
platforms this mod ships on); there is no CeroSec-specific paste key. Its
real ceiling is 240 characters, the shell's own line buffer. A short
command pastes straight in; a whole script does not belong here, it belongs
in the editor below. Copy one line of a recipe, paste it, press Enter, and
read what comes back before pasting the next line.

## Writing a script with `edit`

A recipe longer than a line or two belongs in a file, run once it is saved.
`edit <file>` opens the in-terminal editor, which is the same text box in
its multi-line mode and takes the same paste. Its own two ceilings are
smaller than the prompt's and are the ones that matter for a script:

- **60 columns a line.** The editor does not wrap; a 61st character on a
  line is refused with "Line too long: 60 characters". Keep every line of a
  pasted script at or under 60 characters.
- **4096 bytes for the whole file.** "Buffer full: 4096 bytes" is what a
  script over that answers; this is also the box's own real ceiling in edit
  mode. A "Buffer full: 2000 typed characters" message past 2000 characters
  is only an early warning and does not stop typing or pasting.

A recipe on the pages below that is longer than a few lines says so next to
the script, so you know before pasting whether it needs trimming to fit.

## Making it executable and running it

<!-- verify: fresh user=root -->
```console
$ pwd
/root
```

<!-- verify: file=/root/report.sh -->
```sh
echo the machine says hello
```

<!-- verify: continue -->
```console
$ cat report.sh
echo the machine says hello

$ ./report.sh
./report.sh: permission denied
$ chmod +x report.sh
$ ./report.sh
the machine says hello
$ sh report.sh
the machine says hello
```

A freshly saved file is not executable by default; `chmod +x <file>` sets
the bit `ls -l` shows as the `x` in the owner's column. Once it is set,
`./<file>` and `sh <file>` both run it (`./` only when the file is in the
working directory or you give its path; a script on `PATH` needs neither).

## The six recipe pages

- [[Recipes Files and Text]]: everyday file work strung into short scripts
  (backing up a note, renaming a batch, counting something across files).
- [[Recipes Users]]: adding an account and putting it in the right groups,
  changing passwords, checking who can already do what.
- [[Recipes Devices]]: reading and switching what is under `/dev` from a
  script, and pointing at one device with `dev find`.
- [[Recipes Scheduling]]: queuing a job with `at`, a line that repeats with
  `crontab -e`, and reading what a scheduled job mailed you.
- [[Recipes Network]]: reaching another machine with `rlogin`, `rsh` and
  `rcp`, and reading who else is on the wire.
- [[Recipes Log and Cleanup]]: reading and trimming logs, clearing out
  scratch files, and other upkeep scripts.

## See Also

- [[Command Index]]
- [[The Editor]]
- [[Shell Basics]]
- [[Script Limits]]

Not verified yet: what a multi-line paste into the shell prompt does (no
CeroSec code hooks a paste event), and whether a paste that lands already
over a box's own ceiling (240 characters at the prompt, 4096 bytes in the
editor) is truncated or rejected outright; `_verify/STYLE.txt` flags the
same gap and this page does not resolve it.
