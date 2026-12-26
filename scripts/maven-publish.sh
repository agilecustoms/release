#!/usr/bin/env bash
# Publish maven artifacts to CodeArtifact. On re-run, ignore "version already exists" (published by the previous attempt)
# Inputs (env): VERSION
set -eo pipefail

set +e
# tee (not $(...)) to stream the log live, file is for the 409 check below
bash "$(dirname "$0")/mvn.sh" --no-transfer-progress deploy -Dmaven.main.skip=true -Dmaven.test.skip=true \
  -Dcheckstyle.skip=true -Denforcer.skip=true -Djacoco.skip=true 2>&1 | tee /tmp/mvn_deploy.log
error_code=${PIPESTATUS[0]}
set -e
if [ "$error_code" -ne 0 ] && grep -q "status code: 409" /tmp/mvn_deploy.log; then
  if [ "$GITHUB_RUN_ATTEMPT" != "1" ]; then
    echo "Ignore error 'version already exist' for run attempt $GITHUB_RUN_ATTEMPT"
    exit 0
  fi
  # first attempt: another run published it and failed later (its git tag wasn't pushed), CodeArtifact keeps it
  echo "::error::$VERSION is already in CodeArtifact, published by a release run that failed after it." \
    "Re-run that run if its commit is still the head of the branch, otherwise release the next version: explicit input version (ex: the next patch) or a commit that bumps higher (feat: for a minor)"
fi
exit "$error_code"
