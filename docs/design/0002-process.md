---
id: "0002"
title: Process
description: An overview of the process the war party follows, from the Commander's request to the end of a series, with the rules that span every stage.
createdAt: 2026-12-18T06:27:47Z
updatedAt: 2026-12-19T09:26:29Z
---

# Process

This document gives the whole journey of a piece of work through the War Table, from the moment the Commander brings a request to the moment the last change it led to has been merged and tried out.
Each stage has a short section here and a document of its own with the details, the reasoning and the diagrams of its flow.
The roles named below are described in the [Commander](0008-commander.md) and [war party](0009-war-party.md) documents, and in the role documents that follow them.

## The shape of the process

The process is built around a few ideas that recur in every stage.

- **Work is split small.** A request is broken into small changes, each of which can be reviewed on its own. Small changes are cheaper to review well, and several can be built at the same time.
- **Thinking comes before building.** Each request is planned, in a design study when its work spans more than one pull request, and its open questions are settled, by the right person, before the work that depends on them begins.
- **Nothing merges on the builder's word.** Every change is reviewed by agents that did not build it, and every finding is checked by an agent that did not raise it.
- **The Commander decides what only they should decide.** A fixed chain of command says which decisions are the Commander's and which the war party may take, so that the Commander is asked about direction, taste and things that are hard to undo, and not about the rest.
- **The records are the memory.** Decisions, questions, defects, gaps and progress are written down in the project, so that the work can be picked up again by anyone, at any time.

## The stages at a glance

The diagram below shows the stages and how they loop.
A request becomes a series of changes, and each change goes round the build, review and merge loop on its own, while the others move through it in parallel.
When the last change of the series has merged, the series as a whole is tried out, and whatever that finds goes to the backlog, which feeds new work in turn.

```mermaid
flowchart TD
    request(["Commander: brings a request"]) --> split
    backlog[("Backlog")] -->|"when no request is left"| split
    split["Quartermaster: sizes the work and splits it into changes"] -->|"more than one pull request"| study
    split -->|"one pull request: no study"| decide
    study["Scout or Quartermaster: writes the design study"] --> decide
    decide["Commander or Quartermaster: settles the questions by rank"] --> build
    build["Forgemaster: builds one change"] --> review
    build -.->|"a question comes up"| decide
    review["Gauntlet: reviews the change"] -->|"F1 or F2 confirmed"| build
    review -->|"nothing serious left"| merge
    merge["Quartermaster: opens a pull request and merges at the proof mark"] -->|"a check fails"| build
    merge --> last{"Quartermaster: was it the last change in the series?"}
    last -->|"no: the other changes carry on"| build
    last -->|"yes"| finale["Gauntlet and Recruit: try the whole series"]
    finale -->|"confirmed findings and snags"| backlog
```

## Work starts

Work comes from two places.
The Commander brings an idea, a request or a standing directive, and shapes it with the Quartermaster, which is the only member of the war party that talks to them.
What the Commander asked for always goes first.
When none of it is left, the Quartermaster takes the defect or gap of highest priority from the backlog.

[Studies and decisions](0003-studies-and-decisions.md#how-work-starts) describes how work starts.

## Study and decide

The Quartermaster sizes the request.
Work that spans more than one pull request is written up as a design study, and work that fits in one needs none, because the Forgemaster's brief carries its plan instead.
A Scout writes the study for a large topic, and the Quartermaster writes it itself for a small one.
The study sets out the goal, what exists today, the approach and its alternatives, the split into small changes, the decisions the work needs, and the risks.
It is merged to the default branch before the work it studies begins, and it is removed again in the last pull request of its series.

Each decision the work needs becomes a question with two labels: a rank, which says who decides it, and a priority, which says how urgently it needs an answer.
The ranks form the chain of command, from R1, which only the Commander may decide, down to R6, which any agent may simply do.
Some decisions go to the Commander, some are suggested by the Quartermaster and attacked by a fresh Proofmaster before they stand, and small ones are taken by an agent and flagged.
Every decision is recorded, and the split is checked against the decisions before building starts.

[Studies and decisions](0003-studies-and-decisions.md) describes the study, the chain of command, how a decision is attacked and recorded, the rule for dependencies and how questions from agents are handled.

## Build and review

The Quartermaster starts one Forgemaster for each change, each in its own worktree, and several can run at once.
The Forgemaster builds the change with its tests and its documentation, with Journeymen and Apprentices for routine jobs, and hands back a short reply with its notes in a file.
The Quartermaster reads the diff itself, then sends the change to review: the Proofmaster alone for a change to documentation only, and the full Gauntlet of Proofmaster, Raider and Assayer for a change to code.

Each reviewer rates its findings from F1, the most serious, to F4, polish.
A fresh Assayer then validates every finding, so that only confirmed findings are fixed.
While a confirmed F1 or F2 finding is open, the Forgemaster fixes it and the Proofmaster reviews again, for up to three reviews in all.

[Build and review](0004-build-and-review.md) describes the build, the handoff, the Gauntlet, the finding scale, validation and the review rounds.

## Pull request and merge

The Quartermaster pushes the change, opens a draft pull request and waits for the quick checks.
When the change's turn comes, it updates the branch from the default branch, updates the records and marks the pull request ready, which starts the full checks.
Only one pull request is marked ready at a time, because each merge leaves the others behind.
A change that reaches the proof mark, which means its required checks are green and no F1 or F2 finding is open, merges without asking the Commander.
After the merge, the Quartermaster cleans up the worktrees and branches of everyone who worked on it.

[Pull request and merge](0005-pull-request-and-merge.md) describes the checks, the proof mark, the order of pull requests and what happens when a check fails.

## End of a series

When the last change of a series has merged, two things happen in parallel.
A final Gauntlet reviews every diff of the series together, and a Recruit tries what the series added, as someone using it for the first time.
A fresh Assayer validates each of the two reports, and what they confirm goes into the backlog as defects and gaps.
The Quartermaster then tells the Commander what was finished and what was found, and goes on with the next piece of work.

[End of a series](0006-end-of-a-series.md) describes the final review, the Recruit's trial and how backlog priority differs from the other scales.

## The records

Every stage leaves its trace in the project's records: the decision registry and its daily ledgers, the open questions, the backlog, the progress file, the design studies and the design documents.
The Quartermaster creates every record apart from two: the design study, which a Scout writes for a large topic, and the design documents, which the Forgemaster keeps true in the same change as the code.
After a restart, the Quartermaster rebuilds where things stand from these records.

[Records](0007-records.md) describes each record, who writes it, when it changes and how IDs stay unique across branches.

## When the Commander is called in

Most of the process runs without the Commander, but some events always come back to them:

- a decision of rank R1 or R2, and any decision the Quartermaster and an attacking Proofmaster could not agree on;
- a planned question of rank R4, which waits in their queue together with the decision the Quartermaster suggests;
- a need for anything outside the project;
- a dependency that would serve better than building something, put to them as an option;
- a change that still has an F1 or F2 finding open after three reviews;
- a check that still fails after three attempts to fix it, or that never finishes;
- a defect or gap of priority C1, reported as soon as it is logged;
- the report at the end of each series;
- a stop near a usage limit;
- every call an agent made alone above R6, called out as theirs to change.

The [Commander](0008-commander.md) document describes the Commander's side of the process.

## Rules that span every stage

### Usage limits

The war party works on the Commander's Claude usage, which has limits that reset over time.
Running into a limit in the middle of a change would leave work half done and nothing written down about it.
So, before each new piece of work, the Quartermaster checks how much of the limits is used.
When it is close to a usage limit, it does three things:

1. It starts nothing new. Agents that are already running finish and commit their work.
2. It records where the work stands and what comes next in the progress file, in a pull request of its own, so that a fresh session could carry on from it.
3. It tells the Commander which limit it is close to and when that limit resets, and waits. The Commander wakes it again. It sets no timer for itself.

If the usage cannot be read, the Quartermaster keeps working, the backlog included, because stopping on an unknown would waste the time the limit leaves.

### Failure to rule

When a failure is seen, in review, in a check or in use, the war party does not only fix the one instance.
It turns the failure into a rule, in six steps:

1. A failure is seen.
2. The class of mistake is named, not just the single instance.
3. Every sibling of it is fixed, in code and in prose.
4. The fix is encoded so that the mistake cannot easily come back. A tool that makes the mistake impossible is preferred, then a mechanical check, then a test, and a written rule only last.
5. The rule is enforced, in the checks or in the instructions.
6. The rules are pruned and kept within a budget, because rules that nobody can read in full stop being followed.

The order of preference in step 4 follows from step 6: a tool or a check works without anyone having to read it, while every written rule adds to what agents and people must carry.
The Forgemaster does steps 2 to 4 inside its own change.
The Quartermaster does steps 5 and 6 across the project.
The same mistake found outside the change goes to the backlog, and removing or loosening a check goes to the Commander, because which checks guard the project is theirs to decide.
