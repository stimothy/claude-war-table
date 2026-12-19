---
id: "Q0008"
area: Installer
question: "How far may the installer reach into a project's own entry points: CLAUDE.md, AGENTS.md, README.md and .claude/settings.json?"
rank: R3
priority: P2
raisedBy: Claude
createdAt: 2026-12-19T04:53:02Z
---

# Entry points in a target

## Context

A project's agents and people need a way to find the War Table, but a project's `CLAUDE.md` and `README.md` are its own. The third and fourth pull requests of the [study's split](../study/S0001-war-table-installer.md#changes), which write the seeds and the installer, need to know what the installer may write there.

## Details

What must be decided is what the installer does with `CLAUDE.md`, `AGENTS.md`, `README.md` and `.claude/settings.json` in a target. One constraint comes from Claude Code: it reads an `AGENTS.md` only when there is no `CLAUDE.md` in the working directory or above it, unless a `CLAUDE.md` imports it, so adding a `CLAUDE.md` to a project that relies on `AGENTS.md` silently stops Claude Code from reading that `AGENTS.md`. Another comes from [D0022](../decisions/2026-12-19.md#d0022-agent-files-by-instruction-only): the installer adds no setting that restricts or changes how agents run.

The rank is R3, because it decides how far the installer reaches into a project's own files. The priority is P2, because the seeds cannot be written without it.

## Options

- **A: seed only when missing.** The installer seeds `CLAUDE.md` and `AGENTS.md` only when they are missing, and the seeded `CLAUDE.md` imports an existing `AGENTS.md`. It never edits an existing `CLAUDE.md` or `README.md`, and prints suggested lines instead. It never writes `.claude/settings.json`.
- **B: as A, but append a marked block** to an existing `CLAUDE.md` after asking, and update that block on re-runs. It keeps the pointer current, but it edits a file the project owns on every run.
- **C: touch no entry point at all,** and leave them to the Quartermaster's first session.
- **D: as A, and also set `"agent": "quartermaster"` in `.claude/settings.json`.** This makes every session in the project a Quartermaster, which the Commander may not want in every project, and adds a settings file the design says the agents do without.

The suggested decision is A. It never edits a file the project owns, and it does not hide an existing `AGENTS.md`.
