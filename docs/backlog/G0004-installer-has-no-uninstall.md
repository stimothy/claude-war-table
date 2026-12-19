---
id: "G0004"
area: Installer
summary: The installer has no uninstall command, so a person who wants the War Table out of a project has to remove its files by hand.
priority: C4
foundBy: Quartermaster
createdAt: 2026-12-19T05:07:52Z
---

# The installer has no uninstall

## Impact

Nothing waits on it, and a workaround exists: a person removes the installed files by hand, using the list in the install record. The only cost is the effort and the chance of deleting a file by mistake.

## Details

The installer series leaves uninstall out, as [D0038](../decisions/2026-12-19.md#d0038-uninstall-is-left-out-of-the-installer-series) decides, because deleting is where an installer can do the most harm.
What is missing is a command that removes the War Table from a project. What is wanted is a command that does the following:

- It deletes each owned file that is unchanged since it was installed.
- It asks about each owned file that was edited, and keeps it when there is no terminal to ask on.
- It leaves the seeds and the entry points, which belong to the project.

The workaround is to remove the owned files by hand. The war party's guide at `.claude/war-table/README.md`, which the installer series adds, will describe how, using the list of owned files in `.claude/war-table/installed.txt`.

## Proposed fix

Add an uninstall mode to the installer after the series has landed, such as `war-table --uninstall`. It reads the install record, validates it as a re-run does, and acts on each owned file as described above. Because it deletes files, it gets its own pull request and its own review by the Raider.
