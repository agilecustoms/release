#!/usr/bin/env bash
# Set the version in pyproject.toml: key `version` of table [project] (PEP 621) or [tool.poetry] (Poetry 1.x),
# keys named `version` of other tables ([tool.x]) stay as is
# Inputs (env): VERSION. Optional argument: the file, default pyproject.toml
set -eo pipefail

file=${1:-pyproject.toml}
awk -v version="$VERSION" '
  /^[[:space:]]*\[/ { table = $0; sub(/#.*/, "", table); gsub(/[[:space:]]/, "", table) }
  (table == "[project]" || table == "[tool.poetry]") && /^version[[:space:]]*=/ {
    print "version = \"" version "\""
    next
  }
  { print }
' "$file" > "$file.tmp"
mv "$file.tmp" "$file"
