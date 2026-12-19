# claude-war-table

[![Lint](https://github.com/stimothy/claude-war-table/actions/workflows/lint.yml/badge.svg)](https://github.com/stimothy/claude-war-table/actions/workflows/lint.yml)

The Claude War Table is a way of building software with a team of Claude agents that one person, the Commander, leads. Each agent has a single role: one builds a change, others try to break it, and another checks whether what they found is real. The Commander talks to one agent only and decides what is theirs to decide. This repo holds the War Table's design as documents, covering its roles, its process and its records, and an agent file for each role, written from that design, in [agents/](agents/).

## Finding your way around

- [Architecture](docs/design/0001-architecture.md) is where to start. It names the parts of the War Table and shows the whole process in one diagram.
- [Process](docs/design/0002-process.md) follows a piece of work from the Commander's request to the last merged change.
- [War party](docs/design/0009-war-party.md) introduces each agent and the rules they all share.
- [Documentation system](docs/design/0020-documentation-system.md) explains how the documents are organized, and why.
- [Installer](docs/design/0022-installer.md) explains how the `war-table` command installs the War Table into a project and updates it there.
- [agents/](agents/) holds one agent file per role, and [Agent files](docs/design/0021-agent-files.md) explains how they are written and run. The [war party's guide](.claude/war-table/README.md) sums up the War Table for the people and agents of a project that uses it, and is written from the design docs in the same way.
- [Decisions](docs/DECISIONS.md) lists the standing decisions, and [progress](docs/PROGRESS.md) shows where work stands.

The [docs index](docs/README.md) lists all other documentation.

## Installing the War Table

The `war-table` command installs the War Table into a project, and running it again updates it there. It is a shell script that runs on macOS and Linux, and [Git](https://git-scm.com/) is its only prerequisite.

Clone this repository once, somewhere you keep it:

```sh
git clone https://github.com/stimothy/claude-war-table.git ~/claude-war-table
```

Then put the command on your PATH in one of two ways. Either add the clone's `bin/` folder to `PATH` in your shell profile, such as `~/.zshrc` or `~/.bashrc`:

```sh
export PATH="$HOME/claude-war-table/bin:$PATH"
```

The change takes effect in a new terminal, or run the same line in the current one.

Or link the command into a folder that is already on your PATH, such as `~/.local/bin`:

```sh
ln -s ~/claude-war-table/bin/war-table ~/.local/bin/war-table
```

The command never changes your PATH or your shell profile itself.

To install the War Table into a project, go to the top folder of its git repository and run the command:

```sh
cd ~/projects/my-project
war-table --dry-run    # print what it would do, and write nothing
war-table
```

It also takes the project's path as an argument. It refuses a folder that is not the top level of a git work tree, the root folder and the home directory, and it prints what it will do before it writes anything. Review what it wrote with `git status` and commit it. If the project's ignore rules cover `.claude/`, `git status` does not list those files and `git status --ignored` does, and they must be left out of the ignore rules to be committed.

To update a project, update the clone with `git pull`, then run `war-table` again in the project. It installs the version the clone holds, so to stay on a fixed version, check out one of the release tags in the clone instead.

It writes the agent files into `.claude/agents/`, the documentation rule into `.claude/rules/documentation.md`, and the war party's guide into `.claude/war-table/`, and it updates them on every run. It seeds whatever records under `docs/` are missing, and a `CLAUDE.md` and an `AGENTS.md` only when the project has no entry point for agents at all. It records what it installed in `.claude/war-table/installed.txt`. It never edits an existing `CLAUDE.md`, `AGENTS.md` or `README.md`, never writes a settings file, hook or permission rule, and never overwrites a file it did not install, or one you edited, unless you say so when it asks. [Installer](docs/design/0022-installer.md) describes exactly how it decides each file.

Once it has run, start the Quartermaster in the project, and bring it your request:

```sh
claude --agent quartermaster
```

The [war party's guide](.claude/war-table/README.md) that the installer put in the project explains the rest.

## Development

[Node.js](https://nodejs.org/) is needed only to lint. It provides `npx`, which runs the Markdown linter. Lint all Markdown before opening a pull request:

```sh
npx markdownlint-cli2          # check
npx markdownlint-cli2 --fix    # auto-fix what it can
```

After changing `agents/`, `seed/`, `.claude/rules/documentation.md` or anything in `.claude/war-table/`, commit the change, run `bin/war-table .` in the clone and commit what it writes, because `bin/war-table --check` compares this repository's own installed copy.

Then run the installer's check and its end-to-end test, which need only Git and a POSIX shell. They apply to a change to the installer, or to any file it ships:

```sh
bin/war-table --check          # check the files the installer ships
scripts/test-war-table.sh      # install into throwaway repositories and check the results
```

- Nobody pushes to `master`; every change is made on a branch named `<type>/<short-kebab-summary>` and goes through a pull request. Pull requests are squash-merged, and their titles follow [Conventional Commits](https://www.conventionalcommits.org/), whose type, such as `docs` or `fix`, also starts the branch name.
- Two checks are required: `markdownlint` and `release-label`. The `installer` check, which checks and tests the installer, and the `shellcheck` check, which lints every shell script, also run on every pull request, and are not required. The branch must be up to date with `master`, which you do by rebasing onto it and pushing with `git push --force-with-lease`.
- Each pull request needs exactly one label: `release:major` (breaking), `release:minor` (feature) or `release:patch` (everything else).
- Every merged pull request except a bot's publishes a `vX.Y.Z` release, and its label picks the bump.

## Community

- [Contributing](CONTRIBUTING.md): how to report issues and submit changes.
- [Code of Conduct](CODE_OF_CONDUCT.md)
- [Security](SECURITY.md): report vulnerabilities privately.
- [License](LICENSE): MIT.

AI agents start at [CLAUDE.md](CLAUDE.md).
