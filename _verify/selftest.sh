#!/bin/sh
# _verify/selftest.sh: the harness tests itself. Each of the three known
# holes closed in checkrunner.lua (bare fence, stacked directives, a
# malformed console block) gets one deliberately broken .md and one
# deliberately correct .md; this script replays both through check.sh and
# fails loudly if the harness does not react the way it should -- a
# hardening that nobody re-checks by mutation is a hardening nobody trusts.
#
# Usage: _verify/selftest.sh
# Exit 0: every fixture behaved as expected. Exit 1: the harness let at
# least one mutation through (or wrongly rejected a good page).

set -eu

DIR=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
FIXTURES="$DIR/selftest-fixtures"

fail=0

# expect_fail FIXTURE PATTERN -- check.sh must exit non-zero AND print PATTERN
expect_fail() {
	name=$1; pattern=$2
	out=$("$DIR/check.sh" "$FIXTURES/$name.fixture" 2>&1) && rc=0 || rc=$?
	if [ "$rc" -eq 0 ]; then
		echo "SELFTEST FAIL: $name.md was supposed to fail check.sh, but it passed"
		fail=1
	elif ! printf '%s\n' "$out" | grep -qF "$pattern"; then
		echo "SELFTEST FAIL: $name.md failed, but not with the expected message"
		echo "  expected to contain: $pattern"
		echo "  got:"
		printf '%s\n' "$out" | sed 's/^/    /'
		fail=1
	else
		echo "SELFTEST ok: $name.md correctly rejected"
	fi
}

# expect_pass FIXTURE -- check.sh must exit zero
expect_pass() {
	name=$1
	out=$("$DIR/check.sh" "$FIXTURES/$name.fixture" 2>&1) && rc=0 || rc=$?
	if [ "$rc" -ne 0 ]; then
		echo "SELFTEST FAIL: $name.md was supposed to pass check.sh, but it failed"
		printf '%s\n' "$out" | sed 's/^/    /'
		fail=1
	else
		echo "SELFTEST ok: $name.md correctly accepted"
	fi
}

expect_fail bare-fence-bad "opening \`\`\` fence has no language label"
expect_pass bare-fence-good
expect_fail stacked-bad "stacked verify directives"
expect_pass stacked-good
expect_fail malformed-console-bad "output line before any '\$ ' or '# ' prompt"
expect_fail comment-glue-bad "comment glued to the previous line"
expect_pass comment-glue-good
expect_pass run-good
expect_fail run-bare-bad "sh block with no <!-- verify: ... --> directive on a page that uses 'run'"
expect_fail run-noisy-bad "expected |(missing)|  got |not-silent|"
expect_fail run-wrong-expect-bad "expected |bye|  got |hi|"
expect_pass run-skip-good
expect_fail indent-bad "indented code block (4 spaces after a blank line, outside a list)"
expect_pass indent-good
expect_pass trailing-blank-good

if [ "$fail" -ne 0 ]; then
	echo "selftest.sh: the harness let a known hole back open" >&2
	exit 1
fi
echo "selftest.sh: all fixtures behaved as expected"
