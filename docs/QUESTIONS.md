# Questions

This file is the log of open questions that must be answered for current or upcoming work, for humans and AI agents alike.
Each question's specification and details live in its own file in [questions/](questions/).
Only open questions are listed here. When a question is answered, its row and file are removed.
The ID cell of each row links to that question's file.
How questions are written and indexed is defined in [.claude/rules/documentation.md](../.claude/rules/documentation.md).

## Priorities

A question's priority reflects how important its decision is and how hard that decision would be to undo, not what work it blocks.
The priority also sets who answers it: only the maintainer answers P1 questions, while an AI agent may answer P2 to P4 questions when needed.

| Priority | Decision |
| --- | --- |
| P1 | Hard to undo, because undoing it would take more than about an hour of work. It also covers anything the maintainer owns: security, the project's direction and taste, adding or upgrading dependencies, and actions whose effects leave the system, such as deletions, releases and deploys. The release that is generated automatically when a pull request merges is the exception: it is not P1 and needs no maintainer approval. |
| P2 | A key decision that can be undone with up to about an hour of work. |
| P3 | A decision that shapes behavior or design but can be undone in minutes. |
| P4 | A minor choice, such as wording, naming or formatting, that can be undone in minutes with no effect beyond the change itself. |

To choose a priority, ask these questions in order and take the first that fits:

1. Does the decision involve security, the project's direction or taste, a dependency, or an action whose effects leave the system (a deletion, release or deploy, other than the automatic release on merge), or would undoing it take more than about an hour? It is P1.
2. Is it a key decision that would take up to about an hour to undo? It is P2.
3. Does it shape behavior or design, while undoing it takes only minutes? It is P3.
4. Otherwise, it is P4.

When a question sits between two priorities, choose the higher one.

## Open questions

There are no open questions yet.

| ID | Area | Question | Priority | Raised By | Created At |
| --- | --- | --- | --- | --- | --- |
