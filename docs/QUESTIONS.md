# Questions

This file is the log of open questions that must be answered for current or upcoming work, for humans and AI agents alike.
Each question's specification and details live in its own file in [questions/](questions/).
Only open questions are listed here. When a question is answered or withdrawn, its row and file are removed.
The ID cell of each row links to that question's file.
How questions are written and indexed is defined in [.claude/rules/documentation.md](../.claude/rules/documentation.md).

## Ranks

A question's rank reflects how heavy its decision is and how hard that decision would be to undo.
The rank also sets who answers it: only the commander answers R1 questions, while an AI agent may answer R2 to R4 questions when needed.

| Rank | Decision |
| --- | --- |
| R1 | A decision only the commander makes. The canonical list is in [What only the commander decides](design/0002-commander.md#what-only-the-commander-decides). In short, it covers security, the project's direction and taste, anything hard to undo (more than about an hour of work, including deletions), work outside the project, publishing and deploying, adding, upgrading or removing dependencies, checks, and stalemates and repeated failures. The pull request workflow in CLAUDE.md is not R1, and neither is the release that GitHub Actions generates on merge. |
| R2 | A decision that shapes behavior or design and takes more than a few minutes, up to about an hour, to undo. |
| R3 | A decision that shapes behavior or design and can be undone in a few minutes. |
| R4 | A minor choice, such as wording, naming or formatting, that can be undone in a few minutes with no effect beyond the change itself. |

To choose a rank, ask these questions in order and take the first that fits:

1. Is the decision on the commander's list in [What only the commander decides](design/0002-commander.md#what-only-the-commander-decides)? It is R1. The pull request workflow in CLAUDE.md is not R1.
2. Would undoing it take more than a few minutes, up to about an hour? It is R2.
3. Does it shape behavior or design? It is R3.
4. Otherwise, it is R4.

When a question sits between two ranks, choose the higher one.

## Priorities

A question's priority reflects how urgently an answer is needed for work to move on. It depends on what the question blocks and is independent of the rank.

| Priority | Meaning |
| --- | --- |
| P1 | Blocks all work, so nothing else can proceed. |
| P2 | Blocks the current work, though other work can continue. |
| P3 | Needed before upcoming work starts. |
| P4 | No work is waiting on it yet. |

To choose a priority, ask these questions in order and take the first that fits:

1. Can no work proceed until it is answered? It is P1.
2. Does it block the current work? It is P2.
3. Is it needed before upcoming work starts? It is P3.
4. Otherwise, it is P4.

When a question sits between two priorities, choose the higher one.

## Open questions

There are no open questions yet.

| ID | Area | Question | Rank | Priority | Raised By | Created At |
| --- | --- | --- | --- | --- | --- | --- |
