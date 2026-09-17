# Command mkpasswd

`mkpasswd` hashes a piece of text the way a password is hashed. No 1993 Unix had a command like this: `crypt(3)` was a library call and nothing in `/bin` wrapped it. CeroSec Systems added it as its own tool, so a survivor can see what a stored password looks like. Without a salt of your own, a fresh one is generated and the hash comes out different every time; give the same salt twice and you get the same hash back.

## Usage

```text
mkpasswd <text> [salt]
```

## Options

None.

## Example

<!-- verify: fresh user=root -->
```console
$ mkpasswd hunter2 abc
$cs1$abc$ad84272fcba1f9bb3e09f08adadc63e6
```

## Errors

| Message | When |
|---|---|
| `mkpasswd: usage: mkpasswd <text> [salt]` | no text given, or more than two words |
| `mkpasswd: SALT: invalid salt` | the salt given is not made of valid characters |
| `mkpasswd: TEXT: invalid characters` | the text contains a control byte |

## Who can run it

Anybody.

This command is a declared deviation from real Unix history; see [[What Is Not Unix Here]].

## See Also

- [[Commands Users and Groups]]
- [[Command passwd]]
- [[Command useradd]]
- [[Accounts and Login]]

<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSShell.lua:4832-4855 -->
