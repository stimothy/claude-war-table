---
id: "G0005"
area: Design
summary: The design docs say an undisclosed security vulnerability is never logged in the backlog, but they tell the Quartermaster to log every confirmed finding there and never say what it does with such a finding instead.
priority: C3
foundBy: Quartermaster
createdAt: 2026-12-19T05:41:08Z
---

# Where an undisclosed security finding goes

## Impact

An agent that follows the end-of-series steps as written could log an undisclosed security vulnerability in the backlog, which anyone who can read the project can read.
The harm is limited, because this repository's `docs/BACKLOG.md`, and the one seeded into every project, state the exception at the top of the very file an agent edits to log an item. For the harm to happen, an agent has to miss that line.

## Details

[Documentation system](../design/0020-documentation-system.md#backlog) says that the backlog can be read by anyone who can read the project, so an undisclosed security vulnerability is never logged there.
The steps that put findings in the backlog have no such exception:

- [End of a series](../design/0006-end-of-a-series.md#what-goes-to-the-backlog) has the Quartermaster log each confirmed finding and each confirmed snag in the backlog.
- [Build and review](../design/0004-build-and-review.md#findings) sends a serious problem that was there before the change to the backlog.
- `agents/quartermaster.md`, written from those documents, tells the Quartermaster to log each confirmed finding and snag, and a serious problem that was there before the change, in the backlog.

What is missing is the exception at those steps, and what the Quartermaster does with such a finding instead. No design doc says.
The war party's guide at `.claude/war-table/README.md` and the seeded `docs/BACKLOG.md` already state the proposed fix below, so they are ahead of the design docs until this gap is fixed.

## Proposed fix

State the exception in [End of a series](../design/0006-end-of-a-series.md#what-goes-to-the-backlog), and wherever else a design doc sends findings to the backlog, and in `agents/quartermaster.md`: the Quartermaster never logs an undisclosed security vulnerability in the backlog, and instead reports it to the Commander privately. Security is rank R1, so what happens next is the Commander's to decide. How a project receives such reports, such as through its host's private vulnerability reporting, is the project's own and stays out of the design docs.
