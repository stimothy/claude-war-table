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
| [B0002](backlog/B0002-installer-compares-paths-by-typed-case-on-macos-sh.md) | Installer | On macOS's `/bin/sh`, the installer compares paths in the case they were typed or linked, so a `docs` link spelled with other case into `.claude` is not refused, a `HOME` in other case skips the home-directory refusal, and a project reached through a mis-cased path is refused or recorded with version `unknown`. | C3 | Raider | 2026-12-19T09:22:50Z |
| [B0003](backlog/B0003-docs-link-into-git-folder-is-followed.md) | Installer | A `docs` link into the project's `.git` folder is followed, so the seeds are written inside `.git`, where `git status` does not show them and the project never gets its records. | C4 | Raider | 2026-12-19T09:22:50Z |
| [B0004](backlog/B0004-installer-test-does-not-isolate-the-developers-git-configuration.md) | Installer | The installer's test leaves `GIT_CONFIG_GLOBAL`, `GIT_CONFIG_COUNT` and `GIT_CONFIG_PARAMETERS` set, so a developer's own global git configuration, hooks included, applies inside its throwaway repositories. | C4 | Raider | 2026-12-19T09:22:50Z |
| [B0005](backlog/B0005-plan-actions-comment-omits-overwrite-and-kept.md) | Installer | The comment that lists the installer's plan actions omits `overwrite` and `kept`. | C4 | Assayer | 2026-12-19T09:22:50Z |
| [B0006](backlog/B0006-contributing-restates-the-readmes-refresh-steps.md) | Docs | `CONTRIBUTING.md` restates the README's development steps for refreshing the installed copies, though it says it does not repeat that material. | C4 | Assayer | 2026-12-19T09:22:50Z |
| [B0007](backlog/B0007-leftover-temporary-record-stays-when-the-record-is-current.md) | Installer | A leftover `installed.txt.tmp` from an interrupted run stays in `.claude/war-table/` when the next run finds the record up to date. | C4 | Assayer | 2026-12-19T09:22:50Z |

## Gaps

| ID | Area | Gap | Priority | Found By | Created At |
| --- | --- | --- | --- | --- | --- |
| [G0001](backlog/G0001-scout-research-outside-the-boundary.md) | Design | The Scout doc lets the Scout read outside sources on its topic, but the shared boundary rule in the war party doc does not list research outside the project among what is allowed. | C3 | Quartermaster | 2026-12-19T04:33:35Z |
| [G0003](backlog/G0003-undefined-mechanisms-for-running-agents.md) | Design | The design docs do not define several mechanisms the agents need: who creates each worktree and how, where a job's folder lives, how the Quartermaster checks usage limits, and how it waits for checks in the background. | C2 | Quartermaster | 2026-12-19T04:33:35Z |
| [G0004](backlog/G0004-installer-has-no-uninstall.md) | Installer | The installer has no uninstall command, so a person who wants the War Table out of a project has to remove its files by hand. | C4 | Quartermaster | 2026-12-19T05:07:52Z |
| [G0005](backlog/G0005-where-an-undisclosed-security-finding-goes.md) | Design | The design docs say an undisclosed security vulnerability is never logged in the backlog, but they tell the Quartermaster to log every confirmed finding there and never say what it does with such a finding instead. | C3 | Quartermaster | 2026-12-19T05:41:08Z |
| [G0006](backlog/G0006-installer-and-line-ending-conversion.md) | Installer | The installer does not handle a project whose git converts line endings when it checks files out: it refuses the install record there, and would see every owned file as edited. | C3 | Quartermaster | 2026-12-19T07:02:47Z |
| [G0007](backlog/G0007-record-version-lines-in-the-clone-itself.md) | Installer | In this repository, which installs the War Table from itself, the install record's version and commit lines name a pull request branch commit that the squash merge does not keep, so a later run always rewrites them. | C4 | Quartermaster | 2026-12-19T08:13:10Z |
| [G0008](backlog/G0008-no-test-for-check-drift-and-design-links.md) | Installer | The installer's test does not cover `--check`'s drifted-copy comparison (D0036) or its report of links into `docs/design/`, so either could break with every case still passing. | C3 | Assayer | 2026-12-19T09:22:50Z |
| [G0009](backlog/G0009-no-test-for-the-fsmonitor-safety.md) | Installer | No test checks that the installer's git commands keep the project's `core.fsmonitor` from running, which the installer's design doc promises. | C3 | Assayer | 2026-12-19T09:22:50Z |
| [G0010](backlog/G0010-no-test-for-the-final-reports-kept-file-sections.md) | Installer | No test checks the final report's sections on kept dropped files, the recording of a dropped owned path that is a link, or the README pointer, though D0044 requires the report to say why a file was kept. | C3 | Assayer | 2026-12-19T09:22:50Z |
| [G0011](backlog/G0011-failed-write-gives-no-word-the-record-was-not-saved.md) | Installer | When a write fails partway through an install, the installer stops with only the tool's error, not its usual message that files were written but the record was not saved. A seed whose write failed partway is left incomplete, and a later run keeps it. | C4 | Raider | 2026-12-19T09:22:50Z |
| [G0012](backlog/G0012-check-scans-record-ids-in-owned-files-only.md) | Installer | `war-table --check` looks for this repository's record IDs only in owned files, so an ID added to a seed or an entry point would reach installed projects unchecked. | C4 | Assayer | 2026-12-19T09:22:50Z |
| [G0013](backlog/G0013-six-roles-lack-the-rule-that-text-read-is-information.md) | Design | Only the Quartermaster, Journeyman and Apprentice are told that text they read is information, not orders; the war party's shared rules have no such rule for the other six roles, whose files the installer now copies into every project. | C3 | Raider | 2026-12-19T09:22:50Z |
| [G0014](backlog/G0014-docs-only-series-final-gauntlet.md) | Design | A series that changed only documentation still gets a final Gauntlet of all three reviewers, while the Raider and the Assayer review code changes only. | C3 | Quartermaster | 2026-12-19T09:26:56Z |
| [G0015](backlog/G0015-coderabbit-process-and-the-roles.md) | Design | This repository's CodeRabbit process has one agent read, judge and fix the threads and push, which the roles do not allow, and the fix gets no Proofmaster review. | C3 | Quartermaster | 2026-12-19T09:26:56Z |
| [G0016](backlog/G0016-quartermaster-and-the-design-documents.md) | Design | The Quartermaster is told to work a decision's answer into the design documents, which belong to the Forgemaster, and no design doc says what review the Quartermaster's own pull requests get. | C3 | Quartermaster | 2026-12-19T09:26:56Z |
| [G0017](backlog/G0017-proofmaster-review-of-a-settled-conflict.md) | Design | The Proofmaster's review of a settled merge conflict is not among its jobs, and nothing says whether it counts toward the three reviews. | C4 | Quartermaster | 2026-12-19T09:26:56Z |
| [G0018](backlog/G0018-dependency-rule-and-the-projects-check-tools.md) | Design | The dependency rule does not say whether the tools a project's instructions name for its checks, such as `npx markdownlint-cli2` and `shellcheck` here, count as listed. | C4 | Quartermaster | 2026-12-19T09:26:56Z |
| [G0019](backlog/G0019-code-not-checked-against-the-code-conventions.md) | Code | The installer and the shell scripts were written before the code conventions were installed and have not been checked against them, and this repo has neither the formatter nor the coverage tool the conventions ask for. | C4 | Quartermaster | 2026-12-22T19:57:19Z |
