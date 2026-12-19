---
id: "G0015"
area: Design
summary: This repository's CodeRabbit process has one agent read, judge and fix the threads and push, which the roles do not allow, and the fix gets no Proofmaster review.
priority: C3
foundBy: Quartermaster
createdAt: 2026-12-19T09:26:56Z
---

# The CodeRabbit process does not fit the roles

## Impact

An agent that follows the CodeRabbit process in `CLAUDE.md` does work that the roles reserve to others, and the fix it pushes is not reviewed the way every other fix is. The Quartermaster reads raw review comments into its context, judges them itself, and either builds the fix or hands it on, and the fix merges with no Proofmaster review. A workaround exists: the Quartermaster can route the work through the roles by hand.

## Details

The whole-repository review found this.

`CLAUDE.md`, CodeRabbit process, step 4, says: "Read every thread. Validate each comment critically and never accept it blindly. Fix the valid ones, commit and push. Reply to every thread with the fix and its commit SHA".

- `agents/quartermaster.md` and `docs/design/0010-quartermaster.md`, under what the Quartermaster does not do: it does not build the change, and it does not open reviews; it reads only the validating Assayer's reply.
- `agents/forgemaster.md`: the Forgemaster never pushes. `docs/design/0004-build-and-review.md` and `docs/design/0005-pull-request-and-merge.md`: every fix of an F1 or F2 finding, or of a failed check, is reviewed again by the Proofmaster.
- `docs/design/0005-pull-request-and-merge.md`, the proof mark: "A project may add conditions of its own to the proof mark, such as a review process of its own". Nothing says who carries such a process out.

The CodeRabbit process was written before the war party existed and was never fitted to the roles. Decision D0005 sets what is done with CodeRabbit's threads, not which role does it, and it does not change.

## Proposed fix

Once decided, add a sentence to `CLAUDE.md` under CodeRabbit process, for example: "The Quartermaster saves the threads to the change's folder without reading them, a fresh Assayer validates them, the Forgemaster fixes what is confirmed and the Proofmaster reviews the fix, and the Quartermaster pushes and replies from the Assayer's verdict." This decides how a project's own review process maps onto the roles, so it needs a decision of rank R3.
