---
id: "Q0005"
area: Installer
question: What layout does the War Table take in an installed project, and what is the documentation rule's file name there?
rank: R3
priority: P2
raisedBy: Claude
createdAt: 2026-12-19T04:53:02Z
---

# The installed layout and the rule's file name

## Context

Every project that gets the War Table carries the same layout from then on. The paths are written into the war party's guide, the generalized documentation rule, the seeds and the installer, so the first three pull requests of the [study's split](../study/S0001-war-table-installer.md#changes) need the answer before they are written, and the fourth needs it too.

## Details

What must be decided is where each installed file goes in a target project and what the portable documentation rule is called. The agent files, the rule, the war party's information and the installer's record of what it installed all need a path, and so do the seeds in this repository, which are the files the installer writes only when missing.

The append-only decision ledgers in this repository link to `.claude/rules/documentation.md`, and those links can never be edited. The portable rule also has to be the same file here as in every target, so that there is one copy.

The rank is R3, because every installed project keeps the layout, which is settled by the Quartermaster's suggestion and a Proofmaster's attack. The priority is P2, because the first pull requests of the series cannot be written without it.

## Options

- **A: plain paths.** The agents go in `.claude/agents/<role>.md`. The portable rule stays at `.claude/rules/documentation.md`, and this repository's own additions move to `.claude/rules/documentation-this-repo.md`. The war party's guide and the installer's record go in `.claude/war-table/`. The seeds sit in `seed/` in this repository.
- **B: everything namespaced in subfolders,** such as `.claude/agents/war-table/` and `.claude/rules/war-table/documentation.md`. This avoids clashes with a target's own files, but it breaks the ledger links to the rule here, or leaves this repository with two copies of the rule.

The suggested decision is A. It keeps the append-only ledgers' links working and keeps one copy of the rule, and a clash in a target is handled like any other file the installer does not own, by asking the person.
