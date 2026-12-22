# Questions

This file is the log of open questions that must be answered for current or upcoming work, for humans and AI agents alike.
Each question's specification and details live in its own file in [questions/](questions/).
Only open questions are listed here. When a question is answered or withdrawn, its row and file are removed.
The ID cell of each row links to that question's file.
How questions are written and indexed is defined in [.claude/rules/documentation.md](../.claude/rules/documentation.md).

## Ranks

A question's rank says who settles it, from R1, which only the Commander settles, to R6, which any agent settles as a mechanical choice.
The ranks are the chain of command, which is defined in [Studies and decisions](design/0003-studies-and-decisions.md#the-chain-of-command).
In short, R1 and R2 questions are the Commander's alone. An R4 question waits in the Commander's queue until its date. The Quartermaster may settle an R3 question, or an R4 question whose date has passed, only once it has run out of decided work, and only if a fresh Proofmaster attacking the decision it suggests agrees within two rounds. An agent settles an R5 or R6 question alone.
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
| [Q0012](questions/Q0012-where-the-records-of-work-without-a-study-land.md) | Design | For work that needs no design study, which pull request carries its question files and decision records: the change's own, or a pull request of the Quartermaster's before the change is built? | R3 | P3 | Quartermaster | 2026-12-19T05:23:32Z |
| [Q0013](questions/Q0013-lint-the-installed-code-conventions.md) | Checks | Should the two folders of installed code conventions be left out of the Markdown lint, as the conventions' own guide advises, or stay linted? | R1 | P4 | Proofmaster | 2026-12-22T20:02:40Z |
