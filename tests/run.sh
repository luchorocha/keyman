#!/bin/sh

set -eu

ROOT=$(CDPATH= cd "$(dirname "$0")/.." && pwd)
TMPDIR_TEST=$(mktemp -d "${TMPDIR:-/tmp}/keyman-test.XXXXXX")
trap 'rm -rf "$TMPDIR_TEST"' EXIT HUP INT TERM

fail() {
  printf 'FAIL: %s\n' "$1" >&2
  exit 1
}

assert_eq() {
  [ "$1" = "$2" ] || fail "expected '$2', got '$1'"
}

cd "$ROOT"

assert_eq "$("$ROOT/keyman" --version)" "keyman 1.6.0"

if "$ROOT/keyman" --unknown >/dev/null 2>"$TMPDIR_TEST/error"; then
  fail "unknown option unexpectedly succeeded"
fi
grep -F -- "--unknown" "$TMPDIR_TEST/error" >/dev/null ||
  fail "unknown option was not reported"

PREFIX="$TMPDIR_TEST/prefix" DESTDIR="$TMPDIR_TEST/stage" "$ROOT/install.sh" >/dev/null
[ -x "$TMPDIR_TEST/stage$TMPDIR_TEST/prefix/bin/keyman" ] ||
  fail "staged launcher was not installed"
[ -f "$TMPDIR_TEST/stage$TMPDIR_TEST/prefix/lib/keyman/keyman.d/VERSION" ] ||
  fail "staged runtime was not installed"

PREFIX="$TMPDIR_TEST/prefix" DESTDIR="$TMPDIR_TEST/stage" "$ROOT/uninstall.sh" >/dev/null
[ ! -e "$TMPDIR_TEST/stage$TMPDIR_TEST/prefix/lib/keyman" ] ||
  fail "staged runtime was not removed"

printf 'All tests passed.\n'
