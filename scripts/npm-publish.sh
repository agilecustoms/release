#!/usr/bin/env bash
# Publish package with npm: in npmjs by default, npm-codeartifact-publish.sh calls it to publish in CodeArtifact.
# On re-run, ignore "version already exists" (published by the previous attempt)
# Inputs (env): CHANNEL (npm dist-tag), VERSION,
#  REGISTRY_NAME (npm by default, or CodeArtifact): error messages and how "version already exists" is detected.
#  Access (public/restricted) comes from publishConfig.access of package.json
# Arguments: extra options of 'npm publish'
set -eo pipefail

registry_name=${REGISTRY_NAME:-npm}
already_in="on npm"
[ "$registry_name" = CodeArtifact ] && already_in="in CodeArtifact"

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

# E403 "You cannot publish over the previously published versions", trusted publishing: E409 "Cannot publish over
# previously staged version". CodeArtifact has its own wording, so there any E409 (as for maven)
exists="cannot publish over (the )?previously"
[ "$registry_name" = CodeArtifact ] && exists="$exists|code E409|409 Conflict"
if [ "$error_code" -ne 0 ] && grep -qiE "$exists" /tmp/npm_publish.log; then
  if [ "$GITHUB_RUN_ATTEMPT" != "1" ]; then
    echo "Ignore error 'version already exist' for run attempt $GITHUB_RUN_ATTEMPT"
    exit 0
  fi
  # first attempt: another run published it and failed later (its git tag wasn't pushed), the registry never takes it again
  echo "::error::$VERSION is already $already_in, published by a release run that failed after it." \
    "Re-run that run if its commit is still the head of the branch, otherwise release the next version: explicit input version (ex: the next patch) or a commit that bumps higher (feat: for a minor)"
fi
# no sign-in: trusted publishing needs a recent npm (an older one doesn't try OIDC) and a trusted publisher on npm
if [ "$error_code" -ne 0 ] && [ "$registry_name" = npm ] && grep -q "ENEEDAUTH" /tmp/npm_publish.log; then
  echo "::error::npm could not sign in. Trusted publishing needs npm 11.5.1+ and Node 22.14+ on the runner" \
    "(this one has npm $(npm -v 2>/dev/null || echo unknown)), the job permission id-token: write" \
    "and a trusted publisher for this package on npmjs.com (repository, workflow file, environment)"
fi
exit "$error_code"
