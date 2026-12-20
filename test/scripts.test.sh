#!/usr/bin/env bash
# Unit tests of scripts/*.sh that call external CLIs: a stub on PATH records the calls and answers queries
set -euo pipefail

ROOT=$(cd "$(dirname "$0")/.." && pwd)
STUB_DIR=$(mktemp -d)
trap 'rm -rf "$STUB_DIR"' EXIT
export STUB_LOG="$STUB_DIR/calls"
export STUB_NOTES="$STUB_DIR/notes-sent"
failures=0

# gh stub: 'gh release view' prints $STUB_LATEST (fails if empty: no release yet), other calls are only logged,
# the notes file of 'gh release create' is copied to $STUB_NOTES
cat > "$STUB_DIR/gh" <<'STUB'
#!/usr/bin/env bash
echo "gh $*" >> "$STUB_LOG"
for ((i = 1; i < $#; i++)); do
  [ "${!i}" = "--notes-file" ] && { j=$((i + 1)); cp "${!j}" "$STUB_NOTES"; }
done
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
# of notes.md in $STUB_DIR (one line, or a copy of the file $NOTES: Linux limits one env variable to 128 KB)
gh_release() {
  : > "$STUB_LOG"
  if [ -n "${NOTES:-}" ]; then cp "$NOTES" "$STUB_DIR/notes.md"; else echo "* fix: a" > "$STUB_DIR/notes.md"; fi
  (cd "$STUB_DIR" && STUB_LATEST=$1 GIT_TAG=$2 PRERELEASE=$3 NOTES_FILE=notes.md PATH="$STUB_DIR:$PATH" \
    GITHUB_SERVER_URL=https://github.com GITHUB_REPOSITORY=org/app bash "$ROOT/scripts/gh-release.sh" > /dev/null)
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
gh_release '' v1.0.0 false > /dev/null
expect "gh-release: short notes are sent as is" "$(cat "$STUB_NOTES")" "* fix: a"

# 5000 commits since the last release: ~175 KB of notes (release-test X84), multibyte characters
for i in $(seq 1 5000); do
  echo "* chore: commit $i — ünïcödé ([abc1234](https://github.com/org/app/commit/abc1234))"
done > "$STUB_DIR/long.md"
NOTES="$STUB_DIR/long.md" gh_release v1.2.3 v1.2.4 false > /dev/null
sent_bytes=$(wc -c < "$STUB_NOTES")
expect "gh-release: long notes are cut under the GitHub limit (release-test X84)" \
  "$([ "$sent_bytes" -le 125000 ] && [ "$sent_bytes" -gt 110000 ] && echo yes)" "yes"
expect "gh-release: long notes are cut at a line, valid UTF-8" \
  "$(grep -vcE '^\* chore: commit [0-9]+ — ünïcödé \(\[abc1234\]\(https://[^)]+\)\)$|^\.\.\.$|^$|^Release notes are cut' "$STUB_NOTES"; iconv -f UTF-8 -t UTF-8 "$STUB_NOTES" > /dev/null && echo utf8)" \
  $'0\nutf8'
expect "gh-release: long notes end with a link to the commits of the release" \
  "$(tail -1 "$STUB_NOTES")" "Release notes are cut to the GitHub limit, all commits: https://github.com/org/app/commits/v1.2.4"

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

# mvn_in <dir>: runs scripts/mvn.sh in the dir with PATH of stubs only (no runner's mvn), prints output and exit code
mvn_in() {
  (cd "$1" && PATH="$STUB_DIR/bin:/usr/bin:/bin" bash "$ROOT/scripts/mvn.sh" -v 2>&1; echo "exit $?")
}
mkdir -p "$STUB_DIR/bin" "$STUB_DIR/wrapper" "$STUB_DIR/plain"
printf '#!/bin/sh\necho "mvnw $*"\n' > "$STUB_DIR/wrapper/mvnw"
chmod +x "$STUB_DIR/wrapper/mvnw"

expect "mvn: the project's wrapper first" "$(mvn_in "$STUB_DIR/wrapper")" $'mvnw -v\nexit 0'
out=$(mvn_in "$STUB_DIR/plain")
expect "mvn: no wrapper, no Maven on the runner: error with a hint (release-test L03)" \
  "$(grep -c 'needs Maven on the runner' <<< "$out") ${out##*exit }" "1 1"
printf '#!/bin/sh\necho "mvn $*"\n' > "$STUB_DIR/bin/mvn"
chmod +x "$STUB_DIR/bin/mvn"
expect "mvn: no wrapper: Maven of the runner" "$(mvn_in "$STUB_DIR/plain")" $'mvn -v\nexit 0'

[ "$failures" -eq 0 ] || { echo "$failures test(s) failed"; exit 1; }
