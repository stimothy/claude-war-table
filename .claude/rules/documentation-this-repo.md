---
paths:
  - "CLAUDE.md"
  - ".claude/CLAUDE.md"
  - "AGENTS.md"
  - "README.md"
  - "docs/**"
  - "seed/**"
---

# Documentation rules for this repository

This file holds this repository's own additions to the [documentation rules](documentation.md), and is this repository's own documentation rule. Read the two together: every rule in the documentation rules applies here, and where the two differ, this file governs.
The documentation rules are written so that they hold in any project the War Table is installed in, and can be installed into other projects as they are. This file is never installed into another project.
This repository is where the documentation rules are written, so here a change to them is made in `documentation.md` itself, and only what is particular to this repository goes in this file. This changes the documentation rules' statement that a project does not edit them and keeps such changes in its own documentation rule.

The files under `seed/` are covered here but not by the documentation rules' own `paths`, so read the [documentation rules](documentation.md) too before editing a seed.

## The design behind the rules

The design of the documentation system, and the reasons for its shape, are in [Documentation system](../../docs/design/0020-documentation-system.md).

In this repository, ranks are defined by the [chain of command](../../docs/design/0003-studies-and-decisions.md#the-chain-of-command) in the design docs, and summarized in the [Ranks section of `docs/QUESTIONS.md`](../../docs/QUESTIONS.md#ranks).
Question priorities, `P1` to `P4`, are defined in the [Priorities section of `docs/QUESTIONS.md`](../../docs/QUESTIONS.md#priorities), and backlog priorities, `C1` to `C4`, in the [Priorities section of `docs/BACKLOG.md`](../../docs/BACKLOG.md#priorities).
These definitions change the documentation rules' "Who decides" section and the `rank` and `priority` keys of questions and backlog items, which define ranks and priorities by the war party's guide. The guide is written from the same sources, so the two agree.

The Scout's part in writing a study for a large topic is described in [the Scout doc](../../docs/design/0011-scout.md).

## Entry points

In this repository, `CLAUDE.md` holds the instructions, and `AGENTS.md` stays a pointer to `CLAUDE.md` and holds no instructions of its own.
This narrows the documentation rules' Entry points rule that either `CLAUDE.md` or `AGENTS.md` may hold the instructions.

## Pull requests and the default branch

The default branch of this repository is `master`.
Pull requests are squash merged, so the change and its docs land together in one commit on `master`.

## Keeping docs in sync

Besides the docs the documentation rules list, update `CONTRIBUTING.md` in the same pull request when the change affects it.

Some files in this repository are written from the design docs, and change with them:

- The agent files in `agents/` are written from the design docs, so a change to a design doc also updates every agent file it affects.
- The war party's guide at [.claude/war-table/README.md](../war-table/README.md) is written from the design docs and from the Priorities sections of `docs/QUESTIONS.md` and `docs/BACKLOG.md`. A change to any of those that changes what the guide says updates the guide in the same pull request. Its sections on the installer are written from [the installer's design doc](../../docs/design/0022-installer.md).
- This repository installs the War Table on itself, so `.claude/agents/` holds copies of `agents/` that the installer writes, and `bin/war-table --check` fails when a copy differs from its source.

The installer copies the agent files, the guide and `documentation.md` into other projects as they are, so `bin/war-table --check` fails when one of them links into `docs/design/`, links outside the files the installer puts in a project, or names an ID of this repository's records outside code.

## Seeds

A seed in `seed/` follows the documentation rules for the file it becomes in an installed project. For example, `seed/docs/README.md` follows the rules for the docs index.
Write a seed's links relative to the path it is installed at, not to where it sits in `seed/`. `bin/war-table --check` fails when one does not land on a file the installer puts in a project.
A seed may hold the token `WAR_TABLE_INSTALLED_AT` where the file it becomes holds a UTC timestamp, such as `createdAt` and `updatedAt` and their index cells, because the installer replaces it with the time of the install. This changes, for seeds only, the documentation rules' requirement that those values are UTC timestamps.

## Progress

Finished work leaves `docs/PROGRESS.md` in the pull request that lands it on `master`, because the generated release notes record landed work.

## Decision ledgers

- Entries D0001 to D0007, in the [2026-12-17 ledger](../../docs/decisions/2026-12-17.md), predate the rule that an entry's Decision line holds the same one or two short sentences as the registry. They keep their longer Decision lines, because ledgers are append-only, so only their registry rows are shortened.
- There are two exceptions to the append-only rule, each made once, on the Commander's explicit instruction: [D0010](../../docs/decisions/2026-12-18.md#d0010-the-commander), which renamed the Commander's title inside existing entries, and [D0039](../../docs/decisions/2026-12-19.md#d0039-records-name-an-agent-by-its-role), which changed the Decided By line of each entry an agent had decided, so that it names the agent's role.
- The entry subsections repeat across entries, so `.markdownlint-cli2.jsonc` sets MD024 to `siblings_only`.
