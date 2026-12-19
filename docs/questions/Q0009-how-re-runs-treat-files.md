---
id: "Q0009"
area: Installer
question: How should a re-run of the installer treat files that exist, that the project edited, or that a newer version no longer ships?
rank: R3
priority: P3
raisedBy: Claude
createdAt: 2026-12-19T04:53:02Z
---

# How re-runs treat files

## Context

[D0026](../decisions/2026-12-19.md#d0026-installer-on-the-path-updated-by-re-running) makes a re-run of the installer the way a project gets updates, so the installer must know which files it may overwrite or delete without losing a person's work. The installer pull request, the fourth of the [study's split](../study/S0001-war-table-installer.md#changes), needs the answer.

## Details

What must be decided is the rule for each case on a re-run: a file the installer owns and wrote, one the project has edited since, one that exists but was never installed, one a newer version no longer ships, and a seeded file, which is written only when missing and is the project's own from then on. A run that changes nothing must leave `git status` clean.

The rank is R3, because this is the core of the update path and of the installer's safety. The priority is P3, because the answer is needed before the installer pull request starts.

## Options

- **A: a record of owned files with hashes.** The installer writes a record in the project, `.claude/war-table/installed.txt`, with the version and the SHA-256 hash of each owned file. Owned files are overwritten only when they are as installed. An edited or foreign file is kept unless the person says otherwise, and the installer keeps it when there is no terminal to ask on. A file the new version no longer ships is deleted only when it is as installed, and kept and reported when edited. The installer validates the record before trusting it for deletion. Seeds are written only when missing.
- **B: overwrite owned files always,** keeping a backup copy of an edited one beside it.
- **C: never overwrite anything that exists,** which makes re-running useless for updates.

The suggested decision is A. B leaves backup files for the person to clean up and still replaces their edit. A sub-question is whether a seed the project deleted on purpose should come back on the next run. The study suggests that it does, and that the run reports it, because new kinds of records must reach existing projects the same way.
