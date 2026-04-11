#!/usr/bin/env bash

set -euo pipefail

root_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
version="$(tr -d '[:space:]' < "${root_dir}/VERSION")"

update_json_version() {
  local file="$1"
  perl -0pi -e 's/"version":\s*"[^"]+"/"version": "'"${version}"'"/g' "$file"
}

update_json_version "${root_dir}/gemini-extension.json"
update_json_version "${root_dir}/.claude-plugin/plugin.json"
update_json_version "${root_dir}/.cursor-plugin/plugin.json"

for skill in "${root_dir}"/skills/*/SKILL.md; do
  perl -0pi -e 's/version: "[^"]+"/version: "'"${version}"'"/g' "$skill"
done

echo "Synchronized repository version to ${version}"
