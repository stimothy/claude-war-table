# claude-war-table

[![Lint](https://github.com/stimothy/claude-war-table/actions/workflows/lint.yml/badge.svg)](https://github.com/stimothy/claude-war-table/actions/workflows/lint.yml)

The Claude War Table is a way of building software with a team of Claude agents that one person, the Commander, leads. Each agent has a single role: one builds a change, others try to break it, and another checks whether what they found is real. The Commander talks to one agent only and decides what is theirs to decide. This repo holds the War Table's design as documents, covering its roles, its process and its records, and an agent file for each role, written from that design, in [agents/](agents/).

## Finding your way around

- [Architecture](docs/design/0001-architecture.md) is where to start. It names the parts of the War Table and shows the whole process in one diagram.
- [Process](docs/design/0002-process.md) follows a piece of work from the Commander's request to the last merged change.
- [War party](docs/design/0009-war-party.md) introduces each agent and the rules they all share.
- [Documentation system](docs/design/0020-documentation-system.md) explains how the documents are organized, and why.
- [agents/](agents/) holds one agent file per role, and [Agent files](docs/design/0021-agent-files.md) explains how they are written and run. The [war party's guide](.claude/war-table/README.md) sums up the War Table for the people and agents of a project that uses it, and is written from the design docs in the same way.
- [Decisions](docs/DECISIONS.md) lists the standing decisions, and [progress](docs/PROGRESS.md) shows where work stands.

The [docs index](docs/README.md) lists all other documentation.

## Getting started

[Node.js](https://nodejs.org/) is the only prerequisite today. It provides `npx`, which runs the Markdown linter.
There is no installer yet for putting the agent files into another project. One that installs them at the project level is the next planned piece of work, starting with a design study.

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
