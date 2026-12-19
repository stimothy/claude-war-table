---
id: "0007"
title: Records
description: The records a project keeps for the War Table, who writes each and when it changes, how IDs stay unique across branches, how design documents stay true, and how the state is rebuilt after a restart.
createdAt: 2026-12-18T06:27:47Z
updatedAt: 2026-12-19T08:47:19Z
---

# Records

The records are the War Table's memory.
Agents start fresh, sessions end, and conversations are summarized, so nothing that has to last can live only in a conversation.
Every decision, open question, known defect and piece of unfinished work is written down in the project itself, where any agent and the Commander can read it, and where a restarted session can pick the work up again.

Every stage of the [process](0002-process.md) reads and writes these records.
This document describes what they are, who writes them, and the rules that keep them consistent.

## What a project keeps

Each project keeps its own records, in its own `docs/` folder.
How the records are organized as documents, and why, is explained in [Documentation system](0020-documentation-system.md). How each record is written, with its file names, front matter and sections, is set by the project's documentation rules, which in this repository are `.claude/rules/documentation.md`, read together with this repository's own additions in `.claude/rules/documentation-this-repo.md`.
If a project already has something that clashes with these records, such as a decision log in another form, the Quartermaster asks the Commander before it changes it.

| Record | Where | Who writes it | When it changes |
| --- | --- | --- | --- |
| Decision registry: the decisions in force, one or two sentences each | `docs/DECISIONS.md` | The Quartermaster | In the pull request that settles a decision. A decision that is replaced or removed leaves it. |
| Decision ledgers: every decision in full, with the Commander's own words | `docs/decisions/`, one file per day | The Quartermaster | In the pull request that settles a decision. Entries are never deleted. A decision no longer in force stays, marked so. |
| Questions: the open questions, each with a rank and a priority | `docs/QUESTIONS.md`, with a file for each in `docs/questions/` | The Quartermaster | Logged when the question is found. It leaves in the pull request that records its answer, or that makes it moot. |
| Backlog: open defects and gaps, each with a priority from C1 to C4 | `docs/BACKLOG.md`, with a file for each in `docs/backlog/` | The Quartermaster | Logged when the item is found and confirmed. It leaves in the pull request that fixes it. |
| Progress: what is in progress, what waits for the Commander, what is next and what is blocked | `docs/PROGRESS.md` | The Quartermaster | In the Quartermaster's next pull request, and in a pull request of its own when work stops near a usage limit. Finished work leaves it. |
| Design studies: the plan for one request whose work spans more than one pull request | `docs/study/` | A Scout, or the Quartermaster for a small topic | Merged before the work it studies begins. Removed in the last pull request of its series. |
| Design documents: how the system works | `docs/design/` | The Forgemaster | In the same commit as the code they describe. |

The docs index, `docs/README.md`, says what is where in `docs/`.
The Quartermaster updates it when a kind of record or document is added.

Only the Quartermaster creates records.
Other agents report what they find, and the Quartermaster decides what becomes a record.
This keeps one hand on the records, so that two agents never log the same item twice, and so that what is logged has been checked first.
The two exceptions are the design study, which its Scout writes, and the design documents, which the Forgemaster keeps true as part of its change.

## How a question becomes a decision

Questions and decisions are the records that change most often, and they are linked.
The path from one to the other is shown below.

```mermaid
flowchart TD
    study["Scout or Quartermaster: raises a question in a design study, or while planning work that needs none"] --> log
    agent["Any agent: asks a question in its reply"] --> log
    log["Quartermaster: logs the question with its rank and priority"] --> settle
    settle["Commander or Quartermaster: settles it, as its rank says"] --> record
    record["Quartermaster: writes the ledger entry and the registry row"] --> docs
    docs["Quartermaster: works the answer into the documents it affects"] --> remove
    remove["Quartermaster: removes the question and updates progress"]
```

All of the steps from the ledger entry onward land in the same pull request, so the default branch never holds a decision without its consequences, or an answered question that still looks open.
When the Commander decided, the ledger entry quotes their words verbatim, without fixing typos or wording, because the record of what they said must be exactly what they said.
A decision an agent took alone, above rank R6, is recorded the same way, without a question, as [Studies and decisions](0003-studies-and-decisions.md#the-chain-of-command) explains.

## The lifecycle of a design study

A design study is a working document.
It is merged to the default branch before the work it studies begins, so that every agent briefed on the work and the Commander read the same plan.
It is updated when the split changes after decisions are made.

It is removed in the last pull request of its series. That pull request also reduces each link to the study in the decision ledgers to the link's own text, as the documentation rule sets out, so that nothing an entry says changes and no entry is left with a dead link, other than a link inside a quotation of the Commander's words, which is never changed.
By then, what was worth keeping should already have moved into the design documents and the decision records, and the Quartermaster checks that it has before it removes the study.
Keeping a study after its work has landed would leave two accounts of the system, one of which would slowly go out of date.

## ID numbering across branches

Every record has an ID: `S` for a design study, `Q` for a question, `B` for a defect, `G` for a gap and `D` for a decision, each followed by four digits.
Design documents have bare four-digit IDs.
A new record takes the next number after the highest one on the default branch and in its history, so a number is never used twice.

Two branches that are open at the same time can still take the same number, because neither can see the other's new records.
So, each time the Quartermaster updates a branch from the default branch, it first checks for a clash, as shown below.

```mermaid
flowchart TD
    start(["Quartermaster: is about to update a branch from the default branch"]) --> clash{"Quartermaster: has the default branch taken a number this branch added?"}
    clash -->|"yes"| renumber["Quartermaster: gives the branch's record the next free number and changes every mention of it"]
    renumber --> commit["Quartermaster: commits the renumbering"]
    commit --> update
    clash -->|"no"| update["Quartermaster: updates the branch"]
    update --> conflict{"Quartermaster: do the indexes or the ledger conflict as text?"}
    conflict -->|"yes"| both["Quartermaster: keeps both sides"]
    conflict -->|"no"| done(["The branch is up to date"])
    both --> done
```

The record that is renumbered is always the branch's own, never the default branch's, because records on the default branch may already be linked from elsewhere.
A text conflict in an index table or a day's ledger usually means both sides added a row or an entry, so both are kept.
Before a branch names a record that so far only the default branch has, the branch is updated first, so that the name points at something the branch can see.

## Keeping the design documents true

The design documents explain the system, so that agents and people can find their way in it.
There is one for each major topic, starting with [Architecture](0001-architecture.md).
One that grows too large is split by subtopic, and one of the parts keeps the original ID.

- **They change with the code.** The Forgemaster updates the design documents in the same commit as the code they describe, and starts a new one when a change touches a part of the system that has none. The Proofmaster checks this in review, and the Quartermaster makes sure of it.
- **They are written for people.** Each one is clear prose in complete sentences, and a change is worked into the sentence, paragraph or section where it belongs, rather than added at the end. The Proofmaster checks this too.
- **They use diagrams where a diagram explains better than words.** Diagrams are Mermaid, with no colors or styles, so that they render in any theme. Each step in a diagram names who acts.

[Build and review](0004-build-and-review.md#documentation-keeps-up-with-the-code) describes how the Proofmaster checks documentation in review.

## Rebuilding the state after a restart

The Quartermaster is one long session, but it can be restarted, and its conversation can be summarized when it grows long.
Either way, what it remembers is no longer complete.

So, when a session starts or resumes, and after every summary, the Quartermaster rebuilds where things stand from the records: the progress file, the decision registry, the open questions and the backlog.
It adds what the repository itself shows, namely the open worktrees and the open pull requests, so that it picks up unfinished work before it starts anything new.
This is also why progress is written down in its own pull request when work stops near a usage limit: a fresh session must be able to carry on from the records alone.
