#!/usr/bin/env bash
# GitHub Release, marked as prerelease on a prerelease branch.
# A version lower than the latest GitHub release (maintenance branch: 1.5.6 after 2.1.0) is not marked latest,
# gh marks every new release latest by default.
# GitHub rejects a release body over 125000 characters (thousands of commits since the last release):
# longer notes are cut at a line and end with a link to the commits of the release
# Inputs (env): GIT_TAG, NOTES_FILE, PRERELEASE, GH_TOKEN, GITHUB_SERVER_URL, GITHUB_REPOSITORY
set -eo pipefail

# bytes, not characters: a multibyte character counts as 1 for GitHub, the limit holds with room for the link
max_notes=120000
notes=$NOTES_FILE
if [ "$(wc -c < "$NOTES_FILE")" -gt "$max_notes" ]; then
  notes=$(mktemp)
  # the last line may be cut in the middle (even inside a multibyte character): drop it
  head -c "$max_notes" "$NOTES_FILE" | sed '$d' > "$notes"
  printf '\n...\n\nRelease notes are cut to the GitHub limit, all commits: %s/%s/commits/%s\n' \
    "$GITHUB_SERVER_URL" "$GITHUB_REPOSITORY" "$GIT_TAG" >> "$notes"
  echo "Release notes are $(wc -c < "$NOTES_FILE") bytes, cut to $max_notes for the GitHub Release"
fi

args=()
if [ "$PRERELEASE" = "true" ]; then
  args+=(--prerelease)
else
  # no release yet: empty, same tag format: sort -V orders them as versions
  latest=$(gh release view --json tagName --jq .tagName 2>/dev/null || true)
  if [ -n "$latest" ] && [ "$(printf '%s\n%s\n' "$latest" "$GIT_TAG" | sort -V | tail -1)" != "$GIT_TAG" ]; then
    echo "Release $GIT_TAG is lower than the latest release $latest, not marked latest"
    args+=(--latest=false)
  fi
fi
gh release create "$GIT_TAG" --notes-file "$notes" "${args[@]}"
