---
id: "G0003"
area: Design
summary: "The design docs do not define several mechanisms the agents need: who creates each worktree and how, where a job's folder lives, how the Quartermaster checks usage limits, and how it waits for checks in the background."
priority: C2
foundBy: Quartermaster
createdAt: 2026-12-19T04:33:35Z
---

# Mechanisms for running the agents are undefined

## Impact

The process depends on these mechanisms at every change, so the Quartermaster has to work each one out afresh in every session, and different sessions may do it differently.
Getting worktrees wrong is costly: all worktrees share one repository, and an agent working in the wrong place can damage another agent's work.
The agent files are written from the design docs and invent nothing, so they leave these mechanisms undefined too, and a project that installs the agents gets no instruction for them.

## Details

The following are named in the design docs but never defined.

- **Worktrees.** [Build and review](../design/0004-build-and-review.md#the-build) says the Quartermaster starts each Forgemaster in its own worktree and on its own branch, but not who creates the worktree or how. The [Proofmaster](../design/0015-proofmaster.md#what-it-never-does), [Raider](../design/0016-raider.md#what-it-never-does) and [Assayer](../design/0017-assayer.md#what-it-never-does) docs let a reviewer break code only in "its own worktree or scratch folder", but no doc says whether a reviewer is given a worktree.
- **The job's folder.** The [war party](../design/0009-war-party.md#files-and-handoffs) doc gives each change a folder outside the repository, but not where it lives, who creates it, or how it is named.
- **Usage limits.** [Process](../design/0002-process.md#usage-limits) has the Quartermaster check how much of the usage limits is used before each new piece of work, but not how.
- **Waiting for checks.** [Pull request and merge](../design/0005-pull-request-and-merge.md#waiting-for-checks) has the Quartermaster wait in the background, with a time limit, until every check has run and finished, but not how it waits or what the limit is.

What is wanted is a definition of each, in the design docs and then in the agent files, that works in any project the War Table is installed into.

## Proposed fix

- Define each mechanism in the design doc that names it, and carry it into the Quartermaster's agent file and, for worktrees, the reviewers' files. Some may be best settled together with the installer, which decides what a project gets.
- The choices behind them, such as where job folders live outside the repository, touch the boundary every agent shares, so some may be the Commander's to decide.
