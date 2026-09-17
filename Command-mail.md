# Command mail

`mail` reads your own mail, or sends a message to another account on this machine.

## Usage

```text
mail [-f] [-s subject] [user...]
```

## Options

| Option | Meaning |
| --- | --- |
| `-s subject` | give the message a subject line |
| `-f` | read `~/mbox` (already-read mail) instead of the spool |

## Example

<!-- verify: fresh user=root -->
```console
$ useradd bob
useradd: bob: created
useradd: set a password with passwd bob
$ echo the pantry is locked | mail -s pantry bob
$ su bob
$ mail
From root  Tue Jun 15 12:00:00 1993
From: root@ksp-wiki-01
To: bob
Date: Tue Jun 15 12:00:00 1993
Subject: pantry

the pantry is locked
$ mail
No mail for bob
```

Reading is the whole of quitting a real Mail session: the spool is shown and moved to `~/mbox` in the same act, so a message read once is gone from the spool the next time you look (`mail -f` shows `~/mbox` instead, and does not move anything). Sending reads its body from a pipe, or, at a real keyboard, a line at a time until a line holding a single `.`; a cron line or a `&` job has no keyboard behind it and posts an empty body instead of waiting for one, which is why a report job that printed nothing still mails something ("Null message body; hope that's ok").

A crontab or an `at` job's own output never reaches the screen: it goes into the account's mailbox exactly as if it had been piped to `mail`, because nobody is standing at the glass at four in the morning to read it.

## Errors

| Message | When |
| --- | --- |
| `mail: usage: mail [-f] [-s subject] [user...]` | a wrong shape of arguments |
| `<user>... User unknown` | no such account here |
| `<user>... Cannot send mail: no mailer` | an `@host` or `!host` address: this machine has no uucp and no mailer on the wire, a declared deviation, see [[What Is Not Unix Here]] |
| `No mail for <user>` | the spool is empty |

## Who can run it

Any account may read its own mailbox (mode 600) and send to any account that exists here.

## See Also

- [[Commands Scheduling]]
- [[Command crontab]]
- [[Command at]]
- [[Scheduling with cron and at]]

<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSCron.lua:662-1041 -->
