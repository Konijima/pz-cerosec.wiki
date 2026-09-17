# Command crontab

`crontab` lists, edits or drops your own crontab.

## Usage

```text
crontab -e|-l|-r
```

## Options

| Option | Meaning |
| --- | --- |
| `-l` | print the crontab |
| `-e` | open it in the editor |
| `-r` | remove it entirely |

## Example

<!-- verify: fresh user=root -->
```console
$ crontab -l
no crontab for root
$ crontab -r
no crontab for root
```

<!-- verify: skip reason="crontab -e opens the in-terminal editor (the edit control); vmrun's checkrunner does not answer interactive controls yet" -->
```console
$ crontab -e
0 4 * * * echo the drive is off > /home/admin/night.log
```

There is no `-u`: an account (even root) edits only its own crontab, exactly as Vixie's `-u` requires a flag this machine never added; root who wants somebody else's crontab reads the file directly under `/var/spool/cron`.

A crontab line is five fields (minute, hour, day of month, month, day of week: `*`, a list, a range, or a step) and then the command, or one of the shorthands `@reboot`, `@hourly`, `@daily`/`@midnight`, `@weekly`, `@monthly`, `@yearly`/`@annually`. A line `crontab -e` will not install answers with the file, the line number, and Vixie's own eight words for what was wrong, for example:

```text
"/var/spool/cron/admin":1: bad minute
```

## Errors

| Message | When |
| --- | --- |
| `no crontab for <user>` | the account has no crontab yet |
| `crontab: usage: crontab -e\|-l\|-r` | a wrong shape of arguments |
| a malformed saved line answers as shown above | rather than being installed |

## Who can run it

Any account, for its own crontab only. `/var/spool/cron` is root's and mode 700; `crontab` is the one command that reaches into it, the same shape `at` reaches `/var/spool/at` with.

## See Also

- [[Commands Scheduling]]
- [[Command at]]
- [[Command mail]]
- [[Scheduling with cron and at]]

## Not verified yet

The exact wrapping of a long `crontab -e` refusal line against the screen's 60 columns, and whether an `@reboot` line's own one-time-only rule reads the same through `crontab -l` as a plain time field does; neither is shown on this page because replaying `crontab -e`'s save needs the harness to answer an `edit` control, which it does not yet do.

<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSCron.lua:456-517; 42/media/lua/shared/CeroSec/OS/CeroSecOSCron.lua:144-346 -->
