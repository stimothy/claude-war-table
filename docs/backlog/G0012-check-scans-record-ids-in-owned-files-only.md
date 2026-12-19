---
id: "G0012"
area: Installer
summary: "`war-table --check` looks for this repository's record IDs only in owned files, so an ID added to a seed or an entry point would reach installed projects unchecked."
priority: C4
foundBy: Assayer
createdAt: 2026-12-19T09:22:50Z
---

# The check looks for record IDs in owned files only

## Impact

No seed or entry point holds such an ID today, so nothing is wrong now. If one were added, `--check` would not report it, and it would reach installed projects, where it names a record that does not exist there. Reading the diff of a change to a seed is the workaround.

## Details

The final Gauntlet of the installer series found this.

`--check` checks seeds and entry points for links that land nowhere, in mode `seed`, but scans for this repository's decision, question, study, defect and gap IDs in owned files only. The Assayer appended "See D0999 for why." to `seed/docs/PROGRESS.md` and to `seed/claude-entry-point.md` in a copy of the clone: `--check` printed "no problems found" and exited 0. The same line in `agents/scout.md` was reported. The installer's design doc, under "The check mode", describes the scan for owned files only, so the script matches its design. What is missing is the scan for seeds and entry points.

## Proposed fix

Run the ID scan in `seed` mode too, keeping the exemption for code spans and code blocks, and update the check mode section of `docs/design/0022-installer.md` and `.claude/rules/documentation-this-repo.md` in the same pull request.

This widens what the check mode is designed to do, so it is a decision of rank R5, recorded and flagged to the Commander. It serves the Commander's words that no decision today should land in an installed project's folders. The check is not a required check, so the rule that the Commander decides which checks are required does not apply.
