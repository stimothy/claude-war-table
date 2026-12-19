---
id: "B0007"
area: Installer
summary: "A leftover `installed.txt.tmp` from an interrupted run stays in `.claude/war-table/` when the next run finds the record up to date."
priority: C4
foundBy: Assayer
createdAt: 2026-12-19T09:22:50Z
---

# A leftover temporary record stays when the record is up to date

## Impact

A person whose run was killed while it saved the record can be left with an `installed.txt.tmp` file in `.claude/war-table/`. A later run that finds nothing to change leaves it there and does not mention it. The file is harmless and a person can delete it, but it can show up as an untracked file in `git status`.

## Details

The final Gauntlet of the installer series found this.

`write_record` in `bin/war-table` returns at once when the record on disk already equals the new one. The `rm -f` of the temporary record comes after that return. A run that has nothing to change therefore never removes a leftover one.

To see it, install the War Table in a git repository, run `echo junk > .claude/war-table/installed.txt.tmp`, then run the installer again. Expected: the leftover file is removed, or the report says it can be deleted. Actual: the run prints "Done. Nothing changed.", and the file is still there.

## Proposed fix

Remove a leftover temporary record that is a regular file before the early return, or say in the report that it can be deleted. Removing it is simpler. Either needs a line in the installer's design doc in the same pull request, and neither needs a decision.
