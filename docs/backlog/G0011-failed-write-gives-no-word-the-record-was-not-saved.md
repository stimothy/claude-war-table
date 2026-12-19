---
id: "G0011"
area: Installer
summary: "When a write fails partway through an install, the installer stops with only the tool's error, not its usual message that files were written but the record was not saved."
priority: C4
foundBy: Raider
createdAt: 2026-12-19T09:22:50Z
---

# A failed write gives no word that the record was not saved

## Impact

A person whose install fails partway sees only the error of the failing command, such as a permission error, and is not told that some files were already written and that the record was not saved. A later run recovers and nothing is lost, so the harm is the missing explanation.

## Details

The final Gauntlet of the installer series found this.

`put_file` and `apply_plan` in `bin/war-table` do not check whether a write succeeded, and `set -e` does not apply inside a function called from a list. So a failed copy ends the run with the tool's own message.

To see it, install into a throwaway repository and commit, run `chmod 444 .claude/agents/scout.md`, then run a copy of the clone in which `agents/apprentice.md` and `agents/scout.md` each gained a line. Expected: a message that files were written and the record was not saved, as `unsafe` prints once `APPLIED` is set. Actual: exit 1, and after the plan the only output is `cp: .../scout.md: Permission denied`. The file `apprentice.md` was already updated and the record is unchanged. A following `--dry-run` plans `adopt` for the one and `update` for the other, so the next run recovers.

No design doc promises the message, so this is a gap and not a contradiction.

## Proposed fix

In `apply_plan`, follow `put_file` with `|| unsafe "$_p" "it could not be written"`, and do the same for the `rm -f` on `delete`. The `unsafe` function already prints the "files were written, but the install record was not saved. Run war-table again." form once `APPLIED` is set. Make each step in `put_file` return on failure, for example `mkdir -p -- ... || return 1`, because `set -e` is ignored there. Describe the behavior in the installer's design doc in the same pull request. It reuses an existing message, so it needs no decision.
