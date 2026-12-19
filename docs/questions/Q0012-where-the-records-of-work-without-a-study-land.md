---
id: "Q0012"
area: Design
question: "For work that needs no design study, which pull request carries its question files and decision records: the change's own, or a pull request of the Quartermaster's before the change is built?"
rank: R3
priority: P3
raisedBy: Quartermaster
createdAt: 2026-12-19T05:23:32Z
---

# Where the records of work without a study land

## Context

[D0029](../decisions/2026-12-19.md#d0029-study-threshold-in-the-design-docs) put the study threshold into the design: work that fits in one pull request needs no design study, and the Forgemaster's brief carries its plan.
The decisions such work needs are still logged as questions and settled through the chain of command before the work that depends on them begins, as [Studies and decisions](../design/0003-studies-and-decisions.md#when-a-study-is-needed) says.
The review of that change found that the design does not say which pull request carries those records.
The first work without a study that raises a question needs the answer.

## Details

For studied work, the design is exact: the Quartermaster merges the updated study and the decision records together, before any Forgemaster starts on work that depends on them.
For work without a study, [Studies and decisions](../design/0003-studies-and-decisions.md#how-a-decision-is-recorded) says only that a decision is recorded "in the same pull request that settles it", that its question is removed in that pull request, and that the answer is worked into the documents it affects.
[Records](../design/0007-records.md) adds that all of those steps land in one pull request, so that the default branch never holds a decision without its consequences.

What must be decided is which pull request that is when there is no study to carry the records. The answer goes into `docs/design/0003-studies-and-decisions.md` and `agents/quartermaster.md`.

The rank is R3, because it shapes how the war party works in every project and is not hard to undo. The priority is P3, because the answer is needed before upcoming work starts: the audit of `README.md` and `CLAUDE.md` that [docs/PROGRESS.md](../PROGRESS.md) lists as up next is likely to fit in one pull request, and it needs the answer as soon as it raises a question.

## Options

- **A: the change's own pull request.** The Quartermaster adds the decision records to the change's branch, so the decision, the removal of its question and the change that works the answer in land together. Work that fits in one pull request then stays one pull request. A question that has to wait for its answer is still logged in the Quartermaster's next pull request.
- **B: a pull request of the Quartermaster's before the change is built.** This mirrors studied work, where the records merge before a Forgemaster starts. But work that fits in one pull request then takes two, and the records land without the change that is their consequence.

The suggested decision is A. It keeps the rule in Records that a decision never lands without its consequences, and it is how the decisions of single-change work have been recorded in this repository so far.
