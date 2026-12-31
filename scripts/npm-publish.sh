#!/usr/bin/env bash
# Common part of npm-publish-npmjs.sh and npm-publish-codeartifact.sh: 'npm publish' with a dist-tag.
# On re-run, ignore "version already exists" (published by the previous attempt)
# Inputs (env): CHANNEL (npm dist-tag), VERSION,
#  VERSION_EXISTS_REGEX: how the registry says "version already exists",
#  VERSION_LOCATION: "on npm" or "in CodeArtifact", for the error message.
#  Access (public/restricted) comes from publishConfig.access of package.json
# Arguments: extra options of 'npm publish'
# Output: /tmp/npm_publish.log, for registry-specific hints
set -eo pipefail

# npm refuses a dist-tag that is a version range: maintenance channel 1.x.x is published as release-1.x.x
# (as semantic-release did), any other channel as is
tag=$CHANNEL
if [[ "$CHANNEL" =~ ^v?[0-9]+(\.([0-9]+|[xX*]))*$ ]]; then
  tag="release-$CHANNEL"
fi

set +e
npm publish --tag "$tag" "$@" 2>&1 | tee /tmp/npm_publish.log
error_code=${PIPESTATUS[0]}
set -e

if [ "$error_code" -ne 0 ] && grep -qiE "$VERSION_EXISTS_REGEX" /tmp/npm_publish.log; then
  if [ "$GITHUB_RUN_ATTEMPT" != "1" ]; then
    echo "Ignore error 'version already exist' for run attempt $GITHUB_RUN_ATTEMPT"
    exit 0
  fi
  # first attempt: another run published it and failed later (its git tag wasn't pushed), the registry keeps it
  echo "::error::$VERSION is already $VERSION_LOCATION, published by a release run that failed after it." \
    "Re-run that run if its commit is still the head of the branch, otherwise release the next version: explicit input version (ex: the next patch) or a commit that bumps higher (feat: for a minor)"
fi
exit "$error_code"
