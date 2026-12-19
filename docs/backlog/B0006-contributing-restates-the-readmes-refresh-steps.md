---
id: "B0006"
area: Docs
summary: "`CONTRIBUTING.md` restates the README's development steps for refreshing the installed copies, though it says it does not repeat that material."
priority: C4
foundBy: Assayer
createdAt: 2026-12-19T09:22:50Z
---

# CONTRIBUTING.md restates the README's refresh steps

## Impact

A contributor reads the same steps in two places, and the two can drift apart. The harm is small, and the README's version is the one that governs.

## Details

The final Gauntlet of the installer series found this.

Step 4 of "Submitting changes" in `CONTRIBUTING.md` says to commit a change to `agents/`, `seed/`, `.claude/rules/documentation.md` or `.claude/war-table/`, run `bin/war-table .` in the clone and commit what it writes, because `bin/war-table --check` compares the installed copy. The README's Development section says the same, in nearly the same words. The Documentation section of `CONTRIBUTING.md` says "This guide does not repeat that material, so keep setup and development details in the README."

Expected: `CONTRIBUTING.md` points to the README for it. `CLAUDE.md` may keep its own copy, because it is the agents' entry point.

A smaller matter belongs to the same item: `scripts/test-war-table.sh` repeats a five-line block that builds a clone in five of its cases. A small helper function would remove the repetition. It has no effect on anyone, so it is optional.

## Proposed fix

Change step 4 to say that setup and development commands, including refreshing the installed copies, are in the README's Development section, and link to it. No decision is needed. `CONTRIBUTING.md` is covered by the documentation rules' list of docs to keep in sync.
