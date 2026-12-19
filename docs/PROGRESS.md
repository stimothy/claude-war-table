# Progress

This file shows where work stands right now, for humans and AI agents alike.
It holds only current, unfinished work.
Work that lands on `master` leaves this file in the same pull request, because the generated release notes record it.
It is not a changelog or a history.

## In progress

This section lists work being done now.

- The installer series is under way. Its design study [S0001](study/S0001-war-table-installer.md) splits it into five pull requests. Every question the series needed is settled, in decisions [D0027](decisions/2026-12-19.md#d0027-the-installer-command) to [D0038](decisions/2026-12-19.md#d0038-uninstall-is-left-out-of-the-installer-series), with [D0041](decisions/2026-12-19.md#d0041-what-the-portable-rule-assumes-and-how-the-entry-points-refer-to-each-other) replacing D0033, [D0042](decisions/2026-12-19.md#d0042-checks-for-the-installer-and-the-shell-scripts) replacing D0028, [D0043](decisions/2026-12-19.md#d0043-the-installer-refuses-a-link-at-the-war-tables-own-folders) narrowing which folder links the installer follows, and [D0044](decisions/2026-12-19.md#d0044-the-installer-deletes-only-files-git-tracks) letting it delete only files git tracks. Pull requests 1 to 4 have landed, and pull request 5, in which this repository installs the War Table on itself, remains.

## Waiting on the Commander

This section lists work that needs a decision or input from the Commander.

Nothing right now.

## Up next

This section lists work that is ready to start, in the order it should be picked up.

- Once the agent files and the installer have landed, the Commander wants an audit of the root `README.md` and `CLAUDE.md`, to make sure each covers what it is supposed to.
- After that audit, the Commander wants a review of the entire repo on Opus, to find contradictions, missing documentation, stale documentation and alignment issues.

## Blocked

This section lists work that cannot start or continue because of something other than the Commander, together with what blocks it.

Nothing right now.
