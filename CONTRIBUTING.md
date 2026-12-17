# Contributing

Thanks for your interest in contributing! This guide explains how to get involved.

By participating, you agree to abide by our [Code of Conduct](CODE_OF_CONDUCT.md).

## Reporting bugs

Open an issue using the **Bug report** template. Include clear steps to reproduce, what you expected, and what happened instead.

## Requesting features

Open an issue using the **Feature request** template. Describe the problem you want solved and any alternatives you considered.

## Security issues

Do not report vulnerabilities in public issues. See [SECURITY.md](SECURITY.md).

## Submitting changes

1. Fork the repository.
2. Create a branch from `master` with a descriptive name (for example `fix/short-description`).
3. Make your changes. For setup and development commands, see the [README](README.md#development).
4. Run `npx markdownlint-cli2` and fix any errors. Markdown must pass before you open a pull request, and CI enforces the same check on every pull request. Before merging, your branch must also be up to date with `master`.
5. Open a pull request against `master` using the pull request template.
6. The maintainer sets the release label during review; see [Release labels](#release-labels).

Guidelines:

- Keep pull requests focused: one logical change per PR.
- Describe what changed and why, and link any related issue.
- Be responsive to review feedback.

## Release labels

Every merged pull request publishes a semantic version release, and its label picks the bump. Each pull request needs exactly one of:

- `release:major`: a breaking change.
- `release:minor`: a new feature.
- `release:patch`: a fix or any other small change, including docs, chore and CI work.

Outside contributors cannot set labels, so the maintainer applies the label during review. The `release-label` check stays red until then, and a pull request cannot be merged without it. Bot pull requests such as Dependabot's are exempt.

## Review process

Pull requests are reviewed by the maintainer and by an automated reviewer ([CodeRabbit](https://coderabbit.ai)). Please address feedback from both where it applies.

## Documentation

The [README](README.md) is the entry point for humans. It explains what the repository is, how to set it up, how to find your way around it, and how to develop in it. This guide does not repeat that material, so keep setup and development details in the README.
The [docs index](docs/README.md) lists the rest:

- [`docs/design/`](docs/design/README.md) holds the design docs, which describe what the system is and how it works.
- [`docs/PROGRESS.md`](docs/PROGRESS.md) tracks where work stands.
- [`docs/QUESTIONS.md`](docs/QUESTIONS.md) logs the open questions that still need answers.
- [`docs/BACKLOG.md`](docs/BACKLOG.md) logs the open defects and gaps.
- [`docs/DECISIONS.md`](docs/DECISIONS.md) registers the standing decisions. The full record of each lives in the daily ledgers in [`docs/decisions/`](docs/decisions/README.md).

When you write or change documentation, follow [.claude/rules/documentation.md](.claude/rules/documentation.md). It defines how README.md, CLAUDE.md and everything under `docs/` are written, including the conventions for design docs in [`docs/design/`](docs/design/README.md).
