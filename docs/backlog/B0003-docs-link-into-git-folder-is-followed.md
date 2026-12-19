---
id: "B0003"
area: Installer
summary: "A `docs` link into the project's `.git` folder is followed, so the seeds are written inside `.git`, where `git status` does not show them and the project never gets its records."
priority: C4
foundBy: Raider
createdAt: 2026-12-19T09:22:50Z
---

# A docs link into the .git folder is followed

## Impact

It affects a project whose `docs` folder is a link into its own `.git` folder, which is rare. The installer writes the seeds inside `.git`, so `git status` does not show them and the project never gets its records. With a link to `.git/refs/heads`, git prints a warning about a broken ref for each seed on every `git branch`, `git log` and `git for-each-ref` until the files are deleted. Nothing is overwritten, because seeds go only to missing paths. The workaround is to make `docs` a real folder, or a link to another folder, and to move the seeds the run wrote into `.git` into it, because the record already lists them as handled and a later run does not write them again.

## Details

The final Gauntlet of the installer series found this.

`check_folders` in `bin/war-table` refuses a `docs` folder that leads out of the project, or into the project's `.claude` folder, and follows one that leads anywhere else inside the project. `.git` is inside the project, so it is followed. That is the decided behavior: [D0043](../decisions/2026-12-19.md#d0043-the-installer-refuses-a-link-at-the-war-tables-own-folders) says "A `docs` folder that is a link inside the project is still followed", and the installer's design doc says the same in its Safety section.

What the behavior contradicts is another sentence of `docs/design/0022-installer.md`: that every change the installer makes to a file the project does not ignore shows up in `git status`, and that `git status --ignored` shows the rest.

To see it, commit a link `docs -> .git` in a git repository and run `bin/war-table .` with `sh` or `dash`. Expected: the sentence in the design doc holds, or the run stops. Actual: it exits 0, `.git/` holds `README.md`, `BACKLOG.md`, `DECISIONS.md`, `PROGRESS.md`, `QUESTIONS.md` and the folders `backlog`, `decisions`, `design`, `questions` and `study`, and `git status --short --ignored` shows only `.claude/`, `AGENTS.md` and `CLAUDE.md`. With `docs -> .git/refs/heads`, each seed becomes a broken ref and git warns on every run.

## Proposed fix

There are two options.

- Refuse, in `check_folders`, a seed folder that resolves to the project's `.git` folder or to a path under it, with the same message shape as the `.claude` refusal, and add a test. This narrows D0043, which is the Commander's decision on the installer's safety rules, so it needs the Commander (rank R1, security). The refusal must use the corrected path comparison of [B0002](B0002-installer-compares-paths-by-typed-case-on-macos-sh.md), or a link spelled `.GIT` passes it on macOS's `/bin/sh` the same way.
- Qualify the sentence in `docs/design/0022-installer.md` to say that a seed written through a `docs` link into `.git` does not show in `git status`. This needs no decision. It is accurate, but it leaves the odd behavior in place.
