# Questions

This file is the log of open questions that must be answered for current or upcoming work, for humans and AI agents alike.
Each question's specification and details live in its own file in [questions/](questions/).
Only open questions are listed here. When a question is answered or withdrawn, its row and file are removed.
The ID cell of each row links to that question's file.
How questions are written and indexed is defined in [.claude/rules/documentation.md](../.claude/rules/documentation.md).

## Priorities

A question's priority reflects how important its decision is and how hard that decision would be to undo, not what work it blocks.
The priority also sets who answers it: only the maintainer answers P1 questions, while an AI agent may answer P2 to P4 questions when needed.

| Priority | Decision |
| --- | --- |
| P1 | Hard to undo, because undoing it would take more than about an hour of work. It also covers anything the maintainer owns: security, the project's direction and taste, adding, upgrading or removing dependencies, and actions outside the repository that cannot be taken back, such as deletions, manual releases and deploys. The pull request workflow in CLAUDE.md is the exception and is not P1. That covers pushing a branch, opening, commenting on and merging a pull request, and the release generated on merge. |
| P2 | A decision that shapes behavior or design and takes more than a few minutes, up to about an hour, to undo. |
| P3 | A decision that shapes behavior or design and can be undone in a few minutes. |
| P4 | A minor choice, such as wording, naming or formatting, that can be undone in a few minutes with no effect beyond the change itself. |

To choose a priority, ask these questions in order and take the first that fits:

1. Does the decision involve security, the project's direction or taste, adding, upgrading or removing a dependency, or an action outside the repository that cannot be taken back (such as a deletion, manual release or deploy), or would undoing it take more than about an hour? It is P1. The pull request workflow in CLAUDE.md is not P1.
2. Would undoing it take more than a few minutes, up to about an hour? It is P2.
3. Does it shape behavior or design? It is P3.
4. Otherwise, it is P4.

When a question sits between two priorities, choose the higher one.

## Open questions

There are no open questions yet.

| ID | Area | Question | Priority | Raised By | Created At |
| --- | --- | --- | --- | --- | --- |
