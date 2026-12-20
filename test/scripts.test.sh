#!/usr/bin/env bash
# Unit tests of scripts/*.sh that call external CLIs: a stub on PATH records the calls and answers queries
set -euo pipefail

ROOT=$(cd "$(dirname "$0")/.." && pwd)
STUB_DIR=$(mktemp -d)
trap 'rm -rf "$STUB_DIR"' EXIT
export STUB_LOG="$STUB_DIR/calls"
failures=0

# gh stub: 'gh release view' prints $STUB_LATEST (fails if empty: no release yet), other calls are only logged
cat > "$STUB_DIR/gh" <<'STUB'
#!/usr/bin/env bash
echo "gh $*" >> "$STUB_LOG"
if [ "$1 $2" = "release view" ]; then
  [ -n "$STUB_LATEST" ] || { echo "release not found" >&2; exit 1; }
  echo "$STUB_LATEST"
fi
STUB
chmod +x "$STUB_DIR/gh"

expect() { # name, actual, expected
  if [ "$2" = "$3" ]; then echo "ok: $1"; else echo "FAIL: $1"$'\n'"  expected: $3"$'\n'"  actual:   $2"; failures=$((failures + 1)); fi
}

# gh_release <latest release> <git tag> <prerelease>: prints the 'gh release create' call
gh_release() {
  : > "$STUB_LOG"
  STUB_LATEST=$1 GIT_TAG=$2 PRERELEASE=$3 NOTES_FILE=notes.md PATH="$STUB_DIR:$PATH" \
    bash "$ROOT/scripts/gh-release.sh" > /dev/null
  grep "^gh release create" "$STUB_LOG"
}

expect "gh-release: higher version is latest" \
  "$(gh_release v2.1.0 v2.2.0 false)" "gh release create v2.2.0 --notes-file notes.md"
expect "gh-release: maintenance release (lower version) is not latest (release-test N03)" \
  "$(gh_release v2.1.0 v1.5.6 false)" "gh release create v1.5.6 --notes-file notes.md --latest=false"
expect "gh-release: versions compared as numbers, not text" \
  "$(gh_release v1.9.0 v1.10.0 false)" "gh release create v1.10.0 --notes-file notes.md"
expect "gh-release: first release" \
  "$(gh_release '' v1.0.0 false)" "gh release create v1.0.0 --notes-file notes.md"
expect "gh-release: prerelease" \
  "$(gh_release v2.1.0 v3.0.0-beta.1 true)" "gh release create v3.0.0-beta.1 --notes-file notes.md --prerelease"

# pyproject_version <file content>: prints the file after the version is set to 1.2.4
pyproject_version() {
  printf '%s\n' "$1" > "$STUB_DIR/pyproject.toml"
  VERSION=1.2.4 bash "$ROOT/scripts/pyproject-version.sh" "$STUB_DIR/pyproject.toml"
  cat "$STUB_DIR/pyproject.toml"
}

expect "pyproject-version: [project] version, other tables' version stays (release-test L07)" \
  "$(pyproject_version $'[project]\nname = "app"\nversion = "1.2.3"\n\n[tool.x]\nversion = "0.1"')" \
  $'[project]\nname = "app"\nversion = "1.2.4"\n\n[tool.x]\nversion = "0.1"'
expect "pyproject-version: Poetry 1.x [tool.poetry], spaces and comment in the table header" \
  "$(pyproject_version $'[ tool.poetry ] # app\nversion=\'1.2.3\'\n[tool.poetry.dependencies]\nversion = "1"')" \
  $'[ tool.poetry ] # app\nversion = "1.2.4"\n[tool.poetry.dependencies]\nversion = "1"'

[ "$failures" -eq 0 ] || { echo "$failures test(s) failed"; exit 1; }
