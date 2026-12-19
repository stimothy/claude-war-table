---
id: "G0008"
area: Installer
summary: "The installer's test does not cover `--check`'s drifted-copy comparison ([D0036](../decisions/2026-12-19.md#d0036-this-repo-installs-the-war-table-on-itself)) or its report of links into `docs/design/`, so either could break with every case still passing."
priority: C3
foundBy: Assayer
createdAt: 2026-12-19T09:22:50Z
---

# No test covers the check's drift comparison and its design-link report

## Impact

A change to the installer could break `war-table --check`'s comparison of the installed copies with their sources, or its report of owned files that link into `docs/design/`, and the test would still pass. Those two checks keep the shipped files self-contained and this repository's own copies current, so a silent break lets either problem reach a release. A reasonable workaround exists: a person can run `--check` on a drifted copy by hand, as the reviewers did.

## Details

The final Gauntlet of the installer series found this.

The test covers `--check` once, in case 21, on a clone with no install record. Two parts of the check mode have no case:

- The drifted-copy comparison in `check_self_install`, which runs when this repository has its own install record ([D0036](../decisions/2026-12-19.md#d0036-this-repo-installs-the-war-table-on-itself)).
- The report of a link into `docs/design/` in an owned file, in the ID and link scan.

The validating Assayer broke each in its own copy of the clone and ran the test under `dash`. Each time, 216 of 216 cases passed: making `check_self_install` return before the comparison without saying it skipped, making its record check always take the skip branch, and turning off both `docs/design/` reports. The feature itself works: a drifted `.claude/agents/scout.md` makes `--check` exit 1 by hand.

What is wanted is a test that fails when any of these breaks.

## Proposed fix

Add three cases. The first copies the clone with its record into a throwaway git repository, commits it, edits one installed copy, and expects `--check` to exit 1 with "differs from its source". The second edits only the source and expects "would update". The third gives one owned file a link into `docs/design/` and expects "links into docs/design/". No decision is needed.
