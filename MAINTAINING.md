# Maintaining Golang DDD Skills

This document is for maintainers of this repository.

## Release workflow

1. Update the skill content.
2. Bump [`VERSION`](./VERSION).
3. Run `./scripts/sync-version.sh`.
4. Run `./scripts/validate-pack.sh`.
5. Update [`CHANGELOG.md`](./CHANGELOG.md).
6. Commit the release changes.
7. Create and push a git tag such as `v0.2.0`.
8. Create a GitHub Release if you want a release page for that tag.

## Notes

- `./scripts/sync-version.sh` copies the repository version into plugin manifests and skill metadata.
- `./scripts/validate-pack.sh` checks the required files, manifest versions, and per-skill metadata.
- Prefer releasing from a clean git state so version and changelog updates stay easy to audit.
