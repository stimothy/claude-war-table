---
id: "G0009"
area: Installer
summary: "No test checks that the installer's git commands keep the project's `core.fsmonitor` from running, which the installer's design doc promises."
priority: C3
foundBy: Assayer
createdAt: 2026-12-19T09:22:50Z
---

# No test covers the core.fsmonitor safety

## Impact

A change to the installer could drop the option that turns off `core.fsmonitor` from a git command, and the test would still pass. The installer's design doc promises that its git commands cannot start a file system monitor the project configured, so the promise could stop holding unseen. A workaround exists: check the installer's git commands by hand.

## Details

The final Gauntlet of the installer series found this.

The installer runs its git commands in the project with `-c core.fsmonitor=false`. The Safety section of `docs/design/0022-installer.md` says the commands turn off `core.fsmonitor`. The validating Assayer removed the option from all four git commands that carry it and ran the test under `dash`: 216 of 216 cases passed. In a throwaway repository whose `core.fsmonitor` names a script that appends to a marker file, a `--dry-run` by the real installer left no marker, and the same run by the changed installer wrote one.

What is wanted is a test that fails when the option goes.

## Proposed fix

Add one case that sets `core.fsmonitor` in the target's `.git/config` to a script that appends to a marker file, runs an install, and asserts that the marker file does not exist. No decision is needed.
