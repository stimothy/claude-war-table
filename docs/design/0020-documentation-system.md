---
id: "0020"
title: Documentation system
description: How a project's documents are organized for the War Table, from the entry points to the decision ledgers, why each is shaped the way it is, and what carries over to every project.
createdAt: 2026-12-19T04:24:59Z
updatedAt: 2026-12-19T08:13:10Z
---

# Documentation system

The documentation system is the set of documents a project keeps for the War Table, together with the conventions they are written by.
It covers the two entry points, the docs index, and every kind of document under `docs/`: the design documents, the design studies, progress, the questions, the backlog and the decisions.

[Records](0007-records.md) describes the same documents from the side of the process: who writes each record and when it changes as work moves through the stages.
This document describes how the documents are organized, how they fit together, and why each is shaped the way it is.
How each one is written, with its file names, front matter and sections, is set by the [documentation rules](../../.claude/rules/documentation.md), which this document links to rather than repeats.

## Why it is part of the design

Every agent in the war party starts with no memory of earlier work, and the Quartermaster's own memory is summarized as its session grows.
So the project's documents are the one thing that every agent and the Commander read in common.
A brief can name a decision, a question or a design document, and the agent that receives it can open the file and find it there.
This is the idea that [the records are the memory](0001-architecture.md#the-ideas-behind-the-design), and the documentation system is the form that memory takes.

The system is not particular to this repository.
Every project the War Table works in keeps the same kinds of documents, in the same places, written by the same conventions.
An agent that moves from one project to another finds its way by the same entry points and the same index, and the Commander reads every project's decisions and questions in the same form.
That is why the system is described as part of the design and not only as this repository's house style.

## The parts

A reader comes in through an entry point, which leads to the docs index, which links every kind of document under `docs/`.
The following diagram shows that path.

```mermaid
flowchart TD
    person(["A person, such as the Commander"])
    agent(["An agent"])
    readme["README.md"]
    instructions["CLAUDE.md or AGENTS.md: the project's instructions"]
    other["The other, where there is one: an AGENTS.md that points, or a CLAUDE.md that imports"]
    index["docs/README.md: the docs index"]
    design["Design documents"]
    studies["Design studies"]
    progress["Progress"]
    questions["Questions"]
    backlog["Backlog"]
    decisions["Decisions"]
    person -->|"starts at"| readme
    agent -->|"starts at"| instructions
    other -->|"points to or imports"| instructions
    readme -->|"points to"| index
    instructions -->|"points to"| index
    index --> design
    index --> studies
    index --> progress
    index --> questions
    index --> backlog
    index --> decisions
```

### The entry points

A project has two entry points, one for each kind of reader.
`README.md` is for people. It says what the project is, how to set it up, how to find your way around it and how to develop in it, in well-written prose.
The project's instructions are for agents. They are dense and imperative, with the exact commands and paths an agent needs to work in the project.
They are kept in one of `CLAUDE.md`, at the root or in `.claude/`, and `AGENTS.md`, and a project needs only the one that holds them.
When a project has both, an `AGENTS.md` points to the `CLAUDE.md` that holds the instructions, and a `CLAUDE.md` imports the `AGENTS.md` that holds them, because Claude Code reads only `CLAUDE.md` when both exist and reads `AGENTS.md` only through an import.
The other file holds no instructions of its own, so that the two can never disagree.

Both entry points point to the docs index for everything else, so neither has to list every document.

### The docs index

`docs/README.md` links each directory and document under `docs/` and says what each one is for.
It is the one map of the documentation, and it changes in the same pull request that adds, renames or removes a document or directory.

### Design documents

The design documents, in `docs/design/`, describe what the system is and how it works.
Each one covers a single major topic, and together they are the current account of the system: they are changed whenever the system changes, so that they never describe something that is no longer true.
They are the long-lived part of the documentation. A design document is split when it grows too large, and one that is retired is deleted, with its ID never used again.
[Keeping the design documents true](0007-records.md#keeping-the-design-documents-true) says who keeps them up to date and how that is checked.

### Design studies

A design study, in `docs/study/`, is the plan for one request whose work spans more than one pull request.
It is a working document rather than a description of the system. It is merged before the work begins, so that everyone briefed on the work reads the same plan, and it is removed in the last pull request of its series.
By then, what was worth keeping has moved into the design documents and the decisions, so the study would only be a second account of the system that slowly goes out of date.
[The lifecycle of a design study](0007-records.md#the-lifecycle-of-a-design-study) describes this in full.

### Progress

`docs/PROGRESS.md` says where work stands right now: what is in progress, what waits on the Commander, what is next and what is blocked.
It holds only unfinished work, and only work that spans more than one pull request or session, or that waits or is blocked.
Work leaves it in the pull request that lands it, because progress keeps no history. In this repository, the generated release notes record what has landed.
It is one of the records a restarted session reads to pick the work back up.

### Questions

The questions log, `docs/QUESTIONS.md`, lists the open questions that current or upcoming work needs answered, and each question has a file of its own in `docs/questions/` with its context, details and options.
Each question carries a rank, which says who settles it, and a priority, which says how urgently, as [Studies and decisions](0003-studies-and-decisions.md#questions-rank-and-priority) explains.
The log holds only open questions. An answered question leaves it and becomes a decision, and a question that no longer matters is withdrawn.

### Backlog

The backlog, `docs/BACKLOG.md`, lists the open defects and gaps: things that do not work as intended and things that are missing.
Like the questions, it is an index with a file of its own for each item in `docs/backlog/`, and like the questions, it holds only what is open. An item leaves it in the pull request that fixes it, or when it is dropped.
The backlog can be read by anyone who can read the project, so an undisclosed security vulnerability is never logged there.

### Decisions

Decisions are kept in two forms.
The registry, `docs/DECISIONS.md`, lists the decisions in force, each in one or two short sentences, so that a reader can check quickly what has been settled before changing something.
The daily ledgers in `docs/decisions/` record every decision in full: its context, its details, its consequences and, when the Commander decided, the Commander's own words, quoted verbatim.

The ledgers are the only part of the system that keeps history.
They are append-only: an entry is never deleted or rewritten, and a decision that is replaced or removed stays in its ledger, marked so, while its row leaves the registry. The one other change an old entry takes is to a link whose target has gone. When a file it links to is deleted, the link is reduced to its text, and when a file or heading it links to moves, the link follows it, so what the entry says never changes. For the same reason, an entry names a study, a question or a backlog item by its ID as plain text, because those files are deleted once their work is done, and the Git history keeps them.
This lets anyone trace why the project is the way it is, long after the conversation that settled it has gone.

### What is current and what is history

The parts differ most in what they keep.
The design documents describe the system as it is now. Progress, the questions, the backlog and the registry hold only what is open or in force, and a study lives only as long as its series.
The ledgers alone keep history, and the Git history keeps the rest, together with the generated release notes in this repository.
So a reader never has to work out which part of a document is still true: whatever a document holds, apart from a ledger, is current.

## The conventions

A few conventions run through every document in the system, and each has a reason.

- **One purpose per document.** Each document has a single job, so a reader knows where to look, and each fact has one home where it can be kept true.
- **An index for each collection.** Every collection of files has an index whose rows hold the values from each file's front matter, and the registry's rows hold those of each ledger entry. The index lets a reader scan a collection in one place and open only the file they need, which matters because every file an agent reads costs context. The rows and the front matter are kept in sync, so the two never disagree.
- **IDs that are never reused.** Every design document, study, question, backlog item and decision has a four-digit ID: bare for a design document, and with a prefix for the rest, `S` for a study, `Q` for a question, `B` for a defect, `G` for a gap and `D` for a decision. A new item takes the next unused number, and a number is never used again, so an ID that a ledger entry or a pull request mentions always means the same thing. [ID numbering across branches](0007-records.md#id-numbering-across-branches) says how two branches avoid taking the same number.
- **UTC timestamps.** Every timestamp is in UTC, and the ledgers are named by UTC day, so that times written by different people and agents on different machines can be compared directly.
- **Link instead of copy.** A document links to the one that holds a fact rather than repeating it, because a copy goes out of date the first time the original changes.
- **Work a change in where it belongs.** A change is written into the sentence, paragraph or section it concerns, never tacked onto the end, so that a document reads as one account rather than a pile of amendments. Index tables and the append-only ledger are the exceptions.
- **The same pull request.** Every document a change affects is updated in the same pull request as the change, so they land on the default branch together, and the default branch never holds a change without its documentation.
- **Written for people and agents alike.** The shared documents are clear prose in complete sentences, with no shorthand that only an agent would follow, so that the Commander can read everything the agents read. The exception is the project's instructions in `CLAUDE.md` or `AGENTS.md`, which are written for agents.
- **Mermaid diagrams.** Where a picture explains better than words, the documents use a small Mermaid diagram, introduced by a sentence and with no colors or styles, so that it renders on GitHub in any theme.

## The rule files

A project's rule files together are the single source of truth for how each document is written in it: its name, its front matter, its sections and its lifecycle.

The first is the [documentation rules](../../.claude/rules/documentation.md), in `.claude/rules/documentation.md`.
They are the portable rule. Every sentence in them holds in any project the War Table is installed in, so the file can be copied into another project as it is. Beyond the War Table itself, they assume only that the project is hosted on GitHub, they say "the default branch" and name no merge method, and they link to the war party's guide, `.claude/war-table/README.md`, for the chain of command and the priorities.

The second is the project's own documentation rule, which holds the project's own additions, such as a process answer that changes how its docs are written.
In a project the War Table is installed in, the installer owns the portable rule and replaces it whenever the War Table is updated, so the project does not edit it.
The project's own documentation rule is a file in `.claude/rules/` whose name starts with `documentation-`, and a project that has none creates `.claude/rules/documentation-project.md` when it first needs one.
It is read together with the portable rule, its `paths` cover at least the same files, and where the two differ it governs and names the rule it changes.
The installer never installs a file whose name matches `documentation-*.md`, so a project's own rule is never overwritten.

In this repository, the project's own documentation rule is [.claude/rules/documentation-this-repo.md](../../.claude/rules/documentation-this-repo.md), which is never copied into another project.
This repository is where the portable rule is written, so here a change to the portable rule is made in `documentation.md` itself.
The repository's own rule holds what is true only here: that `CLAUDE.md` holds the instructions and `AGENTS.md` only points to it, the squash merge onto `master`, `CONTRIBUTING.md` among the documents kept in sync, the agent files in `agents/` and the war party's guide being written from the design documents, how the seeds in `seed/` are written, the markdownlint setting, the exceptions in older ledger entries, the generated release notes as the reason finished work leaves progress, and the links to this repository's design documents and to the Ranks and Priorities sections of its questions log and backlog.

Each rule file's `paths` front matter names the files it governs, so an agent has the rules loaded whenever it works on one of those files. This repository's own rule also names `seed/`, and tells an agent editing a seed to read the portable rule too.

This document and the rule files have different jobs.
This document explains the system and the reasons for its shape, and it changes only when the design changes.
The rule files hold the exact formats an author follows while writing, and each format is written down in only one of them, so that it cannot drift between two copies.

## What carries over and what is a project's own

What carries over to every project is the structure and the conventions above: the entry points, the docs index, each kind of document with its purpose and its lifecycle, and the rules for writing them in the portable rule.
What a project writes in them is its own: its design, its decisions, its questions, its backlog and its progress, the commands and workflow in its instructions, and its own documentation rule.
If a project already keeps something that clashes with these documents, such as a decision log in another form, the Quartermaster asks the Commander before it changes it, as [What a project keeps](0007-records.md#what-a-project-keeps) says.

Some of what this repository's files say is particular to this repository and does not carry over.

- The Git and CodeRabbit rules in [CLAUDE.md](../../CLAUDE.md) are this repository's pull request workflow.
- Two decisions, each made once on the Commander's instruction, are the exceptions to the append-only rule. Decision [D0010](../decisions/2026-12-18.md#d0010-the-commander) renamed the Commander's title inside existing ledger entries. Decision [D0039](../decisions/2026-12-19.md#d0039-records-name-an-agent-by-its-role) changed the Decided By line of each entry an agent had decided, so that it names the agent's role.
- Decisions D0001 to D0007 keep longer Decision lines in their ledger entries, because they predate the rule that keeps a decision to one or two short sentences.
- This repository's own rule file, which [The rule files](#the-rule-files) describes, records the two exceptions above.

The [installer](0022-installer.md) sets the documentation system up in another project. It installs the portable rule as a file it owns and updates on every run, and it seeds whatever parts of the `docs/` layout are missing, together with the entry points when the project has none. A seeded file is the project's own from then on, so the War Table's own text lives only in the installed rule and the war party's guide, and the seeds link to them.
