# Installing

How to get CeroSec running: subscribe on the Steam Workshop, or build it
from source if you are modding.

## Installing from the Steam Workshop

CeroSec is published on the Steam Workshop as item `3801094056`.
This wiki documents the mod's 0.6.0 release; it does not track Workshop version numbers.

<!-- src: workshop/workshop.txt:73,166,170 -->

1. Subscribe: <https://steamcommunity.com/sharedfiles/filedetails/?id=3801094056>.
2. Start Project Zomboid, and either open a save (new or existing) or go to
   the mods screen from the main menu.
3. Find **CeroSec** in the mod list and enable it.
4. Load into the game.

There is nothing else to configure to get a computer on the screen; what the
four sandbox options change is covered in [[Sandbox Options]].

## What the game reads to identify it

Build 42 finds the mod by its `mod.info`, one folder above the `42`
directory:

| Field | Value |
| --- | --- |
| `id` | `CeroSec` |
| `name` | `CeroSec` |
| `modversion` | `0.6.0` |
| `versionMin` | `42.20.0` |
| dependencies | none |

<!-- src: 42/mod.info:1-14 -->

`versionMin` means the game refuses to run it under an older Build 42
release; there is no other mod it needs installed alongside it.

## Installing from source (modders)

Build 42 loads a mod from a folder under your Zomboid data folder's `mods`
directory, and for a mod distributed as a git repository, the repository
root has to *be* that mod folder:

```text
git clone <repository address> ~/Zomboid/mods/CeroSec
```

On Linux this is `~/Zomboid/mods/CeroSec`; on Windows it is normally
`%USERPROFILE%\Zomboid\mods\CeroSec`. Either way, the folder that ends up
holding `mod.info` and the `42` folder is the one the game has to find under
`mods`.

**It must land as a real directory, never a symlink.** Build 42's script
loader resolves the mod's `media/scripts` files against the folder's real,
symlink-resolved location while it is still being *found* through the link,
so every script fails to load with a file-not-found error even though the
Lua and the translations load fine.
Clone (or copy) the repository itself into place; do not link to a checkout that lives somewhere else.

<!-- src: README.md:37-41 -->

Enabling a source checkout uses the same three steps as the Workshop copy,
above.

## See Also
- [[Your First Computer]]
- [[Sandbox Options]]
- [[Troubleshooting]]
