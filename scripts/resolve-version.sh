#!/usr/bin/env bash
# Works out the version to publish and writes the "version" output: VERSION_INPUT on
# a manual run, else the pushed tag without its leading v.
set -euo pipefail

version="${VERSION_INPUT:-}"
if [ -z "$version" ] && [ "${GITHUB_REF_TYPE:-}" = tag ]; then
  version="${GITHUB_REF_NAME#v}"
fi
if [[ ! "$version" =~ ^[0-9]+\.[0-9]+\.[0-9]+([-.][0-9A-Za-z.-]+)?$ ]]; then
  echo "::error::Version must look like 1.2.3, got '$version'"
  exit 1
fi
echo "version=$version" >> "$GITHUB_OUTPUT"
echo "Publishing version $version"
