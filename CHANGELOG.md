# Changelog

## [0.4.0] - 2026-12-03

### Added

- Added a Value Boundaries section to `golang-ddd-architecture`: domain enum values are not the client contract, ports and adapters translate them explicitly, and external tag names, status codes, attribute IDs, and date layouts stay in adapters.
- Added matching review checklist questions, anti-patterns, and domain-rule notes in `golang-ddd-architecture` and `golang-ddd-refactor`.

## [0.3.0] - 2026-04-11

### Changed

- Renamed the repository and package metadata to `golang-ddd-skills`.
- Renamed the skill set from the `go-domain-*` naming scheme to `golang-ddd*`.
- Updated skill titles and descriptions to use consistent Golang DDD terminology.
- Refined the public README to focus on installation, compatibility, and usage.

### Added

- Added [`MAINTAINING.md`](./MAINTAINING.md) with the maintainer release workflow.

## [0.1.0] - 2026-04-11

### Added

- Initial public release of the Golang DDD Skills pack.
- Five cross-agent skills for Go service architecture, domain refactoring, pragmatic CQRS, and service delivery.
- Packaging metadata for Codex, Claude Code, Gemini CLI, Cursor, OpenCode, and other Agent Skills-compatible clients.
- Basic release tooling with synchronized version metadata and validation scripts.
