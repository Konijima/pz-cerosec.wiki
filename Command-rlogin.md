# Command rlogin

`rlogin` logs in on another machine, over the coax.

## Usage

```text
rlogin <host|address> [-l user]
```

## Example

<!-- verify: fresh user=root -->
```console
$ rlogin gate
rlogin: gate: unknown host
```

<!-- verify: skip reason="rlogin opens a session on a second machine; vmrun has no net link and no second machine to log into" -->
```console
$ rlogin gate -l bob
Password:
```

With no `-l`, the account trying to log in is the one already logged in here. Every hop out is one shell held open on another machine's budget, and a chain may only go so many machines deep before it is refused exactly as a real one out of listen queue would be.

## Errors

| Message | When |
| --- | --- |
| `rlogin: usage: rlogin <host\|address> [-l user]` | a wrong shape of arguments |
| `rlogin: <host>: unknown host` | the name is not in `/etc/hosts` and is not an address |
| `rlogin: connect: Connection refused` | the chain is already at its ceiling, or the far machine has no pty free |
| `rlogin: <host>: Host is down` | the far machine is not reachable |
| `rlogin: <host>: No route to host` | there is no path to the far machine |

## Who can run it

Any account; the far machine's `/etc/hosts.equiv` and the account's own `~/.rhosts` decide whether it is let in without a password.

## See Also

- [[Commands Devices and Network]]
- [[Command rsh]]
- [[Command rcp]]
- [[Remote Sessions]]

<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSNet.lua:1902-2098 -->
