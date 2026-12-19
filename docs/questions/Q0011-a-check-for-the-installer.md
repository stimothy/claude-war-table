---
id: "Q0011"
area: Installer
question: Should the installer get its own check in CI, should that check be required, and may a tool such as shellcheck be added for it?
rank: R1
priority: P3
raisedBy: Claude
createdAt: 2026-12-19T04:53:02Z
---

# A check for the installer

## Context

The installer writes into other projects, and this repository has no test tooling, only `npx markdownlint-cli2`. The installer pull request, the fourth of the [study's split](../study/S0001-war-table-installer.md#changes), would need a check if one is wanted, so the answer is needed before it starts.

## Details

What must be decided is whether the installer gets a check and what that check is. The installer would have a `--check` mode that verifies every file it ships is self-contained and that the installed copies match their sources, and an end-to-end run, installing into an empty temporary git repository, re-running, and confirming the second run changes nothing, is possible by hand or in a workflow.

The rank is R1, because adding a check, choosing whether it is required and adding a tool such as `shellcheck` are the Commander's. The priority is P3, because the answer is needed before the installer pull request starts, if a check is wanted.

## Options

- **A: no new check.** The `--check` mode and an end-to-end run by hand are both listed in `CLAUDE.md` and done in every pull request that touches the installer or its files.
- **B: a new workflow job** that runs `--check` and an end-to-end install and re-run in a temporary repository, not required at first.
- **C: as B, and required.**
- **D: as B or C, with `shellcheck` added.** It is a new tool.

The suggested decision is B. It catches drift between `agents/` and `.claude/agents/` and a broken installer on every pull request, without changing which checks gate a merge until it has proved stable.
