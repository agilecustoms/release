#!/usr/bin/env bash
# Publish package in npmjs, the registry comes from npm defaults
# Inputs (env): CHANNEL, VERSION, see npm-publish.sh
set -eo pipefail

# E403 "You cannot publish over the previously published versions",
# trusted publishing: E409 "Cannot publish over previously staged version"
export VERSION_EXISTS_REGEX="cannot publish over (the )?previously"
export VERSION_LOCATION="on npm"
error_code=0
bash "$(dirname "$0")/npm-publish.sh" || error_code=$?

# no sign-in: trusted publishing needs a recent npm (an older one doesn't try OIDC) and a trusted publisher on npm
if [ "$error_code" -ne 0 ] && grep -q "ENEEDAUTH" /tmp/npm_publish.log; then
  echo "::error::npm could not sign in. Trusted publishing needs npm 11.5.1+ and Node 22.14+ on the runner" \
    "(this one has npm $(npm -v 2>/dev/null || echo unknown)), the job permission id-token: write" \
    "and a trusted publisher for this package on npmjs.com (repository, workflow file, environment)"
fi
exit "$error_code"
