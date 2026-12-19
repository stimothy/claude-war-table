---
id: "B0004"
area: Installer
summary: "The installer's test leaves `GIT_CONFIG_GLOBAL`, `GIT_CONFIG_COUNT` and `GIT_CONFIG_PARAMETERS` set, so a developer's own global git configuration, hooks included, applies inside its throwaway repositories."
priority: C4
foundBy: Raider
createdAt: 2026-12-19T09:22:50Z
---

# The installer's test does not shut out the developer's git configuration

## Impact

A developer who runs `scripts/test-war-table.sh` with a global git configuration of their own gets that configuration inside the test's throwaway repositories. Their hooks can run there, and the result of a case can depend on their settings. The test header says it isolates the run from the real home directory, and this part of the configuration gets through. The workaround is to run the test with those variables unset.

## Details

The final Gauntlet of the installer series found this.

The test sets `HOME` to a folder under its temporary folder and unsets a list of git variables, but the list does not include `GIT_CONFIG_GLOBAL`, `GIT_CONFIG_COUNT` or `GIT_CONFIG_PARAMETERS`. Git reads the file `GIT_CONFIG_GLOBAL` names even when `HOME` is a throwaway folder.

To see it, point `GIT_CONFIG_GLOBAL` at a file that sets `core.hooksPath` to a folder holding a `pre-commit` hook that appends its working folder to a marker file, then run `scripts/test-war-table.sh`. Expected: the marker file stays empty. Actual: the test passes with 216 of 216 cases, and the marker holds 81 lines naming the test's own repositories.

## Proposed fix

Add `GIT_CONFIG_GLOBAL`, `GIT_CONFIG_COUNT` and `GIT_CONFIG_PARAMETERS` to the `unset` list at the top of the test. With `HOME` already a throwaway folder, git then reads no global file. The alternative is to export `GIT_CONFIG_GLOBAL=/dev/null`, which also blocks a file a case might create under the throwaway `HOME`, so the first is closer to the test's intent. Neither needs a decision.
