---
id: "Q0013"
area: Installer
question: Should the installer refuse a symbolic link at a folder inside the project on the way to a file it writes?
rank: R1
priority: P3
raisedBy: Quartermaster
createdAt: 2026-12-19T07:50:57Z
---

# Should the installer refuse a folder link inside the project?

## Context

The [installer's design doc](../design/0022-installer.md#safety) says what the installer does with a folder on the way to a file that is a symbolic link. It refuses a folder that leads out of the project. It follows a folder link that stays inside the project when it writes a file, and it never deletes through one.
The reviewers of pull request #31, which added the installer, asked whether it should refuse a folder link that stays inside the project too.

## Details

What must be decided is whether the installer keeps following a folder link that stays inside the project, and if not, for which folders it refuses one. The answer goes into `bin/war-table`, its end-to-end test, and the Safety section of the installer's design doc.

The rank is R1, because the question concerns the installer's safety, and security is the Commander's to decide by its kind. Until it is answered, the installer keeps its current behavior.

## Options

- **A: keep today's behavior.** It needs no change. The installer writes the War Table's files wherever a folder link inside the project leads, and never deletes through one.
- **B: refuse a link at the War Table's own folders.** The installer refuses a symbolic link at `.claude`, `.claude/agents`, `.claude/rules` or `.claude/war-table`, and keeps following a folder link inside the project for the seeds under `docs/`.
- **C: refuse a folder link on the way to any path the installer writes**, including `docs`. A project whose `docs` folder is a link inside its repository could then not install the War Table until it replaced the link with a folder.

The suggested decision is B. The War Table's own folders have no reason to be links, and refusing links there makes "the three places the War Table installs" true of the files on disk as well as of their paths. A project whose `docs` folder is a link inside its repository keeps working.
