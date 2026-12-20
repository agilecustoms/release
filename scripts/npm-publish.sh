#!/usr/bin/env bash
# Publish package in npmjs. On re-run, ignore "version already exists" (published by the previous attempt)
# Inputs (env): CHANNEL (npm dist-tag), VERSION. Access (public/restricted) comes from publishConfig.access of package.json
set -eo pipefail

set +e
npm publish --tag "$CHANNEL" 2>&1 | tee /tmp/npm_publish.log
error_code=${PIPESTATUS[0]}
set -e

# E403 "You cannot publish over the previously published versions", trusted publishing: E409 "Cannot publish over
# previously staged version"
if [ "$error_code" -ne 0 ] && grep -qiE "cannot publish over (the )?previously" /tmp/npm_publish.log; then
  if [ "$GITHUB_RUN_ATTEMPT" != "1" ]; then
    echo "Ignore error 'version already exist' for run attempt $GITHUB_RUN_ATTEMPT"
    exit 0
  fi
  # first attempt: another run published it and failed later (its git tag wasn't pushed), npm never takes it again
  echo "::error::$VERSION is already on npm, published by a release run that failed after it." \
    "Re-run that run if its commit is still the head of the branch, otherwise release the next version: explicit input version (ex: the next patch) or a commit that bumps higher (feat: for a minor)"
fi
exit "$error_code"
