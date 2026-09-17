# Accounts and Login

Who can use a machine, how to log in, and how to manage accounts once you are on it.

## Logging in

A machine that has been powered on ships with two accounts: `root`, and one ordinary account named `admin` (home `/home/admin`). Both start with an empty password; press Enter at the password prompt.

<!-- verify: fresh user=root -->
```console
$ whoami
root
```

`admin` is not an administrator by the account table's own flag (it is a plain "user" line), but `/etc/sudoers` names it directly, so it may still `sudo`. See below.

<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSUsers.lua:488-497 -->

**Not verified yet:** the exact screen a player sees before logging in (the `login:`/`Password:` prompts themselves are typed interactively and are not replayable by this harness; only what the account table says about them is shown above).

Some machines in the world are already set up with accounts and passwords by whoever owned them. That is spoiler content: see [[Prefilled Machines]].

## Creating an account: useradd

Only `root` can create accounts. There is no `-m` flag the way a modern Linux `useradd` has one: this machine's `useradd` always makes the home directory itself, the way BSD's did.

```text
useradd [-G group] login
```

<!-- verify: fresh user=root -->
```console
$ useradd bob
useradd: bob: created
useradd: set a password with passwd bob
$ ls /home
admin  bob
```

`-G` puts the new account in one or more existing groups right away; naming the `wheel` group here is what makes the new account an administrator (see below). `/etc/passwd` stores one line per account as `name:$cs1$<salt>$<hash>:home:admin|user` (the last field spells out "admin" or "user", it is not a 1/0 flag):

<!-- verify: continue -->
```console
$ useradd -G wheel kate
useradd: kate: created
useradd: set a password with passwd kate
$ cut -d: -f1,3,4 /etc/passwd
root:/root:admin
admin:/home/admin:user
bob:/home/bob:user
kate:/home/kate:admin
```

A brand new account's password is empty, the same as `root`'s and `admin`'s, until someone runs `passwd` on it.

<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSUsers.lua:228-273 -->

<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSShell.lua:5347-5426 -->

## passwd

`passwd` changes a password. Run with no argument it changes your own; `root` can also give a name to change anyone's. It is interactive (it asks for the old password, then the new one twice) so it cannot be replayed in a scripted example here:

<!-- verify: skip reason="passwd asks three interactive questions (old password, new password, retype); vmrun surfaces an unhandled ask/control and cannot answer a prompt" -->
```console
$ passwd
Old password: 
New password: 
Retype new password: 
passwd: password updated
```

Nothing but the final hash of the new password is ever kept, even in the exchange between the two questions: what is held between "New password" and "Retype" is the HASH of what you typed, not the password itself.

<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSShell.lua:4773-4830 -->

## su

`su [name]` switches the account at the keyboard; with no name, it targets `root`. Already being `root` needs no password. Anyone else is asked for one, and gets exactly one try:

<!-- verify: skip reason="su asks an interactive password question when not already root; vmrun cannot answer a prompt" -->
```console
$ su bob
Password: 
```

There is a ceiling of 4 nested `su`s at once (`exit` pops back out one at a time). Unlike some real Unixes, there is no group requirement to `su` to root, only the password.

<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSShell.lua:5643-5669;42/media/lua/shared/CeroSec/OS/CeroSecOSUsers.lua:585-588 -->

## sudo and the wheel group

`sudo command` runs one command as `root`, without switching accounts. Whether you may do that at all is decided by `/etc/sudoers`, not by being in a particular group by default. A bare name is one account; a `%name` is a group; a name followed by `NOPASSWD` means that account is never asked for a password. The file a machine ships with:

<!-- verify: continue -->
```console
$ grep -v ^# /etc/sudoers
%wheel
admin
```

`wheel` ships empty on purpose: the shipped `admin` account may already `sudo` because `/etc/sudoers` names it directly, and putting a different account in the (empty) `wheel` group afterward, the same as `useradd -G wheel` does, is how an administrator hands root to somebody else without touching this file at all.

`root` itself needs no entry here at all and no password for `sudo`; anyone else /etc/sudoers names gets exactly one attempt at their OWN password (real `sudo` gives three; this machine reasons that you are standing at a physical keyboard, so a second attempt is a second person at the glass):

<!-- verify: skip reason="sudo asks an interactive password question for a non-root sudoer with no NOPASSWD; vmrun cannot answer a prompt" -->
```console
$ sudo useradd carl
[sudo] password for admin: 
```

<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSShell.lua:5183-5240;42/media/lua/shared/CeroSec/OS/CeroSecOSUsers.lua:622-798 -->

## No lockouts, no delays

Nothing in this machine's login, `su`, or `sudo` code tracks failed attempts, locks an account out, or adds a delay after a wrong password. Every wrong answer just fails outright and can be tried again immediately. The one-attempt-per-call rule above is not a lockout, it is one password prompt per invocation of the command; typing the command again asks again.

<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSUsers.lua:560-565 -->

## /etc/passwd and /etc/group, as they really are

`/etc/passwd` is a real file on the machine, one account per line, four colon-separated fields: `name:$cs1$<salt>$<hash>:home:admin|user`. The last field spells out "admin" or "user" in full; it is not a numeric flag. It is rewritten every time an account is added, removed, promoted, or given a new password, and nothing else on the machine is a second copy of this information. (See the `useradd` example above for what a line looks like with the hash cut out.)

`/etc/group` names groups the same honest way, `name:member,member,...`, and a group needs no line there at all to exist as a primary group, only to add members beyond that. A machine ships with `root`, `sudo`, `users`, and `wheel`; `admin` starts in `sudo` and `users`, and `wheel` starts empty (kate, above, just joined it):

<!-- verify: continue -->
```console
$ grep -v ^# /etc/group
root:
sudo:admin
users:admin
wheel:kate
```

<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSUsers.lua:228-277;42/media/lua/shared/CeroSec/OS/CeroSecOSUsers.lua:802-929;42/media/lua/shared/CeroSec/OS/CeroSecOSUsers.lua:1081-1098 -->

## See Also
- [[The Terminal]]
- [[Files and Permissions]]
- [[Commands Users and Groups]]
- [[Prefilled Machines]]
