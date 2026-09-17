# Troubleshooting: Power and Login

Symptom, cause, what to do, for getting a computer switched on and logged into. See [[Troubleshooting]] for the full symptom index.

## The computer will not turn on

**Cause:** the square it stands on has no power, either the grid does not
reach a proper room there, or nothing is generating power to that room at
all: the same test the game uses for a car battery charger
<!-- src: 42/media/lua/server/CeroSec/SCeroSecObject.lua:361-365 -->.
A computer that loses power while nobody is nearby is switched off the next
time it is checked, once a minute, or when its chunk comes back
<!-- src: 42/media/lua/server/CeroSec/SCeroSecObject.lua:386-389 -->.

**What to do:** get power to the room (grid, or a generator wired to it) and
try again.

## Right-clicking gives no "Use computer" option

**Cause:** the menu is built by three cheap checks, in order, and stops at
the first one that fails: too high to reach, no square to stand at while
using it, or no power. Only a powered-on machine offers "Use computer" at
all; a powered-off one offers only "Turn on computer" instead
<!-- src: 42/media/lua/client/CeroSec/CeroSecContextMenu.lua:309-367 -->.
If there is no CeroSec entry at all, not even "Turn on computer," the object
under the cursor is not registered as a CeroSec computer in the first place.

**What to do:** stand directly in front of it at normal height, and check
[[Machines and Power]] if it is switched off.

## The password is refused

**Cause:** a bad account name and a bad password get the exact same answer,
on purpose, so a guess cannot tell which half was wrong:

```text
login incorrect
```

<!-- src: 42/media/lua/server/CeroSec/SCeroSecSystem.lua:2042-2057; 42/media/lua/shared/CeroSec/OS/CeroSecOSUsers.lua:344-349 -->

This message comes from the server side of the login screen, not from the
shell, so it cannot be replayed by this wiki's own bench; the citation above
is the proof instead.

**What to do:** double check both the account name and the password. If you
never set one, try a blank password, since a freshly made account can have
one; see [[Accounts and Login]].

## The terminal window stays blank

**Cause:** the window shows nothing until the server answers its own "open"
request, on purpose, rather than inventing a screen ahead of the real state
<!-- src: 42/media/lua/client/CeroSec/CeroSecTerminal.lua:305-308 -->.
If ten seconds pass with no answer, the window prints its own explanation
instead of staying silent:

```text
cerosec: no answer from the machine
```

<!-- src: 42/media/lua/client/CeroSec/CeroSecTerminal.lua:104;1128-1133 -->

If the machine is off, broken, or newer than the mod understands, the server
tells the window to close instead of leaving it blank
<!-- src: 42/media/lua/server/CeroSec/SCeroSecSystem.lua:298-300; 42/media/lua/client/CeroSec/CeroSecTerminal.lua:509-512 -->.

**What to do:** wait the ten seconds for the timeout message, then try again;
a machine that keeps failing to answer is worth checking for the causes
above (power, a newer save, or damage).

## Not verified yet

- Whether a literal black, rendered-but-empty window (as opposed to the
  "waiting for an answer" state above) can happen through any code path;
  only the no-answer timeout and the server-closes-the-window cases were
  found.

## See Also
- [[Troubleshooting]]
- [[Accounts and Login]]
- [[Machines and Power]]
