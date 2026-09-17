#!/bin/sh
# _verify/check.sh: replay every example on this wiki against the real
# CeroSec engine and fail if any of them lies. See _verify/README.txt for the
# block convention and _verify/STYLE.txt for how to write a page that passes
# this on the first try.
#
# Usage:
#   _verify/check.sh              # every *.md at the wiki root
#   _verify/check.sh Foo.md Bar.md
#
# Needs lua5.1 and CEROSEC_MOD pointing at the mod's repo root (defaults to
# the live mod folder the game itself loads, /home/mathieu/Zomboid/mods/CeroSec).

set -eu

DIR=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)

if ! command -v lua5.1 >/dev/null 2>&1; then
	echo "check.sh: lua5.1 is required and was not found on PATH" >&2
	exit 2
fi

MOD="${CEROSEC_MOD:-/home/mathieu/Zomboid/mods/CeroSec}"
if [ ! -d "$MOD/42/media/lua/shared/CeroSec/OS" ]; then
	echo "check.sh: CEROSEC_MOD ($MOD) does not look like the CeroSec mod repo" >&2
	echo "          (expected 42/media/lua/shared/CeroSec/OS under it)" >&2
	exit 2
fi

exec lua5.1 "$DIR/checkrunner.lua" "$@"
