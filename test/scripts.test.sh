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


# publish <script> <run attempt> <output of the failing npm/mvn stub>: prints the script output and exit code
publish() {
  mkdir -p "$STUB_DIR/pub/bin" "$STUB_DIR/pub/dir"
  for cli in npm mvn; do
    printf '#!/bin/sh\necho "%s"\nexit 1\n' "$3" > "$STUB_DIR/pub/bin/$cli"
    chmod +x "$STUB_DIR/pub/bin/$cli"
  done
  local code=0 out
  out=$(cd "$STUB_DIR/pub/dir" && GITHUB_RUN_ATTEMPT=$2 VERSION=1.2.4 CHANNEL=latest PATH="$STUB_DIR/pub/bin:$PATH" \
    bash "$ROOT/scripts/$1" 2>&1) || code=$?
  printf '%s\nexit %s\n' "$out" "$code"
}
# has <output> <text>: 1 if the output has the text
has() { grep -cF -- "$2" <<< "$1"; }

NPM_EXISTS="npm error You cannot publish over the previously published versions: 1.2.4."
out=$(publish npm-publish-npmjs.sh 1 "$NPM_EXISTS")
expect "npm-publish-npmjs: version on npm on the first attempt: hint to release the next version" \
  "$(has "$out" "::error::1.2.4 is already on npm, published by a release run that failed after it") ${out##*exit }" "1 1"
out=$(publish npm-publish-npmjs.sh 2 "$NPM_EXISTS")
expect "npm-publish-npmjs: version on npm on a re-run: published by the earlier attempt, ignored (release-test X69)" \
  "$(has "$out" "Ignore error 'version already exist' for run attempt 2") ${out##*exit }" "1 0"
out=$(publish npm-publish-npmjs.sh 2 'npm error 409 Conflict - PUT https://registry.npmjs.org/@org%2fapp - Cannot publish over previously staged version "1.2.4".')
expect "npm-publish-npmjs: trusted publishing wording (E409 'previously staged version') on a re-run: ignored (release-test X69)" \
  "$(has "$out" "Ignore error 'version already exist' for run attempt 2") ${out##*exit }" "1 0"
out=$(publish npm-publish-npmjs.sh 2 "npm error code E403")
expect "npm-publish-npmjs: other error on a re-run fails w/o hint" "$(has "$out" "::error::") ${out##*exit }" "0 1"

out=$(publish npm-publish-npmjs.sh 1 "npm error code ENEEDAUTH")
expect "npm-publish-npmjs: no sign-in: hint on npm version and trusted publisher (release-test P19)" \
  "$(has "$out" "::error::npm could not sign in. Trusted publishing needs npm 11.5.1+") ${out##*exit }" "1 1"

# npm_tag <channel>: the dist-tag npm publish gets
npm_tag() {
  mkdir -p "$STUB_DIR/tag/bin" "$STUB_DIR/tag/dir"
  printf '#!/bin/sh\necho "npm $*"\n' > "$STUB_DIR/tag/bin/npm"
  chmod +x "$STUB_DIR/tag/bin/npm"
  (cd "$STUB_DIR/tag/dir" && CHANNEL=$1 GITHUB_RUN_ATTEMPT=1 VERSION=1.2.4 PATH="$STUB_DIR/tag/bin:$PATH" \
    bash "$ROOT/scripts/npm-publish-npmjs.sh" 2>&1) | grep -oE -- "--tag [^ ]+" | cut -d' ' -f2
}

expect "npm-publish-npmjs: channel is the dist-tag" "$(npm_tag latest) $(npm_tag next) $(npm_tag beta)" "latest next beta"
expect "npm-publish-npmjs: maintenance channel (version range) gets prefix release- (release-test P17)" \
  "$(npm_tag 1.x.x) $(npm_tag 1.x) $(npm_tag 1.5.x) $(npm_tag v2)" "release-1.x.x release-1.x release-1.5.x release-v2"
expect "npm-publish-npmjs: channel that only starts with a number is not a range" "$(npm_tag 1.x-legacy)" "1.x-legacy"

MVN_EXISTS="[ERROR] Failed to deploy artifacts: status code: 409, reason phrase: Conflict (409)"
out=$(publish maven-publish-codeartifact.sh 1 "$MVN_EXISTS")
expect "maven-publish-codeartifact: version in CodeArtifact on the first attempt: hint to release the next version" \
  "$(has "$out" "::error::1.2.4 is already in CodeArtifact, published by a release run that failed after it") ${out##*exit }" "1 1"
out=$(publish maven-publish-codeartifact.sh 2 "$MVN_EXISTS")
expect "maven-publish-codeartifact: version in CodeArtifact on a re-run: ignored" \
  "$(has "$out" "Ignore error 'version already exist' for run attempt 2") ${out##*exit }" "1 0"

# codeartifact_repository <aws-codeartifact-maven> <aws-codeartifact-npm> <aws-codeartifact-repository>:
# prints the output of init.sh (or its error) and exit code
codeartifact_repository() {
  local dir="$STUB_DIR/init" code=0 err
  mkdir -p "$dir"
  : > "$dir/output"
  err=$(cd "$dir" && AWS_ACCOUNT=123456789012 AWS_REGION=us-east-1 AWS_ROLE=ci/publisher AWS_CODEARTIFACT_DOMAIN=org \
    AWS_CODEARTIFACT_MAVEN=$1 AWS_CODEARTIFACT_NPM=$2 AWS_CODEARTIFACT_REPOSITORY=$3 \
    GITHUB_OUTPUT="$dir/output" GITHUB_REPOSITORY=org/app bash "$ROOT/scripts/init.sh" 2>&1) || code=$?
  echo "$(sed -n 's/^codeartifact_repository=//p' "$dir/output")$err exit $code"
}

expect "init: CodeArtifact repository is maven by default for maven" \
  "$(codeartifact_repository publish false ''), $(codeartifact_repository build false '')" "maven exit 0, maven exit 0"
expect "init: CodeArtifact repository is npm by default for npm" "$(codeartifact_repository '' true '')" "npm exit 0"
expect "init: CodeArtifact repository from the input" \
  "$(codeartifact_repository publish false libs), $(codeartifact_repository '' true libs)" "libs exit 0, libs exit 0"
expect "init: no CodeArtifact, no repository" "$(codeartifact_repository '' false libs)" " exit 0"
expect "init: maven and npm together fail" "$(codeartifact_repository build true '')" \
  "Error: aws-codeartifact-maven and aws-codeartifact-npm cannot be used together exit 1"

# npm_codeartifact <package name> [run attempt] [output of the failing npm]: prints the npm call, its user config
# and the token in its env, aws stub answers with the endpoint and the token
npm_codeartifact() {
  local dir="$STUB_DIR/ca" code=0 out
  mkdir -p "$dir/bin" "$dir/dir"
  echo "{ \"name\": \"$1\", \"version\": \"1.2.4\" }" > "$dir/dir/package.json"
  cat > "$dir/bin/aws" <<'STUB'
#!/bin/sh
echo "aws $*" >> "$STUB_LOG"
case "$2" in
  get-repository-endpoint) echo https://org-123456789012.d.codeartifact.us-east-1.amazonaws.com/npm/npm/ ;;
  get-authorization-token) echo secret-token ;;
esac
STUB
  cat > "$dir/bin/npm" <<'STUB'
#!/bin/sh
echo "npm $*"
cat "$NPM_CONFIG_USERCONFIG"
echo "env $CODEARTIFACT_AUTH_TOKEN"
[ -z "$STUB_NPM_ERROR" ] || { echo "$STUB_NPM_ERROR"; exit 1; }
STUB
  chmod +x "$dir/bin/aws" "$dir/bin/npm"
  : > "$STUB_LOG"
  out=$(cd "$dir/dir" && AWS_ACCOUNT=123456789012 AWS_REGION=us-east-1 CHANNEL=latest CODEARTIFACT_DOMAIN=org \
    CODEARTIFACT_REPOSITORY=npm GITHUB_RUN_ATTEMPT=${2:-1} STUB_NPM_ERROR=${3:-} VERSION=1.2.4 PATH="$dir/bin:$PATH" \
    bash "$ROOT/scripts/npm-publish-codeartifact.sh" 2>&1) || code=$?
  printf '%s\nexit %s\n' "$out" "$code"
}

CA_HOST=org-123456789012.d.codeartifact.us-east-1.amazonaws.com
# shellcheck disable=SC2016 # npm expands the variable, not the shell
expect "npm-publish-codeartifact: scoped package: registry of the scope is set too, token is masked and only in env" \
  "$(npm_codeartifact @org/app)" \
  "::add-mask::secret-token
npm publish --tag latest --registry=https://$CA_HOST/npm/npm/ --@org:registry=https://$CA_HOST/npm/npm/
//$CA_HOST/npm/npm/:_authToken="'${CODEARTIFACT_AUTH_TOKEN}'"
env secret-token
exit 0"
expect "npm-publish-codeartifact: domain owner and repository are passed to aws" "$(head -1 "$STUB_LOG")" \
  "aws codeartifact get-repository-endpoint --repository npm --format npm --query repositoryEndpoint --domain org --domain-owner 123456789012 --region us-east-1 --output text"
expect "npm-publish-codeartifact: package without a scope" "$(npm_codeartifact app | grep "^npm publish")" \
  "npm publish --tag latest --registry=https://$CA_HOST/npm/npm/"
out=$(npm_codeartifact @org/app 1 "npm error code E409")
expect "npm-publish-codeartifact: version exists on the first attempt: hint to release the next version" \
  "$(has "$out" "::error::1.2.4 is already in CodeArtifact, published by a release run that failed after it") ${out##*exit }" "1 1"
out=$(npm_codeartifact @org/app 2 "npm error code E409")
expect "npm-publish-codeartifact: version exists on a re-run: ignored" \
  "$(has "$out" "Ignore error 'version already exist' for run attempt 2") ${out##*exit }" "1 0"
out=$(npm_codeartifact @org/app 2 "npm error code E403")
expect "npm-publish-codeartifact: other error on a re-run fails" "$(has "$out" "::error::") ${out##*exit }" "0 1"

[ "$failures" -eq 0 ] || { echo "$failures test(s) failed"; exit 1; }
