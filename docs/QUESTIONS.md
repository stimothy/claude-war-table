# Questions

This file is the log of open questions that must be answered for current or upcoming work, for humans and AI agents alike.
Each question's specification and details live in its own file in [questions/](questions/).
Only open questions are listed here. When a question is answered or withdrawn, its row and file are removed.
The ID cell of each row links to that question's file.
How questions are written and indexed is defined in [.claude/rules/documentation.md](../.claude/rules/documentation.md).

## Ranks

A question's rank says who settles it, from R1, which only the Commander settles, to R6, which any agent settles as a mechanical choice.
The ranks are the chain of command, which is defined in [Studies and decisions](design/0003-studies-and-decisions.md#the-chain-of-command).
In short, R1 and R2 questions are the Commander's alone, the Quartermaster may settle an R3 or R4 question once a Proofmaster has attacked the decision it suggests, and an agent settles an R5 or R6 question alone.
When more than one rank fits a question, the one nearest R1 counts.

In this repo the pull request workflow in [CLAUDE.md](../CLAUDE.md) is already approved and is not R1 or R2. That covers pushing a branch, opening, commenting on and merging a pull request, and the release that is generated on merge.

## Priorities

A question's priority says how urgently it needs an answer, judged by what it blocks. It says nothing about who decides, which is the rank's job.

| Priority | Meaning |
| --- | --- |
| P1 | It blocks all work, so nothing else can proceed. |
| P2 | It blocks the current work, though other work can continue. |
| P3 | It is needed before upcoming work starts. |
| P4 | No work is waiting on it yet. |

To choose a priority, ask these questions in order and take the first that fits:

1. Does it block all work, so that nothing else can proceed? It is P1.
2. Does it block the current work? It is P2.
3. Is it needed before upcoming work starts? It is P3.
4. Otherwise, it is P4.

When a question sits between two priorities, choose the higher one. Among open questions, the highest priority is settled first.

## Open questions

| ID | Area | Question | Rank | Priority | Raised By | Created At |
| --- | --- | --- | --- | --- | --- | --- |
| [Q0002](questions/Q0002-study-threshold-in-the-design-docs.md) | Design | The design docs have every request written up as a design study, while this repo's documentation rule requires one only for work that spans more than one pull request. Should the design docs, and so the Quartermaster's agent file, state that threshold themselves? | R3 | P2 | Claude | 2026-12-19T04:33:35Z |
| [Q0003](questions/Q0003-installer-language.md) | Installer | What should the installer be written in: POSIX sh, Bash, Node.js or Python? | R3 | P3 | Claude | 2026-12-19T04:53:02Z |
| [Q0004](questions/Q0004-installer-command-name-target-and-path.md) | Installer | What is the installer command called, what arguments does it take, and how does a person put it on their PATH? | R1 | P3 | Claude | 2026-12-19T04:53:02Z |
| [Q0005](questions/Q0005-installed-layout-and-rule-file-name.md) | Installer | What layout does the War Table take in an installed project, and what is the documentation rule's file name there? | R3 | P2 | Claude | 2026-12-19T04:53:02Z |
| [Q0006](questions/Q0006-form-of-the-war-partys-information.md) | Installer | In what form should the war party's information reach an installed project, given that its source is this repository's design docs and those must not be copied? | R3 | P2 | Claude | 2026-12-19T04:53:02Z |
| [Q0007](questions/Q0007-what-the-portable-rule-assumes.md) | Installer | What may the portable documentation rule assume about a project: a code host with pull requests, or nothing at all? | R3 | P2 | Claude | 2026-12-19T04:53:02Z |
| [Q0008](questions/Q0008-entry-points-in-a-target.md) | Installer | How far may the installer reach into a project's own entry points: CLAUDE.md, AGENTS.md, README.md and .claude/settings.json? | R3 | P2 | Claude | 2026-12-19T04:53:02Z |
| [Q0009](questions/Q0009-how-re-runs-treat-files.md) | Installer | How should a re-run of the installer treat files that exist, that the project edited, or that a newer version no longer ships? | R3 | P3 | Claude | 2026-12-19T04:53:02Z |
| [Q0010](questions/Q0010-how-this-repo-loads-its-agents.md) | Installer | How should this repository load its own agents from .claude/agents/ without a second copy that drifts from agents/? | R3 | P3 | Claude | 2026-12-19T04:53:02Z |
| [Q0011](questions/Q0011-a-check-for-the-installer.md) | Installer | Should the installer get its own check in CI, should that check be required, and may a tool such as shellcheck be added for it? | R1 | P3 | Claude | 2026-12-19T04:53:02Z |
