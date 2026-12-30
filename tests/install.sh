#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT
export HOME="$TMP/home with spaces"
DEST="$HOME/.agents/skills"

install() { bash "$ROOT/scripts/install.sh" --target codex "$@"; }
fail() { printf 'FAIL: %s\n' "$*" >&2; exit 1; }

install --dry-run >/dev/null
[[ ! -e "$HOME" ]] || fail 'dry-run created files'

mkdir -p "$DEST/hookup" "$TMP/another-install"
touch "$DEST/hookup/unrelated-file"
ln -s "$TMP/another-install" "$DEST/hookup-chat"
ln -s "$TMP/missing-target" "$DEST/hookup-goal"
install >/dev/null
install >/dev/null
[[ -f "$DEST/hookup/unrelated-file" ]] || fail 'install overwrote an existing directory'
[[ "$(readlink "$DEST/hookup-chat")" == "$TMP/another-install" ]] || fail 'install replaced an unrelated link'
[[ "$(readlink "$DEST/hookup-goal")" == "$TMP/missing-target" ]] || fail 'install replaced a dangling link'
[[ "$(readlink "$DEST/hookup-keep")" == "$ROOT/skills/hookup-keep" ]] || fail 'expected a managed link'

mkdir -p "$HOME/.codex/skills"
ln -s "$ROOT/skills/hookup-keep" "$HOME/.codex/skills/hookup-keep"
install --uninstall --dry-run >/dev/null
[[ -L "$DEST/hookup-keep" ]] || fail 'uninstall dry-run removed a link'
install --uninstall >/dev/null
[[ ! -L "$DEST/hookup-keep" && ! -L "$HOME/.codex/skills/hookup-keep" ]] || fail 'uninstall left managed links'
[[ -f "$DEST/hookup/unrelated-file" && -L "$DEST/hookup-chat" && -L "$DEST/hookup-goal" ]] || fail 'uninstall removed an unmanaged path'

install --copy >/dev/null
[[ -f "$DEST/hookup-keep/SKILL.md" && ! -L "$DEST/hookup-keep" ]] || fail 'expected a managed copy'
touch "$DEST/hookup-keep/local-edit"
install --copy >/dev/null
[[ -f "$DEST/hookup-keep/local-edit" && -f "$DEST/hookup/unrelated-file" ]] || fail 'copy install overwrote local data'
install --uninstall >/dev/null
[[ ! -e "$DEST/hookup-keep" && -f "$DEST/hookup/unrelated-file" ]] || fail 'copy uninstall did not respect ownership'

printf 'Installer tests passed.\n'
