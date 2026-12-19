---
id: "G0014"
area: Design
summary: A series that changed only documentation still gets a final Gauntlet of all three reviewers, while the Raider and the Assayer review code changes only.
priority: C3
foundBy: Quartermaster
createdAt: 2026-12-19T09:26:56Z
---

# A documentation-only series gets a final Gauntlet of three

## Impact

Most series in this repository change documentation only. At the end of such a series the Quartermaster's file tells it to start a Raider and an Assayer, whose own files tell them they review code changes only. The Quartermaster has to pick which text to follow, and the result can be three reviewers over a diff that needs one. A workaround exists: the Quartermaster can start only the Proofmaster for a documentation-only series, but nothing says it may.

## Details

The whole-repository review found this.

- `docs/design/0006-end-of-a-series.md`, The final Gauntlet: "The Proofmaster, the Raider and the Assayer review every diff of the series together, as one change".
- `agents/quartermaster.md`, the end of a series: "A final Gauntlet of all three reviewers over every diff of the series together". The guide at `.claude/war-table/README.md` says that a final Gauntlet reviews every diff of the series together.
- `docs/design/0016-raider.md`: "It takes part only in a Gauntlet for a code change: when only docs changed, the Proofmaster reviews alone". `agents/raider.md` says "You review only code changes". `agents/assayer.md` says it reviews a code change alongside the Proofmaster and the Raider.
- `docs/design/0004-build-and-review.md` sets the documentation-only rule for one change, and nothing says how it applies to a series.

The skip rule in the end-of-series doc makes it worse: a series of one pull request that was documentation only had a Proofmaster-alone review, not a Gauntlet, so the skip does not apply and three reviewers run over the same diff. No standing decision covers this. What is wanted is a statement of who reviews a documentation-only series at its end.

## Proposed fix

Add one sentence to the end-of-series doc under The final Gauntlet, and carry it into `agents/quartermaster.md` and the guide. For example: "When every change of the series changed documentation only, the Proofmaster reviews the series alone, as for a single change, and the final review is skipped for a series of one pull request that already had its review." This shapes the process in every project, so it needs a decision of rank R3.
