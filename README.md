# claude-war-table

[![Lint](https://github.com/stimothy/claude-war-table/actions/workflows/lint.yml/badge.svg)](https://github.com/stimothy/claude-war-table/actions/workflows/lint.yml)

Project description: to come.

The [docs index](docs/README.md) lists all documentation: the design docs describe what the system is and how it works, [docs/PROGRESS.md](docs/PROGRESS.md) tracks where work stands, and [docs/DECISIONS.md](docs/DECISIONS.md) registers the standing decisions.
Two logs hold what is still open: [docs/QUESTIONS.md](docs/QUESTIONS.md) lists the questions that need answers, and [docs/BACKLOG.md](docs/BACKLOG.md) lists the defects and gaps.

## Getting started

[Node.js](https://nodejs.org/) is the only prerequisite today. It provides `npx`, which runs the Markdown linter.
Setup instructions will be added once the project's purpose and stack are settled.

## Development

Lint all Markdown before opening a pull request:

```sh
npx markdownlint-cli2          # check
npx markdownlint-cli2 --fix    # auto-fix what it can
```

- Nobody pushes to `master`; every change goes through a pull request.
- Two checks are required: `markdownlint` and `release-label`. The branch must be up to date with `master`.
- Each pull request needs exactly one label: `release:major` (breaking), `release:minor` (feature) or `release:patch` (everything else). Bot pull requests are exempt.
- Every merge to `master` publishes a `vX.Y.Z` release, and the label picks the bump.

## Community

- [Contributing](CONTRIBUTING.md): how to report issues and submit changes.
- [Code of Conduct](CODE_OF_CONDUCT.md)
- [Security](SECURITY.md): report vulnerabilities privately.
- [License](LICENSE): MIT.

AI agents start at [CLAUDE.md](CLAUDE.md).
