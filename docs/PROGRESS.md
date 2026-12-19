# Progress

This file shows where work stands right now, for humans and AI agents alike.
It holds only current, unfinished work.
Work that lands on `master` leaves this file in the same pull request, because the generated release notes record it.
It is not a changelog or a history.

## In progress

This section lists work being done now.

- The installer series is under way. Its design study [S0001](study/S0001-war-table-installer.md) splits it into five pull requests. The open questions [Q0002](questions/Q0002-study-threshold-in-the-design-docs.md), [Q0003](questions/Q0003-installer-language.md) and [Q0005](questions/Q0005-installed-layout-and-rule-file-name.md) to [Q0010](questions/Q0010-how-this-repo-loads-its-agents.md) are the Quartermaster's to settle before the pull requests that need them.

## Waiting on the Commander

This section lists work that needs a decision or input from the Commander.

- Two installer questions are the Commander's alone and block the installer pull request itself: [Q0004](questions/Q0004-installer-command-name-target-and-path.md), on the command's name, its target argument and how it reaches the PATH, and [Q0011](questions/Q0011-a-check-for-the-installer.md), on whether the installer gets a check in CI.

## Up next

This section lists work that is ready to start, in the order it should be picked up.

- Once the agent files and the installer have landed, the Commander wants an audit of the root `README.md` and `CLAUDE.md`, to make sure each covers what it is supposed to.
- After that audit, the Commander wants a review of the entire repo on Opus, to find contradictions, missing documentation, stale documentation and alignment issues.

## Blocked

This section lists work that cannot start or continue because of something other than the Commander, together with what blocks it.

Nothing right now.
