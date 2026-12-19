---
id: "G0017"
area: Design
summary: The Proofmaster's review of a settled merge conflict is not among its jobs, and nothing says whether it counts toward the three reviews.
priority: C4
foundBy: Quartermaster
createdAt: 2026-12-19T09:26:56Z
---

# The Proofmaster's review of a settled conflict

## Impact

A Proofmaster briefed to review a settled conflict has no instructions for it, and the Quartermaster cannot tell whether that review counts toward the three reviews after which an open F1 or F2 goes to the Commander. The effect is small and the workaround is to brief it as a re-review.

## Details

The whole-repository review found this.

`docs/design/0005-pull-request-and-merge.md` and `agents/quartermaster.md` say: "If code conflicts, the Forgemaster settles the conflict in the files, and the Proofmaster reviews the result." `docs/design/0015-proofmaster.md` and `agents/proofmaster.md` list three jobs: a first review, a re-review of fixes and an attack. A conflict resolution is none of them.

The design also does not say whether this review counts toward the three reviews. In this repository an update is a rebase, so the last reviewed commit that a re-review brief names is no longer on the branch.

## Proposed fix

Add to `0015` under Re-review, and to the agent file: "After the Quartermaster updates the branch and a Forgemaster settles a conflict, the Proofmaster reviews the settled files as a re-review, against the commit the update started from. It does not count as one of the three reviews." That the review does not count is a decision of rank R5. The rest is a plain correction.
