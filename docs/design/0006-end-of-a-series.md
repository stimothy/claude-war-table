---
id: "0006"
title: End of a series
description: What happens when the last change of a series has merged, with the final Gauntlet and the Recruit's trial in parallel, and how what they find reaches the backlog.
createdAt: 2026-12-18T06:27:47Z
updatedAt: 2026-12-18T06:40:36Z
---

# End of a series

A series is all the changes split from one request.
Each of those changes was reviewed and merged on its own, as described in [Build and review](0004-build-and-review.md) and [Pull request and merge](0005-pull-request-and-merge.md).
This stage looks at the series as a whole, once its last change has merged, and it closes the loop of the [process](0002-process.md): what it finds goes to the backlog, which feeds new work.

Two kinds of problem can slip through change-by-change review.
Some only appear where the changes meet, such as two parts that each work but do not fit together.
Others only appear to someone using the result, such as a feature that works but that a newcomer cannot find or understand.
The end of a series has one check for each: a final Gauntlet for the first kind, and a Recruit's trial for the second.

## The flow

The final Gauntlet and the Recruit start together, as soon as the last change has merged, and the Recruit does not wait for the Gauntlet.
The two look at the series from different sides, the code and the use, and nothing one finds changes what the other has to do, so running them in parallel ends the series sooner at no extra cost.
The flow is shown below.

```mermaid
flowchart TD
    last(["Quartermaster: merges the last change of the series"]) --> gauntlet
    last --> recruit
    gauntlet["Gauntlet: reviews every diff of the series together"] --> checkf["Assayer: a fresh one validates the findings"]
    recruit["Recruit: tries what the series added, as a first-time user"] --> checks["Assayer: another fresh one validates the snags"]
    checkf --> backlog["Quartermaster: logs what was confirmed as defects and gaps, each with a priority"]
    checks --> backlog
    backlog --> report["Quartermaster: tells the Commander what was finished, what was found and what comes next"]
    report --> next(["Quartermaster: goes on with the next work"])
```

## The final Gauntlet

The Proofmaster, the Raider and the Assayer review every diff of the series together, as one change, from the commit before the first change to the commit after the last.
They work as in any other review: the same brief at the same time, each writing its findings to its own file, rated from F1 to F4 on the scale defined in [Build and review](0004-build-and-review.md#findings).
A fresh Assayer then validates their findings, merging duplicates and rejecting what does not hold.
If every reviewer reports "no issues found", no Assayer is needed.

The final Gauntlet is skipped for a series of one pull request that already had a Gauntlet, because it would review the same diff a second time.
The Recruit still runs for such a series.

## The Recruit's trial

The Recruit tries what the series added, as someone using it for the first time.
Its brief gives it the commit and says what the series added, but not how to use it, because a first-time user would not know that either.
It starts where a user would, from the README, the user documentation, the help text or the interface itself, and not from the source code or the design documents.
It picks real tasks that between them use every new part, and carries each one out from start to finish.

The Recruit writes down each snag as it happens, before it knows the answer, because being stuck is itself the finding.
It tries only what the series added and what a person has to go through to reach it.
It does not tour the rest of the product or review its code.
It reports and never fixes.
The [Recruit](0018-recruit.md) document describes the role.

The Recruit writes its snags to a file and replies with the path, or replies "no snags" if it met none.
A fresh Assayer, separate from the one that validates the Gauntlet, then validates the snags.
It tests each one, rejects what does not hold, and gives each confirmed snag a severity on the same F1 to F4 scale.

## What goes to the backlog

The series has already merged, so nothing found at this stage holds anything up.
Instead, the Quartermaster logs each confirmed finding and each confirmed snag in the backlog, as a defect if something does not work as intended or as a gap if something is missing.
It gives each item a priority from C1 to C4, from what the Assayer confirmed or a Forgemaster showed, as defined in the [backlog](../BACKLOG.md#priorities).
If the Commander gives an item a priority, theirs counts.

A C1 item is reported to the Commander right away, so that they can move it ahead of the work they have asked for.
Otherwise, backlog items wait until nothing the Commander asked for is left, and then the one of highest priority is taken first, as described in [Studies and decisions](0003-studies-and-decisions.md#how-work-starts).

Once the backlog is updated, the Quartermaster tells the Commander what the series finished, what was found and what comes next.
It then goes on with the next piece of work.

## Four scales, four meanings

The War Table uses four scales, and each answers a different question.
They are easy to confuse because in each of them 1 is the top step, so they use different letters and are never mixed.

| Scale | Used on | The question it answers | Defined in |
| --- | --- | --- | --- |
| Rank, R1 to R6 | A decision | Who makes the decision? | [Studies and decisions](0003-studies-and-decisions.md#the-chain-of-command) |
| Priority, P1 to P4 | A question | How urgently does it need an answer, judged by the work it blocks? | [Questions](../QUESTIONS.md#priorities) |
| Severity, F1 to F4 | A finding or snag | How bad is it, and may the change merge with it open? | [Build and review](0004-build-and-review.md#findings) |
| Backlog priority, C1 to C4 | A defect or gap | How much does it affect the project or its users, and so how soon is it fixed? | [Backlog](../BACKLOG.md#priorities) |

The scales are independent of each other.
A C1 defect does not need the Commander's decision before it is fixed, because its priority says how soon it is fixed and not who decides. Only a fix that itself needs a decision of rank R1 or R2 goes to the Commander.
A confirmed F1 finding does not become a C1 item by itself either: the severity says how bad the finding was for the change, and the backlog priority says how much it matters now that the change has merged.
In the same way, a P1 question is one that blocks all work, which says nothing about whether the Commander or an agent settles it.
