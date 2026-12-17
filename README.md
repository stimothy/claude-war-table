# claude-war-table

[![Lint](https://github.com/stimothy/claude-war-table/actions/workflows/lint.yml/badge.svg)](https://github.com/stimothy/claude-war-table/actions/workflows/lint.yml)

Project description: information to come.

## Getting started

Setup instructions will be added once the project's purpose and stack are
settled.

Prerequisites available today:

- [Node.js](https://nodejs.org/), which provides `npx` for running the
  Markdown linter. No install step is needed beyond Node.js itself.

## Repository layout

```text
.
├── README.md                 Entry point: what this is, setup, layout, development
├── CLAUDE.md                 Entry point for AI agents: workflow and conventions
├── AGENTS.md                 Points agents to CLAUDE.md
├── CONTRIBUTING.md           How to report issues and submit changes
├── CODE_OF_CONDUCT.md        Community standards (Contributor Covenant 2.1)
├── SECURITY.md               How to report a vulnerability
├── LICENSE                   MIT License
├── .markdownlint-cli2.jsonc  Markdown linter configuration
├── .editorconfig             Editor settings
├── .gitattributes            Git attribute settings
├── .gitignore                Ignored files
└── .github/
    ├── CODEOWNERS            Code ownership for review requests
    ├── dependabot.yml        Dependabot updates for GitHub Actions
    ├── pull_request_template.md
    ├── release.yml           Categories for generated release notes
    ├── ISSUE_TEMPLATE/       Issue forms: bug report, feature request
    └── workflows/
        ├── lint.yml          CI workflow that runs the Markdown linter
        ├── release-label.yml CI workflow that requires one release label per PR
        └── release.yml       Publishes a vX.Y.Z release when a PR is merged
```

## Development

### Linting

All Markdown files must pass
[markdownlint-cli2](https://github.com/DavidAnson/markdownlint-cli2).
Run it from the repository root:

```sh
npx markdownlint-cli2
```

To fix what can be fixed automatically, run:

```sh
npx markdownlint-cli2 --fix
```

Review the changes and fix any remaining errors by hand.
The rules are configured in `.markdownlint-cli2.jsonc`.

The `markdownlint` job in the `Lint` workflow runs the same check on every
pull request.

### Pull requests

Nobody pushes directly to `master`; all changes go through a pull request.
Each pull request must pass two required checks, `markdownlint` and
`release-label`, and its branch must be up to date with `master` before it can
be merged.

The `release-label` check requires exactly one release label:
`release:major` for breaking changes, `release:minor` for new features, and
`release:patch` for everything else.
Pull requests from bots, such as Dependabot, are exempt.

### Releases

When a pull request is merged to `master`, the `Release` workflow publishes a
semantic version release (`vX.Y.Z`).
The pull request's release label decides which part of the version is bumped.
Merged bot pull requests do not create a release.

## Contributing

Contributions are welcome.
Please read [CONTRIBUTING.md](CONTRIBUTING.md) before opening an issue or
pull request.
AI agents should start at [CLAUDE.md](CLAUDE.md) instead.

## Code of Conduct

This project follows a [Code of Conduct](CODE_OF_CONDUCT.md).
By participating, you agree to uphold it.

## Security

To report a vulnerability, see [SECURITY.md](SECURITY.md).
Do not open public issues for security problems.

## License

Released under the [MIT License](LICENSE).
