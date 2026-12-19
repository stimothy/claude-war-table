---
id: "Q0004"
area: Installer
question: What is the installer command called, what arguments does it take, and how does a person put it on their PATH?
rank: R1
priority: P3
raisedBy: Claude
createdAt: 2026-12-19T04:53:02Z
---

# The installer's command name, target and PATH

## Context

The installer is a command a person puts on their PATH and runs in any repository, as [D0026](../decisions/2026-12-19.md#d0026-installer-on-the-path-updated-by-re-running) records. The root `README.md` must tell a person exactly what to type, so the name, the arguments and the PATH steps must be fixed before the installer pull request, the fourth of the [study's split](../study/S0001-war-table-installer.md#changes), can be written.

## Details

Three things must be decided: the command's name, how it is told which project to install into, and how it reaches the PATH.

The rank is R1, because the name is what the Commander types in every project, which is a matter of taste, and the PATH set-up is on the Commander's own machine. The priority is P3, because the answer is needed before the installer pull request starts.

## Options

For the name:

- **A: `war-table`.**
- **B: `claude-war-table`,** matching the repository.
- **C: `war-table-install`.**

For the target:

- **A: an optional path that defaults to the current directory,** which must be the top level of a git work tree. The command also refuses `/` and the home directory, and prints what it will do before writing. A `--dry-run` option prints the plan and writes nothing.
- **B: a required path,** which is harder to misuse but longer to type.

For the PATH:

- **A: add the clone's `bin/` folder to `PATH` in the shell profile.** Keeping the command alone in `bin/` exposes nothing else from the repository.
- **B: link `bin/war-table` into a folder already on the PATH,** such as `~/.local/bin`. The command then resolves its own real location to find the files it copies.

The README can give both PATH methods. The installer itself never writes to the PATH.

The suggested decision is the name `war-table` in `bin/`, the target defaulting to the current directory with the checks above, and the README giving both PATH methods, with A first.
