#!/usr/bin/env bash
# Publish package in AWS CodeArtifact npm repository: get its endpoint and a token, then npm-publish.sh
# Inputs (env): AWS_ACCOUNT, AWS_REGION, CODEARTIFACT_DOMAIN, CODEARTIFACT_REPOSITORY, CHANNEL, VERSION.
#  AWS credentials come from the "Log in AWS" step
set -eo pipefail

codeartifact() { # command, then its options
  aws codeartifact "$@" --domain "$CODEARTIFACT_DOMAIN" --domain-owner "$AWS_ACCOUNT" --region "$AWS_REGION" --output text
}

registry=$(codeartifact get-repository-endpoint --repository "$CODEARTIFACT_REPOSITORY" --format npm --query repositoryEndpoint)
registry="${registry%/}/"
# 15 minutes is the minimum
CODEARTIFACT_AUTH_TOKEN=$(codeartifact get-authorization-token --duration-seconds 900 --query authorizationToken)
echo "::add-mask::$CODEARTIFACT_AUTH_TOKEN"
export CODEARTIFACT_AUTH_TOKEN

# separate user config: ~/.npmrc of the runner stays as is, npm reads the token from env, so it isn't written to disk
npmrc=$(mktemp)
trap 'rm -f "$npmrc"' EXIT
# shellcheck disable=SC2016 # npm expands the variable
printf '%s:_authToken=${CODEARTIFACT_AUTH_TOKEN}\n' "${registry#https:}" > "$npmrc"
export NPM_CONFIG_USERCONFIG="$npmrc"

# CLI options win over publishConfig and .npmrc of the project. A registry of the scope wins over --registry, so set both
args=("--registry=$registry")
name=$(jq -r '.name // ""' package.json)
if [[ "$name" == @*/* ]]; then
  args+=("--${name%%/*}:registry=$registry")
fi
# CodeArtifact has its own wording, so any E409 (as for maven)
export VERSION_EXISTS_REGEX="cannot publish over (the )?previously|code E409|409 Conflict"
export VERSION_LOCATION="in CodeArtifact"
bash "$(dirname "$0")/npm-publish.sh" "${args[@]}"
