---
id: "G0016"
area: Design
summary: The Quartermaster is told to work a decision's answer into the design documents, which belong to the Forgemaster, and no design doc says what review the Quartermaster's own pull requests get.
priority: C3
foundBy: Quartermaster
createdAt: 2026-12-19T09:26:56Z
---

# The Quartermaster and the design documents

## Impact

The design docs give the Quartermaster two jobs that conflict with its role and with the review principle, and the practice in this repository rests on a rule no design doc states. A settled decision usually changes a design document, so this arises often. The workaround is the current practice: a fresh Proofmaster reviews such a pull request.

## Details

The whole-repository review found this.

- `docs/design/0007-records.md` says design documents are written by "The Forgemaster", and that the two exceptions are the design study, which its Scout writes, and the design documents, which the Forgemaster keeps true. `docs/design/0010-quartermaster.md` and `agents/quartermaster.md` say the same.
- The diagram in `0007` says the Quartermaster "works the answer into the documents it affects". `agents/quartermaster.md` says that when a decision is settled, it lands "the answer worked into the documents it affects" in the same pull request. `docs/design/0003-studies-and-decisions.md` says the Quartermaster "updates the study, and merges the updated study and the decision records together".
- `docs/design/0002-process.md` and `docs/design/0004-build-and-review.md` say every change is reviewed by agents that did not build it.
- `0003` says "The study does not go through the Gauntlet, because it decides nothing itself", and `agents/quartermaster.md` says the same.

So the Quartermaster, which "does not build", is told to edit design documents. The design also never says what review the Quartermaster's own pull requests get, such as a study, decision records or a progress pull request at a usage limit. "Does not go through the Gauntlet" can be read as no review at all, which contradicts "every change is reviewed", or as the Proofmaster alone, as for any documentation-only change. In this repository the practice has been a Proofmaster review (D0047: "A fresh Proofmaster reviewing the change agreed"), which no design doc states. Question Q0012 asks which pull request carries such records, not who writes the design-document consequence or who reviews it.

## Proposed fix

State in `0007` (What a project keeps) and `0010` (Records) that the Quartermaster also works a decision's answer into the documents it affects. State in `0003` (From study to work) and `0004` (The Gauntlet) that a pull request the Quartermaster writes, such as a study or decision records, is reviewed by a Proofmaster alone, as a documentation-only change. Carry both into `agents/quartermaster.md` and the guide. The other way is to have a Forgemaster write those documents.

Either way is a decision of rank R3. It could be settled together with [Q0012](../questions/Q0012-where-the-records-of-work-without-a-study-land.md).
