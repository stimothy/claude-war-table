---
id: "Q0010"
area: Installer
question: How should this repository load its own agents from .claude/agents/ without a second copy that drifts from agents/?
rank: R3
priority: P3
raisedBy: Claude
createdAt: 2026-12-19T04:53:02Z
---

# How this repository loads its own agents

## Context

[D0022](../decisions/2026-12-19.md#d0022-agent-files-by-instruction-only) keeps the agent files in `agents/` at the root of this repository, and [D0023](../decisions/2026-12-19.md#d0023-installer-scope) says that once the installer lands, the Commander starts work here by launching the Quartermaster with `claude --agent quartermaster`. Claude Code loads project agents from `.claude/agents/`, so this repository must load its own agents from there. The last pull request of the [study's split](../study/S0001-war-table-installer.md#changes) needs the answer.

## Details

What must be decided is how `.claude/agents/` comes to hold the agents here. The documentation rule and the war party's guide already live at the paths they are installed to, so only the agent files are in question. The answer must not leave two copies of each agent file that drift apart.

The rank is R3, because it decides how this repository is worked on from now on. The priority is P3, because it is needed before the last pull request of the series, not before the first ones.

## Options

- **A: run the installer on this repository and commit the copies.** There are two copies of each agent file, but the installer's `--check` mode fails when they differ, and every change to an agent file is followed by a re-run in the same pull request. It also uses the installer on a real project at every change.
- **B: make `.claude/agents` a symlink to `../agents`.** There is one copy and nothing to keep in step. But Claude Code documents symlinks only for rules, so this depends on undocumented behavior, and a symlink checked out on Windows without symlink support becomes a plain text file.
- **C: move the source to `.claude/agents/`.** There is one copy and loading is documented. But it changes where D0022 put the agent files, which the Commander chose.

The suggested decision is A. It relies only on documented behavior and tests the installer on a real project at every change.
