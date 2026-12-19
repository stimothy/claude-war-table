---
id: "0001"
title: Architecture
description: "What the War Table is, the parts it is made of and how they fit together, with the master diagram of the whole process. Start here."
createdAt: 2026-12-17T06:21:02Z
updatedAt: 2026-12-19T07:03:10Z
---

# Architecture

The Claude War Table is a way of building software with a team of Claude agents that one person leads.
That person is the [Commander](0008-commander.md). The agents are the [war party](0009-war-party.md), and each of them has a single role.
The Commander says what they want, and the war party studies it, decides what it may decide, builds it, reviews it and merges it, following one [process](0002-process.md).

This document is the place to start. It names the parts, shows how they fit together, and points to the document that explains each one.

## What the War Table is for

A single agent that plans, builds and checks its own work tends to believe its own account of that work.
The War Table separates those jobs. One agent builds a change, others try to find what is wrong with it, and another checks whether what they found is real.

It is also built around the Commander's time and attention.
The Commander talks to one agent only, makes the decisions that are theirs to make, and is not asked to approve each step.
Work that does not depend on an answer from them carries on.

## The parts

The War Table has four parts.

- **The Commander** is the person the War Table works for. They bring the work, own the project's direction and taste, and make every decision that is hard to undo. The [Commander](0008-commander.md) document describes them.
- **The war party** is the team of agents. The [war party](0009-war-party.md) document introduces all of them, and each role has a document of its own.
- **The process** is the path every piece of work follows, from the Commander's request to the last merged change. The [process](0002-process.md) document gives the overview and links to a document for each stage.
- **The records** are what the project remembers: the decisions, the open questions, the backlog, the progress and the design documents. The [records](0007-records.md) document describes them, and the [documentation system](0020-documentation-system.md) document explains how they are organized as documents, the same way in every project.

The following diagram shows how the four parts relate.

```mermaid
flowchart LR
    commander(["Commander"])
    quartermaster["Quartermaster"]
    party["`The rest of the war party:
        Scout, Forgemaster, Journeyman, Apprentice,
        Proofmaster, Raider, Assayer, Recruit`"]
    records[("Records")]
    commander -->|"requests and decisions"| quartermaster
    quartermaster -->|"options, and the calls it made itself"| commander
    quartermaster -->|"briefs"| party
    party -->|"results and questions"| quartermaster
    quartermaster <-->|"keeps, and rebuilds its state from"| records
```

The [Quartermaster](0010-quartermaster.md) sits in the middle. It is the one long-running session, the only agent the Commander talks to, and the one that starts every other agent apart from the Forgemaster's helpers.
Each of the others is started for one job, does it, and reports back.

### The war party at a glance

| Role | What it is for |
| --- | --- |
| [Quartermaster](0010-quartermaster.md) | Runs the work: splits it, briefs the other agents, handles git and pull requests, keeps the records, and talks to the Commander. |
| [Scout](0011-scout.md) | Studies a topic before work on it begins, and writes the design study. |
| [Forgemaster](0012-forgemaster.md) | Builds one change, with its tests and its documentation. |
| [Journeyman](0013-journeyman.md) | Does routine edits for a Forgemaster. |
| [Apprentice](0014-apprentice.md) | Searches and runs commands for a Forgemaster. |
| [Proofmaster](0015-proofmaster.md) | The main reviewer. It also attacks the decisions the Quartermaster suggests. |
| [Raider](0016-raider.md) | The reviewer who looks for ways to break the change, or to break into it. |
| [Assayer](0017-assayer.md) | The reviewer who asks whether the change is sound. A fresh Assayer also validates what the reviewers found. |
| [Recruit](0018-recruit.md) | Tries what a finished series added, as someone using it for the first time. |

The Proofmaster, the Raider and the Assayer review together as **the Gauntlet**.

## The master diagram

The following diagram shows the whole process on one page: the four stages, who acts in each, and how work moves from one to the next.
It leaves out the details so that the shape is visible. Each stage has its own document, with its own diagrams, linked below.

```mermaid
flowchart TD
    commander(["Commander: brings an idea, a request or a standing directive"])
    backlog[("Backlog: defects and gaps")]

    subgraph decide ["Stage 1: Study and decide"]
        split["Quartermaster: splits the work into small changes"]
        study["Scout or Quartermaster: writes the design study"]
        rank{"Quartermaster: who settles each question?"}
        cdecides["Commander: decides"]
        suggest["Quartermaster: suggests a decision, and a Proofmaster attacks it"]
        record["Quartermaster: records the decisions"]
        split -->|"more than one pull request"| study
        split -->|"one pull request: no study"| rank
        study --> rank
        rank -->|"R1 and R2"| cdecides
        rank -->|"R3 and R4"| suggest
        rank -->|"R5: an agent decides and flags it"| record
        suggest -->|"agreed"| record
        suggest -->|"no agreement in two rounds"| cdecides
        cdecides --> record
    end

    subgraph build ["Stage 2: Build and review"]
        forge["Forgemaster: builds the change, with Journeymen and Apprentices"]
        gauntlet["Gauntlet: Proofmaster, Raider and Assayer review"]
        validate["Assayer: a fresh one validates the findings"]
        fix["Forgemaster: fixes what was confirmed"]
        forge --> gauntlet --> validate
        validate -->|"F1 or F2 confirmed"| fix
        fix -->|"the Proofmaster reviews again"| validate
    end

    subgraph merge ["Stage 3: Pull request and merge"]
        pr["Quartermaster: opens the pull request and waits for the checks"]
        mark{"Quartermaster: has it hit the proof mark?"}
        merged["Quartermaster: merges without asking"]
        pr --> mark
        mark -->|"yes"| merged
    end

    subgraph finish ["Stage 4: End of a series"]
        final["Gauntlet: reviews the whole series"]
        recruit["Recruit: tries it as a first-time user"]
        confirm["Assayer: fresh ones validate the findings and the snags"]
        final --> confirm
        recruit --> confirm
    end

    commander --> split
    backlog -->|"when no request is left"| split
    record --> forge
    validate -->|"no F1 or F2 left"| pr
    mark -->|"no: a check failed"| fix
    merged -->|"more changes in the series"| forge
    merged -->|"last change of the series"| final
    merged -->|"last change of the series"| recruit
    confirm -->|"confirmed defects and gaps"| backlog
```

Read from the top, the diagram tells the following story.

1. **Study and decide.** Work comes from the Commander, or from the backlog when nothing the Commander asked for is left. The Quartermaster splits it into small changes, and, when the work spans more than one pull request, a study sets out the approach and the decisions it needs. Each decision becomes a question with a rank, which says who settles it, and a priority, which says how urgently. [Studies and decisions](0003-studies-and-decisions.md) has the details.
2. **Build and review.** One Forgemaster builds each change, and several can work at once. The Gauntlet reviews the result, and a fresh Assayer checks that each finding is real before anyone acts on it. [Build and review](0004-build-and-review.md) has the details.
3. **Pull request and merge.** The Quartermaster opens the pull request and waits for the checks. A change that has hit the proof mark merges without the Commander being asked. [Pull request and merge](0005-pull-request-and-merge.md) has the details.
4. **End of a series.** When the last change of a request has merged, the Gauntlet reviews the whole series while a Recruit tries it out. What they confirm goes into the backlog, which feeds the first stage again. [End of a series](0006-end-of-a-series.md) has the details.

## The ideas behind the design

A few ideas explain most of the rules in the other documents.

- **One voice to the Commander.** Only the Quartermaster talks to the Commander. Questions from every other agent travel up to it first, so the Commander has one conversation to follow instead of many.
- **Decisions are made at the right level.** Every decision has a rank in the chain of command, from a mechanical choice any agent makes alone to a call that only the Commander makes. A call an agent makes alone is recorded and shown to the Commander, who can change it.
- **Nobody marks their own work.** The agent that builds a change does not review it, the reviewers do not read each other's findings, and a fresh agent validates those findings before they count.
- **Small changes.** Work is split into changes that can each be reviewed alone, because a small change is easier to check, to merge and to undo.
- **The records are the memory.** An agent's own memory ends with its job, and the Quartermaster's is summarized as its session grows. What must last is written into the project's records, and the Quartermaster rebuilds where things stand from them.
- **Context is a cost.** The Quartermaster's session lasts for the whole of the work, so everything it reads is carried along from then on. It hands work to other agents and takes back short results, unless doing a small job itself is plainly cheaper.
- **A failure becomes a rule.** When something goes wrong, the fix covers the whole class of mistake, and the lesson is built into a check or a written rule so that it does not come back.

## Models, agent files and the installer

These documents define the roles, the process and the rules.
How each role's model, effort and cache duration are chosen is defined in [Models, effort and cache](0019-models-effort-and-cache.md).
Each role is also written as an agent file in `agents/`, as [Agent files](0021-agent-files.md) describes. The agents have no tool restrictions and no hooks: they are bounded by their written instructions alone.
The [Installer](0022-installer.md) document describes how the agent files, the [documentation system](0020-documentation-system.md) and the war party's guide are installed into a project, and updated there, by the `war-table` command.

## The design documents

| Document | What it explains |
| --- | --- |
| [Process](0002-process.md) | The whole process in overview, and the rules that span its stages. |
| [Studies and decisions](0003-studies-and-decisions.md) | How work starts, the design study, questions, the chain of command and how decisions are made and recorded. |
| [Build and review](0004-build-and-review.md) | How a change is built, reviewed and fixed, and how findings are graded. |
| [Pull request and merge](0005-pull-request-and-merge.md) | The checks, the proof mark and the merge. |
| [End of a series](0006-end-of-a-series.md) | The final review and the Recruit's trial. |
| [Records](0007-records.md) | What a project keeps on record, and who keeps it. |
| [Documentation system](0020-documentation-system.md) | How a project's documents are organized, why, and what carries over to every project. |
| [Commander](0008-commander.md) | The person the War Table works for. |
| [War party](0009-war-party.md) | The team as a whole, and the rules every agent shares. |
| [Models, effort and cache](0019-models-effort-and-cache.md) | How each role's model, effort level and cache duration are chosen, and by whom. |
| [Agent files](0021-agent-files.md) | The file that turns each role into an agent, how it is written from these documents, and why agents are bounded by instruction alone. |
| [Installer](0022-installer.md) | How the War Table is installed into a project and updated there. |
| [Quartermaster](0010-quartermaster.md) to [Recruit](0018-recruit.md) | One document for each role, listed in [the table above](#the-war-party-at-a-glance). |
