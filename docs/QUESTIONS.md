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
| P1 | Hard to undo, or owned by the maintainer: security, the project's direction and taste, and adding or upgrading dependencies. |
| P2 | A key decision that is costly to undo, because reversing it would mean rework across several parts of the system. |
| P3 | A decision that matters but is contained, so reversing it takes a modest amount of work in one area. |
| P4 | An easy decision that can be undone quickly, with no effect beyond the change itself. |

To choose a priority, ask these questions in order and take the first that fits:

1. Does the decision involve security, the project's direction or taste, or a dependency, or would it be hard to undo? It is P1.
2. Would undoing it mean rework across several parts of the system? It is P2.
3. Would undoing it take real but contained work in one area? It is P3.
4. Otherwise, it is P4.

When a question sits between two priorities, choose the higher one.

## Open questions

There are no open questions yet.

| ID | Area | Question | Priority | Raised By | Created At |
| --- | --- | --- | --- | --- | --- |
