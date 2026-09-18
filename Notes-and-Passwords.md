# Notes and Passwords

**Spoiler warning:** this page describes how the game actually hides a machine's password in the world. If you want to find one yourself first, stop reading here.

One sentence: where a machine's password can turn up on paper, and what your real options are if it never does.

## Two kinds of note, and only two

The game writes exactly two kinds of password note into the world, both ordinary sheets of ownable, readable, burnable paper, no special item behind them:

- **Root's password, on a desk note.** At most one exists per building. The page reads `Sticky note: root / <password>`.
- **A dead person's own login, in a pocket.** Never root's. The page reads `Note: <login> / <password>`.

The item's name in your inventory only says whose note it is (`Sticky note (root)` or `Sticky note (<login>)`); you have to actually read it to learn the password.

<!-- src: 42/media/lua/server/CeroSec/CeroSecNotes.lua:7-29,148-162 -->

## Where the root note appears

The root note is placed the same way vanilla loot fills a container, in one of: a desk, a school desk, a counter, a filing cabinet, a side table, a locker, or a dresser. Two things have to be true first: the building's profile has to have a locked root account at all (a plain house never does, since its accounts are open already, see [[Prefilled Machines]]), and a real CeroSec computer has to actually stand somewhere in that building. If the game can't yet tell whether a computer is there (the area isn't loaded), it leaves the building unmarked and tries again later rather than guessing wrong.

<!-- src: 42/media/lua/server/CeroSec/CeroSecNotes.lua:184-192,231-365,433-453 -->

## The note in a zombie's pocket

Rolled independently for every zombie standing in a building that has at least one ordinary, password-locked account: **1 in 20** odds per zombie. It only fires if the building actually has such an account to reveal, and the same "there has to be a computer here" check applies. The game explicitly refuses to ever write root's login this way, even as a safety check independent of the data it's reading.

<!-- src: 42/media/lua/server/CeroSec/CeroSecNotes.lua:176-197,468-490 -->

## How a note matches its machine

Nothing on the note itself points at a machine. Instead, the note's text and the machine's actual password are computed the same way, from the same two ingredients: the save's own secret (see [[Prefilled Machines]]) and a key tied to that specific building. Whichever one you find first, root's password written on a scrap of paper or the login prompt on the machine, the other will always agree once it's worked out, without either one ever being told about the other.

<!-- src: 42/media/lua/server/CeroSec/CeroSecNotes.lua:31-37,442-443,480-481 -->

## If you never find one

Nothing in the code gives a locked-out player another way in. There is no in-game reset, no "forgot password" flow, and no action available to an ordinary account that changes another account's password on a machine you can't already log into. The only tools the game actually gives you are the ones any Unix admin would reach for: an open account if the building has one, `last` to see who has logged in before, and whatever gets left lying around in log files. See [[Accounts and Login]].

## The password on the note does not work

Fixed in 0.5.0. Before it, two accounts a profile generated could come out
with the same login, and the second one to be made overwrote the first
one's password without anybody asking for that -- the note in your hand
could be quoting a password the account no longer has. Account names are
now checked against every earlier slot on the same profile before one is
handed out, retried under a different key until it is unique, so this can
no longer happen going forward.

<!-- src: 42/media/lua/shared/CeroSec/CeroSecContent.lua:4231-4249 -->

**On a save already carrying the old collision:** the account that lost the
race keeps its current password as it is, untouched; the colliding slot is
simply given a new, non-colliding name the next time that machine's accounts
are built, rather than a second attempt at the name (and the password) the
first slot already has.

<!-- src: 42/media/lua/shared/CeroSec/CeroSecContent.lua:4657-4712 -->

## Not verified yet

The mod's own player-facing notes describe holding a machine's power switch to force a BIOS repair as a fallback when no password can be found. Nothing found in the actual engine code lets that firmware state trigger on a machine that is otherwise intact and merely password-locked: the repair path only exists for a genuinely broken filesystem (real save corruption, or a missing command set), and reaching either of those from an ordinary, working, locked machine has no code path behind it. Treat the "hold the switch" advice as unconfirmed until someone finds the mechanism that would actually let it happen.

## See Also

- [[Prefilled Machines]]
- [[Accounts and Login]]
- [[The Floppy Disks of the World]]
