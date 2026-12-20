#!/usr/bin/env bash
# Run Maven with the given arguments: the project's wrapper ./mvnw if any, else mvn of the runner.
# ubuntu-slim has Java (setup-java) but no Maven: fail with a hint instead of "mvn: command not found"
set -eo pipefail

if [[ -x ./mvnw ]]; then
  exec ./mvnw "$@"
fi
if ! command -v mvn > /dev/null; then
  echo "::error::pom.xml without Maven wrapper (mvnw) needs Maven on the runner, this one has none (ex: ubuntu-slim):" \
    "add the wrapper to the repo (mvn wrapper:wrapper) or run the release job on a runner with Maven (ubuntu-latest)"
  exit 1
fi
exec mvn "$@"
