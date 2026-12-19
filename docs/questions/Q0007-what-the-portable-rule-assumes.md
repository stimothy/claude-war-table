---
id: "Q0007"
area: Installer
question: "What may the portable documentation rule assume about a project: a code host with pull requests, or nothing at all?"
rank: R3
priority: P2
raisedBy: Claude
createdAt: 2026-12-19T04:53:02Z
---

# What the portable rule assumes about a project

## Context

[D0023](../decisions/2026-12-19.md#d0023-installer-scope) has the documentation rule generalized so that it can be copied from project to project. The rule is now written for this repository: it names `master`, squash merges, GitHub issues and logins, and markdownlint. The second pull request of the [study's split](../study/S0001-war-table-installer.md#changes), which generalizes the rule, needs the answer.

## Details

What must be decided is how far the portable rule goes in being neutral about the project it lands in, and whether this repository's own records are changed to match. The rule must say the same thing in every project, so whatever it assumes is assumed everywhere.

The War Table's process already relies on pull requests and required checks, so a rule that pretends otherwise would be vaguer without helping any project that exists.

The rank is R3, because it sets the conventions of every installed project. The priority is P2, because the pull request that generalizes the rule cannot be written without it.

## Options

- **A: host-neutral wording throughout.** It says "the default branch" and "the project's repository host", and names no merge method or linter.
- **B: keep GitHub as a stated assumption,** said once. It says "the default branch" only for the branch name, and keeps the principle that a change and its docs land in the same pull request without naming a merge method.
- **C: as A, and also remove the system text from this repository's own `docs/QUESTIONS.md` and `docs/BACKLOG.md`** in favor of links to the war party's guide, so that this repository looks exactly like an installed project.

The suggested decision is B for the rule, because the process already assumes a host with pull requests and required checks. C's change to this repository's own records is optional, and the study suggests leaving them as they are for now.
