#!/usr/bin/env bash
# GitHub Release, marked as prerelease on a prerelease branch.
# A version lower than the latest GitHub release (maintenance branch: 1.5.6 after 2.1.0) is not marked latest,
# gh marks every new release latest by default
# Inputs (env): GIT_TAG, NOTES_FILE, PRERELEASE, GH_TOKEN
set -eo pipefail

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
gh release create "$GIT_TAG" --notes-file "$NOTES_FILE" "${args[@]}"
