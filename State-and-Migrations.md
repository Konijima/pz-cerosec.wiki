# State and Migrations

One sentence: what a machine's saved state holds, the three numbers that version it, and how a change carries an old save forward instead of wiping it.

## What Is In The State

One plain table per machine, held as `self.os` on the server object and saved as the `os` key of the computer's modData. <!-- src: server/CeroSec/SCeroSecObject.lua:421-423; shared/CeroSec/CeroSecDefs.lua:224 -->

Its real keys, from `CeroSecOS.newState`: <!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSState.lua:15-67 -->

| Key | Holds |
|---|---|
| `v` | `STATE_VERSION` this table's shape is at |
| `sysv` | `SYSTEM_VERSION` this machine's `/bin`+`/etc` contents are at |
| `hostname` | the machine's name |
| `fs` | the whole filesystem tree, from `/` down: `/bin`, `/etc/passwd`, `/etc/group`, `/etc/sudoers`, `/home`, `/root`, `/dev`, `/var` |
| `sessions` | logged-in sessions |
| `floppy` | the disk in the drive, if any (absent on a fresh machine) |

## Three Numbers, Three Different Things

All three live only in `CeroSecOS.lua`, so nothing in the mod ever prints two different numbers for the same fact. <!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOS.lua:211-217 -->

| Constant | Current value | What it counts | What moving it triggers |
|---|---|---|---|
| `STATE_VERSION` | 2 | The **shape** of the saved table itself: a field renamed, dropped, or whose meaning changed | Runs the `MIGRATIONS` chain on load |
| `SYSTEM_VERSION` | 21 | The **contents** `/bin` and `/etc` are expected to have on a machine that keeps up to date | Tops the machine's `/bin`/`/etc` up (`CeroSecOS.upgradeSystem`), never migrates the shape |
| `VERSION` | "1.0" | The OS's own display version: boot banner, login greeting, manual cover | Nothing structural; it is a string other text is built from |

<!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOS.lua:28;123;217 -->

The comment above `STATE_VERSION` spells out the test for which one a change needs: "a file the machine ships in `/bin` or `/etc` is CONTENTS and moves sysv; a field of the state itself... is the SHAPE and moves STATE_VERSION with a migration beside it." <!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOS.lua:37-41 -->

`SYSTEM_VERSION`'s own comment block is a changelog of every bump from 2 to 21 (what files/directories were seeded or deleted at each number), and is worth reading directly for precedent. <!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOS.lua:43-123 -->

## The Migration Chain

`CeroSecOS.MIGRATIONS[n]` is a function that takes a state at shape `n - 1` and leaves it at shape `n`. `CeroSecOS.migrate(state, hostname)` walks every number from the state's own `v` up to the current `STATE_VERSION`, one step at a time, moving `state.v` as each step lands. <!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSState.lua:460-462;577-609 -->

Three rules: <!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSState.lua:464-481 -->

- **Older than this build**: migrated, never thrown away.
- **Newer than this build** (`state.v > STATE_VERSION`): refused outright, untouched. `migrate` returns `nil, "newer"`.
- **No version, or older than `OLDEST_STATE_VERSION`**: treated as a fresh machine (`CeroSecOS.newState`); this is what a pre-release save looks like.

Every step must be **idempotent** (running it twice leaves the table exactly as the first run did) and must never ask anything of the game world -- only the table it is handed. World-dependent top-ups (network identity, `/dev` nodes) happen separately, from the server object, not inside a migration step. <!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSState.lua:483-495 -->

### Writing a migration step

1. Bump `CeroSecOS.STATE_VERSION`.
2. Add `CeroSecOS.MIGRATIONS[newVersion] = function(state) ... end` in `CeroSecOSState.lua`, next to the existing ones (see `MIGRATIONS[2]`, which folds users into `/etc/passwd` and drops a retired quota flag off every filesystem node). <!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSState.lua:497;507-532 -->
3. Document the number's meaning in the comment block above `STATE_VERSION`, the same way steps 2-21 of `SYSTEM_VERSION` are documented.
4. Add a fixture: the mod's own `tests/migrate_test.lua` holds every step to being present (no gaps in the chain) and idempotent; a wiki page demonstrating a migration should stage an old-shaped `fresh` machine as a `file=` fixture under `tests/` in the mod repo, not invent one inline. <!-- src: CLAUDE.md (Prove it, by exit code); 42/media/lua/shared/CeroSec/OS/CeroSecOSState.lua:483-486 -->

A hole in the chain (a missing `MIGRATIONS[n]`) is not something a shipped build can have; if `migrate` ever reaches one, the honest answer it gives is a fresh machine rather than a half-migrated one. <!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSState.lua:598-603 -->

## A State Newer Than The Code Is Refused Intact

If `state.v` is greater than this build's `STATE_VERSION` (or the floppy in the drive is at a `FLOPPY_VERSION` this build cannot read), `migrate` returns `nil, "newer"` and **does not touch the bytes**. <!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSState.lua:581-590 -->

What the player sees: the server object remembers this as `self.osNewer = true` (sticky: it stays refused without re-walking the chain every read), and the screen shows `"System newer than firmware: update the mod."` instead of a login prompt. Nothing is written back; putting the newer version of the mod back is the entire repair. <!-- src: server/CeroSec/SCeroSecObject.lua:465-493; server/CeroSec/SCeroSecSystem.lua:675;689-697 -->

A state the chain *can* read, but that then fails `CeroSecOS.validate`, is a different case ("broken", not "newer") -- the BIOS' own repair path (`SCeroSecObject:restoreOS`) can still migrate it and put `/bin`/`/etc` back while keeping `/home` untouched. Only a state truly newer than this build, or one this build has no chain for at all, gets no repair. <!-- src: server/CeroSec/SCeroSecObject.lua:542-556;558-579 -->

## FLOPPY_VERSION

A floppy disk has its own, separate version and its own chain (`CeroSecOS.DISK_MIGRATIONS`, gated on `FLOPPY_VERSION`, currently 1, oldest readable also 1), because a floppy is carried between machines and outlives any single one of them -- its shape is its own fact, not the machine's. <!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSDisk.lua:149;153; 42/media/lua/shared/CeroSec/OS/CeroSecOSState.lua:534-563 -->

A disk riding inside a machine's saved state is walked by its own chain right after the machine's own migration finishes; a disk a later build wrote is refused at the drive slot the same way a too-new machine state is refused. <!-- src: 42/media/lua/shared/CeroSec/OS/CeroSecOSState.lua:611-616 -->

## Not Verified Yet

- The exact bytecode-level guarantee that `KahluaTableImpl.save` recurses into nested `os`/`console` tables was taken from the comment in `SCeroSecSystem.lua:81-83` and not independently re-derived with `javap` for this page.

## See Also

- [[Architecture]]
- [[Client Server Protocol]]
