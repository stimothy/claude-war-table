---
id: "G0010"
area: Installer
summary: "No test checks the final report's sections on kept dropped files, the recording of a dropped owned path that is a link, or the README pointer, though [D0044](../decisions/2026-12-19.md#d0044-the-installer-deletes-only-files-git-tracks) requires the report to say why a file was kept."
priority: C3
foundBy: Assayer
createdAt: 2026-12-19T09:22:50Z
---

# No test covers three sections of the final report

## Impact

A change to the installer could drop the part of the final report that tells a person why a dropped file was kept, or stop recording a kept link, or lose the README pointer, and the test would still pass. A person would then be left with a file kept for no stated reason. A workaround exists: read the plan, which prints a similar line before anything is written.

## Details

The final Gauntlet of the installer series found this.

[D0044](../decisions/2026-12-19.md#d0044-the-installer-deletes-only-files-git-tracks) requires the report to say why a file was kept. The test has no check on these parts of `print_report`, `plan_retired` and `print_readme_pointer`:

- The report's section on a dropped file that git does not track.
- Its section on an edited dropped file, and its section on a dropped owned path that is a link.
- The line of `plan_retired` that records a dropped owned path that is a link as `linked`, so that the file is kept and stays in the record.
- The README pointer.

The validating Assayer turned each off in turn and ran the test under `dash`: each time 216 of 216 cases passed. Changing `linked` to `gone` made the record forget a file the installer had kept, with no failure. Test 24's check that the report says what to do looks for "add it to git and run war-table again", which the plan line also prints, so it passes without the report.

## Proposed fix

In test 24, look for a phrase only the report prints, such as "so they could not be restored from git". Add a case where a dropped owned path is a link, and assert that it is kept, still recorded and reported. Check in case 1 that the report says the installer never edits `README.md`. No decision is needed.
