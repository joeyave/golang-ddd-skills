# Go Domain Playbook Skills

These are AI coding agent skills for Go services.

They are mainly about:

- service architecture,
- domain-oriented refactoring,
- pragmatic CQRS,
- testing and delivery setup.

> [!IMPORTANT]
> This is an unofficial skill pack inspired by public material from Three Dots Labs, especially [Go With The Domain](https://threedots.tech/go-with-the-domain/).
> It is not affiliated with or endorsed by Three Dots Labs.
>
> The goal here is not to reproduce the book. The goal is to turn similar ideas into reusable prompts and decision rules for coding agents.

## What these skills do

| Skill | Role | Use when |
| --- | --- | --- |
| `go-domain-playbook` | Router skill | You want one entry point that chooses the right domain-oriented workflow for the task. |
| `go-domain-architecture` | Architecture and boundaries | You need clearer ports/app/domain/adapters separation, better dependency direction, or model boundaries. |
| `go-domain-refactor` | Domain-first refactoring | Business rules are hiding in handlers, repositories, or mutable structs. |
| `go-domain-cqrs` | Pragmatic CQRS | Read and write concerns are mixed and application services are getting too wide. |
| `go-domain-infrastructure` | Infra, testing, delivery | CI, Terraform, auth, and test strategy need to reinforce the architecture instead of fighting it. |

If you know the book already, the style will probably feel familiar.

## Why keep them together

These skills work better as one pack:

- `go-domain-playbook` routes tasks to the right specialization.
- The companion skills use the same vocabulary for layers, invariants, handlers, repositories, and composition roots.
- You can install just one or two, but keeping them on the same version is simpler.

## Repository layout

```text
go-domain-playbook-skills/
├── skills/
│   ├── go-domain-playbook/
│   ├── go-domain-architecture/
│   ├── go-domain-refactor/
│   ├── go-domain-cqrs/
│   └── go-domain-infrastructure/
├── .claude-plugin/
├── .cursor-plugin/
├── .github/workflows/
├── scripts/
├── gemini-extension.json
├── VERSION
└── CHANGELOG.md
```

## Supported agents

This repo is laid out so the same `skills/` directory can be used by several tools.

| Agent | Install style | Notes |
| --- | --- | --- |
| Codex / OpenAI Codex CLI | Git clone into `~/.agents/skills/` | Uses the shared cross-client skills directory. |
| OpenCode | Git clone into `~/.agents/skills/` | Same layout as Codex. |
| Gemini CLI | `gemini extensions install` | Uses `gemini-extension.json`. |
| Cursor | Git clone into `~/.cursor/skills/` | Uses `.cursor-plugin/plugin.json` plus the shared `skills/` folder. |
| Claude Code | Plugin-compatible repository | Uses `.claude-plugin/plugin.json`. |
| Any Agent Skills-compatible tool | `npx skills add` | Uses the top-level `skills/` directory. |

## Installation

### Universal Agent Skills install

If your tool supports the Agent Skills ecosystem, install directly from GitHub:

```bash
npx skills add https://github.com/joeyave/go-domain-playbook-skills --all
```

To install just one skill:

```bash
npx skills add https://github.com/joeyave/go-domain-playbook-skills --skill go-domain-playbook
```

### Codex / OpenAI Codex CLI

Clone the repository into a discovered skills directory:

```bash
git clone https://github.com/joeyave/go-domain-playbook-skills.git ~/.agents/skills/go-domain-playbook-skills
```

Codex discovers skills from `~/.agents/skills/` and workspace-local `.agents/skills/`.

### OpenCode

Clone into a shared skills directory:

```bash
git clone https://github.com/joeyave/go-domain-playbook-skills.git ~/.agents/skills/go-domain-playbook-skills
```

### Gemini CLI

This repository includes `gemini-extension.json`, so it can be installed as an extension:

```bash
gemini extensions install https://github.com/joeyave/go-domain-playbook-skills
```

### Cursor

This repository includes `.cursor-plugin/plugin.json`. Clone it into a Cursor-discovered skills path:

```bash
git clone https://github.com/joeyave/go-domain-playbook-skills.git ~/.cursor/skills/go-domain-playbook-skills
```

### Claude Code

This repository includes `.claude-plugin/plugin.json`.

## Compatibility notes

- Skill descriptions are quoted in YAML frontmatter for safer parsing across importers.
- Each skill includes `metadata.version`, so the repository version can be mirrored into individual skills.
- Existing `agents/openai.yaml` files are preserved for OpenAI-family tooling.
- The top-level `skills/` directory follows the same cross-client convention used by repos such as [`samber/cc-skills-golang`](https://github.com/samber/cc-skills-golang).
- `./scripts/validate-pack.sh` is the single validation entry point for local checks and GitHub Actions.

## Versioning

This repository uses Semantic Versioning.

- `MAJOR`: breaking changes to skill names, install layout, routing behavior, or compatibility metadata.
- `MINOR`: new skills, substantial new guidance, new supported clients, or stronger repository automation.
- `PATCH`: wording fixes, trigger tuning, metadata corrections, and small non-breaking edits.

The canonical version lives in [`VERSION`](./VERSION).

For reproducible installs, prefer Git tags such as `v0.2.0` after publishing. Clone-based installs can pin a release with `git checkout v0.2.0`.

## Release workflow

1. Update the skill content.
2. Bump `VERSION`.
3. Run `./scripts/sync-version.sh`.
4. Run `./scripts/validate-pack.sh`.
5. Update `CHANGELOG.md`.
6. Commit the release and create a git tag such as `v0.2.0`.
7. Push the branch and tags to GitHub.
8. Create a GitHub Release if you want a release page for that tag.

## GitHub publishing

Create the remote repository directly from the local checkout:

```bash
gh repo create joeyave/go-domain-playbook-skills --public --source=. --remote=origin --push
```

If you prefer to create the repository in the GitHub UI first:

```bash
git remote add origin git@github.com:joeyave/go-domain-playbook-skills.git
git push -u origin main
git push origin v0.1.0
```

## Publishing checklist

1. Push this directory as the repository root.
2. Enable GitHub Actions so the validation workflow runs on pushes and pull requests.
3. Publish the first tag, for example `v0.2.0`.
4. Verify one install path end to end, ideally `npx skills add` or `gemini extensions install`.

## Acknowledgements

This pack was inspired by public writing from Three Dots Labs, especially [Go With The Domain](https://threedots.tech/go-with-the-domain/).

It is a separate, unofficial project.

## License

This repository is released under the MIT license. See [LICENSE](./LICENSE).
