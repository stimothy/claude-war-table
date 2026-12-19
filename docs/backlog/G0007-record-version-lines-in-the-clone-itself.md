---
id: "G0007"
area: Installer
summary: In this repository, which installs the War Table from itself, the install record's version and commit lines name a pull request branch commit that the squash merge does not keep, so a later run always rewrites them.
priority: C4
foundBy: Quartermaster
createdAt: 2026-12-19T08:13:10Z
---

# The install record's version lines in the clone itself

## Impact

In an installed project, where the clone and the project are different repositories, the record's version lines name a commit that stays in the clone's history, so nothing is wrong with them. The dry run has a related gap in any project: its plan never shows a rewrite of the record that changes only its version lines, so after the clone moves to a release that changes no installed file, `war-table --dry-run` says there is nothing to do, and a real run then rewrites the record's two version lines. Only in this repository, which installs the War Table from itself, do the record's `version` and `commit` lines name the commit of the pull request branch that the installer ran from. The squash merge does not keep that commit, so a later run of the installer on this repository always rewrites those two lines. For that reason `bin/war-table --check` leaves them out of its comparison.

## Details

The installer records the clone's version: the output of `git describe`, the commit, and a `-dirty` mark when the clone has any change. When the project is the clone itself, that commit is one the pull request branch made, and the default branch holds only the squashed commit. A dry run does not show this: it reports that there is nothing to do, while a real run rewrites the record.

## Proposed fix

There are two options, and neither is chosen. One is to leave it, since the check already ignores the two lines. The other is to have the installer write fixed version lines when the project is the clone itself.
