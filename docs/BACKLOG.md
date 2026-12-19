# Backlog

This file is the log of open defects and gaps, for humans and AI agents alike.
A defect (`B`) is something that does not work as intended. A gap (`G`) is something missing that is needed.
Each item's details live in its own file in [backlog/](backlog/).
Only open items are listed here. When an item is fixed, or will not be fixed, its row and file are removed.
The ID cell of each row links to that item's file.
This log is public, so an undisclosed security vulnerability never goes here: it is reported privately, as described in [SECURITY.md](../SECURITY.md).
How the backlog is written and indexed is defined in [.claude/rules/documentation.md](../.claude/rules/documentation.md).

## Priorities

A defect's or gap's priority reflects how important it is and how much it affects the project or its users.

| Priority | Impact |
| --- | --- |
| C1 | Critical: a security issue that is already public, data loss, or something broken with no workaround. |
| C2 | High: a key workflow or feature is badly impaired, and any workaround is costly. |
| C3 | Medium: limited impact, and a reasonable workaround exists. |
| C4 | Low: cosmetic issues or minor polish. |

To choose a priority, ask these questions in order and take the first that fits:

1. Is it a security issue that is already public, does it lose data, or is something broken with no workaround? It is C1.
2. Is a key workflow or feature badly impaired, so that any workaround is costly? It is C2.
3. Is the impact limited, with a reasonable workaround? It is C3.
4. Otherwise, it is C4.

When an item sits between two priorities, choose the higher one.

## Defects

| ID | Area | Defect | Priority | Found By | Created At |
| --- | --- | --- | --- | --- | --- |
| [B0001](backlog/B0001-wait-script-reads-a-skipped-review-as-reviewing.md) | Scripts | `scripts/wait-for-pr.sh <n> coderabbit` prints `reviewing` when CodeRabbit's first comment says the review was skipped, as it does on a pull request whose base is not `master`. | C3 | Quartermaster | 2026-12-18T07:07:05Z |

## Gaps

| ID | Area | Gap | Priority | Found By | Created At |
| --- | --- | --- | --- | --- | --- |
| [G0001](backlog/G0001-scout-research-outside-the-boundary.md) | Design | The Scout doc lets the Scout read outside sources on its topic, but the shared boundary rule in the war party doc does not list research outside the project among what is allowed. | C3 | Quartermaster | 2026-12-19T04:33:35Z |
| [G0002](backlog/G0002-recruit-brief-files-and-readme.md) | Design | The Recruit doc tells the Recruit both to read only the files its brief lists and to start from the README or the help text. | C3 | Quartermaster | 2026-12-19T04:33:35Z |
| [G0003](backlog/G0003-undefined-mechanisms-for-running-agents.md) | Design | The design docs do not define several mechanisms the agents need: who creates each worktree and how, where a job's folder lives, how the Quartermaster checks usage limits, and how it waits for checks in the background. | C2 | Quartermaster | 2026-12-19T04:33:35Z |
| [G0004](backlog/G0004-installer-has-no-uninstall.md) | Installer | The installer has no uninstall command, so a person who wants the War Table out of a project has to remove its files by hand. | C4 | Quartermaster | 2026-12-19T05:07:52Z |
| [G0005](backlog/G0005-where-an-undisclosed-security-finding-goes.md) | Design | The design docs say an undisclosed security vulnerability is never logged in the backlog, but they tell the Quartermaster to log every confirmed finding there and never say what it does with such a finding instead. | C3 | Quartermaster | 2026-12-19T05:41:08Z |
| [G0006](backlog/G0006-installer-and-line-ending-conversion.md) | Installer | The installer does not handle a project whose git converts line endings when it checks files out: it refuses the install record there, and would see every owned file as edited. | C3 | Quartermaster | 2026-12-19T07:02:47Z |
| [G0007](backlog/G0007-record-version-lines-in-the-clone-itself.md) | Installer | In this repository, which installs the War Table from itself, the install record's version and commit lines name a pull request branch commit that the squash merge does not keep, so a later run always rewrites them. | C4 | Quartermaster | 2026-12-19T08:13:10Z |
