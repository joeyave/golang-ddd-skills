#!/usr/bin/env bash

set -euo pipefail

root_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
version="$(tr -d '[:space:]' < "${root_dir}/VERSION")"

fail() {
  echo "error: $*" >&2
  exit 1
}

require_file() {
  local path="$1"
  [[ -f "$path" ]] || fail "missing file: ${path}"
}

require_match() {
  local path="$1"
  local pattern="$2"
  local message="$3"
  grep -Eq "$pattern" "$path" || fail "${message}: ${path}"
}

[[ "$version" =~ ^[0-9]+\.[0-9]+\.[0-9]+$ ]] || fail "VERSION must be plain SemVer like 0.2.0"

required_files=(
  "${root_dir}/README.md"
  "${root_dir}/CHANGELOG.md"
  "${root_dir}/LICENSE"
  "${root_dir}/VERSION"
  "${root_dir}/gemini-extension.json"
  "${root_dir}/.claude-plugin/plugin.json"
  "${root_dir}/.cursor-plugin/plugin.json"
)

for file in "${required_files[@]}"; do
  require_file "$file"
done

require_match "${root_dir}/gemini-extension.json" "\"version\"[[:space:]]*:[[:space:]]*\"${version}\"" "gemini manifest version mismatch"
require_match "${root_dir}/.claude-plugin/plugin.json" "\"version\"[[:space:]]*:[[:space:]]*\"${version}\"" "claude manifest version mismatch"
require_match "${root_dir}/.cursor-plugin/plugin.json" "\"version\"[[:space:]]*:[[:space:]]*\"${version}\"" "cursor manifest version mismatch"

[[ -d "${root_dir}/skills" ]] || fail "missing skills directory"

skill_count=0
for skill_dir in "${root_dir}"/skills/*; do
  [[ -d "${skill_dir}" ]] || continue
  skill_count=$((skill_count + 1))

  skill_file="${skill_dir}/SKILL.md"
  openai_file="${skill_dir}/agents/openai.yaml"

  require_file "$skill_file"
  require_file "$openai_file"

  require_match "$skill_file" "^name:[[:space:]]+" "missing skill frontmatter name"
  require_match "$skill_file" "^description:[[:space:]]+" "missing skill frontmatter description"
  require_match "$skill_file" "^user-invocable:[[:space:]]+true" "missing user-invocable metadata"
  require_match "$skill_file" "^license:[[:space:]]+MIT" "missing license metadata"
  require_match "$skill_file" "version:[[:space:]]+\"${version}\"" "skill metadata version mismatch"
done

[[ "$skill_count" -gt 0 ]] || fail "no skills found under ${root_dir}/skills"

echo "Validated ${skill_count} skills at version ${version}"
