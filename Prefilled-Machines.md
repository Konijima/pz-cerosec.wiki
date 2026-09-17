# Prefilled Machines

**Spoiler warning:** this page describes what specific kinds of computer look like before you have ever touched them. If you would rather find that out by switching one on, stop reading here.

One sentence: what the `PrefilledMachines` sandbox option does, when it fires, and where the eleven kinds of prefilled machine come from.

## The option

`CeroSec.PrefilledMachines` is a boolean sandbox option, default **on**. Turned on, a computer switched on for the first time comes up as somebody's: accounts, files, a login banner, a week of history, and (depending on the place) a password worth hunting for. Turned off, every machine boots bare: only `root` and `admin`, both with an empty password, an empty disk, and blank floppies.

The code that reads the option treats anything other than the literal value `false` as "on", so an old save from before the option existed, or a sandbox group that failed to load, still gets prefilled machines rather than silently going bare.

<!-- src: 42/media/sandbox-options.txt:48-54; 42/media/lua/shared/CeroSec/CeroSecContent.lua:79-85 -->

## When a machine actually gets filled in

Only once: **the first time that specific computer is ever switched on.** The server checks whether the machine already has a filesystem before it manufactures one; if it does, prefilling is skipped entirely, forever, for that machine. A machine somebody has already logged into and made his own is never touched again.

Picking a computer up and placing it back down undoes this: the pickup path counts as "no state yet" the next time it is switched on, so it prefills again as though it were new. There is no action reachable by an ordinary player that resets a machine in place; the only reset exists behind the mod's developer debug window, gated the same way every other debug action is.

<!-- src: 42/media/lua/server/CeroSec/SCeroSecObject.lua:788-797; 42/media/lua/server/CeroSec/SCeroSecObject.lua:924-967; 42/media/lua/server/CeroSec/SCeroSecObject.lua:1045-1117; 42/media/lua/shared/CeroSec/CeroSecDefs.lua:141 -->

## Picking a profile for a place

A machine's profile is decided from the building it stands in, never rolled at random. The game lowercases the building's zone name and the names of its rooms, then walks an ordered list of keywords looking for the first one that matches anything in that list. `office` is the fallback if nothing matches, and word order in that list matters: a computer store's room names win over a plain `office` match, for instance, because "showroom" words are checked first.

A computer with no building around it at all, such as one in a player-built base, never gets a profile and stays bare no matter what the option says.

<!-- src: 42/media/lua/shared/CeroSec/CeroSecContent.lua:403-499; 42/media/lua/server/CeroSec/SCeroSecObject.lua:818-831 -->

## The eleven profiles

| Profile | Setting | Root locked? | What's on it |
| --- | --- | --- | --- |
| `residential` | An ordinary house | No (open accounts only) | Household notes, a porch-light script, a teenager's homework, and a mail thread that turns into a quiet evacuation story. |
| `office` | Generic office, warehouse, or factory (the fallback default) | Yes | A ledger, a nightly mail cron job, and a second account left open on purpose. |
| `police` | Sheriff's dispatch desk | Yes | The one profile with a named shared account (`dispatch`); a script for locking and unlocking the cell doors. |
| `bank` | Vault or teller back room | Yes | A formal login warning and an audited accounts table. |
| `store` | Retail stockroom | Yes | A terse inventory list. |
| `showroom` | A shop that sells CeroSec computers themselves | Yes | A stock list and prices for the mod's own in-fiction machines; a separate demo account for the floor units. |
| `school` | School office | Yes | A student grade list. |
| `clinic` | Nurses' station or small clinic | Yes | A patient list and a script that sorts patients by room. |
| `radio` | Radio station studio | Yes | A broadcast schedule and a script that mails the current hour's item. |
| `military` | Military post | Yes | The one profile with no ordinary account at all; a hostile login banner and an hourly door-check script. |
| `cerosec` | CeroSec Systems' own service bench (reachable mainly on custom maps) | Yes | Step-by-step repair notes, written as if by the company that made the machine. |

<!-- src: 42/media/lua/shared/CeroSec/CeroSecContent.lua:5938-8977 -->

## Why two saves never hand you the same password

Every generated fact on a prefilled machine (an account's password, which files exist, which text variant is used) comes from hashing two things together: a secret drawn once for that save, and a key describing exactly what is being asked for. The per-save secret itself is drawn the first time anything needs it, from the game's own random number generator mixed with the real-time clock at that moment, then kept for the rest of that save.

Because the secret is different for (almost) every save, the same profile in two different saves produces different logins and passwords. Within one save, nothing about this is stored beyond the secret itself: the same two inputs recompute the same answer every time, which is how a note and the machine it describes always agree without ever talking to each other. This is a consistency trick, not a security measure: the secret sits in the save file like everything else in it.

<!-- src: 42/media/lua/server/CeroSec/SCeroSecSystem.lua:69-185; 42/media/lua/shared/CeroSec/CeroSecContent.lua:30-128 -->

## See Also

- [[Sandbox Options]]
- [[Notes and Passwords]]
- [[The Floppy Disks of the World]]
- [[Accounts and Login]]
