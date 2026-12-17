# claude-war-table

[![Lint](https://github.com/stimothy/claude-war-table/actions/workflows/lint.yml/badge.svg)](https://github.com/stimothy/claude-war-table/actions/workflows/lint.yml)

Claude War Table defines a team of Claude agents that a human, the [commander](docs/design/0002-commander.md), leads through an agent called the Quartermaster, together with a docs system for design, progress, questions, backlog and decisions.
The commander uses it in other projects, where the format and structure carry over and each project keeps its own content.
Installation is still to come.

The [docs index](docs/README.md) lists all other documentation, including the design docs that describe what the system is and how it works.

## Getting started

[Node.js](https://nodejs.org/) is the only prerequisite today. It provides `npx`, which runs the Markdown linter.
Setup instructions will be added once the installation is defined.

## Development

Lint all Markdown before opening a pull request:

```sh
npx markdownlint-cli2          # check
npx markdownlint-cli2 --fix    # auto-fix what it can
```

- Nobody pushes to `master`; every change is made on a branch named `<type>/<short-kebab-summary>` and goes through a pull request. Pull requests are squash-merged, and their titles follow [Conventional Commits](https://www.conventionalcommits.org/), whose type, such as `docs` or `fix`, also starts the branch name.
- Two checks are required: `markdownlint` and `release-label`. The branch must be up to date with `master`, which you do by rebasing onto it and pushing with `git push --force-with-lease`.
- Each pull request needs exactly one label: `release:major` (breaking), `release:minor` (feature) or `release:patch` (everything else).
- Every merged pull request except a bot's publishes a `vX.Y.Z` release, and its label picks the bump.

## Community

- [Contributing](CONTRIBUTING.md): how to report issues and submit changes.
- [Code of Conduct](CODE_OF_CONDUCT.md)
- [Security](SECURITY.md): report vulnerabilities privately.
- [License](LICENSE): MIT.

AI agents start at [CLAUDE.md](CLAUDE.md).
