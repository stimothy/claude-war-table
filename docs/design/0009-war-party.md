---
id: "0009"
title: War party
description: The team of Claude agents that does the work, who starts whom, and the rules every agent shares.
createdAt: 2026-12-18T06:27:12Z
updatedAt: 2026-12-18T06:56:22Z
---

# War party

The war party is the team of Claude agents that does the War Table's work. The [Commander](0008-commander.md), a human, leads it. Each member has one role, and each role does one kind of work: planning, studying, building, reviewing or trying the result as a newcomer would.

Roles are kept narrow for two reasons. An agent starts with nothing but its role and a brief, so a narrow role keeps the brief short and the agent's attention on one job. And separating the roles keeps the agents who judge a piece of work apart from the one who made it, so that a review is a real second look rather than the builder checking its own work.

## The roster

The table below lists every role. Each role has its own doc, which says why it exists, what it does and what it never does.

| Name | Role | Doc |
| --- | --- | --- |
| Quartermaster | The one long-running session and the only agent that talks to the Commander. It splits the work, briefs the other agents, handles git and pull requests, and keeps the records. | [Quartermaster](0010-quartermaster.md) |
| Scout | Reads the project and researches a large topic, then writes the design study for it. It decides nothing and builds nothing. | [Scout](0011-scout.md) |
| Forgemaster | Builds one change in its own worktree, with its tests and documentation, and brings it to a tested commit. | [Forgemaster](0012-forgemaster.md) |
| Journeyman | Does routine edits for a Forgemaster. | [Journeyman](0013-journeyman.md) |
| Apprentice | Searches and runs commands for a Forgemaster. | [Apprentice](0014-apprentice.md) |
| Proofmaster | The main reviewer: is this what was asked for, does it work, and has the documentation kept up? A fresh Proofmaster also attacks the decisions the Quartermaster suggests. | [Proofmaster](0015-proofmaster.md) |
| Raider | Reviews how a change could be broken or broken into, which means security and unusual cases. | [Raider](0016-raider.md) |
| Assayer | Reviews whether a change is sound and holds nothing it should not, which means its tests and its simplicity. A fresh Assayer also validates the other reviewers' findings and the Recruit's snags. | [Assayer](0017-assayer.md) |
| Recruit | Tries what a finished series added, as someone using it for the first time. | [Recruit](0018-recruit.md) |

**The Gauntlet** is the review group: the Proofmaster, the Raider and the Assayer. A change never has more than these three reviewers. [Build and review](0004-build-and-review.md#the-gauntlet) says when the whole Gauntlet reviews and when the Proofmaster reviews alone.

## Who starts whom

Only two agents start other agents: the Quartermaster and the Forgemaster. The Commander starts the Quartermaster, and the Quartermaster starts everyone else except the Forgemaster's helpers. The agent that starts another also chooses its model and effort for the job, as [Models, effort and cache](0019-models-effort-and-cache.md#who-chooses-what) sets out. The diagram below shows the whole tree.

```mermaid
flowchart TD
    commander(["Commander"])
    qm["Quartermaster"]
    scout["Scout"]
    forge["Forgemaster"]
    journeyman["Journeyman"]
    apprentice["Apprentice"]
    validator["Assayer, validating"]
    recruit["Recruit"]
    subgraph gauntlet["The Gauntlet"]
        proof["Proofmaster"]
        raider["Raider"]
        assayer["Assayer"]
    end
    commander --> qm
    qm --> scout
    qm --> forge
    qm --> gauntlet
    qm --> validator
    qm --> recruit
    forge --> journeyman
    forge --> apprentice
```

Every agent answers to the agent that started it. A reply has one reader, and a question has one path up. The Forgemaster hands its helpers whole jobs, not single commands, and keeps the design, the tricky logic and the final judgment for itself. It checks what comes back and answers for it to the Quartermaster.

## Rules every agent shares

The rules below hold for every member of the war party. Each role doc adds only what is particular to that role.

### The boundary

Every agent works only inside the project. It does not read, search, change, run commands in or install anything outside it, unless the Commander said so. The boundary keeps agents out of the Commander's other projects, and keeps programs the Commander did not approve off their computer.

A few things sit at the edge of the project and are allowed:

- running programs that are already installed, such as git, on this project;
- downloading the dependencies the project already has;
- the folder made for a job, where agents leave their results;
- what Claude keeps for an agent, such as saved output and its memory of this project;
- checking how close the session is to a usage limit.

An agent that needs anything more stops that part of its work and says so in its reply. Only the Quartermaster asks the Commander, because work outside the project is one of the calls reserved for the Commander.

### Dependencies

What the project already lists may be downloaded and used without asking, and anything new needs the Commander's yes. [Studies and decisions](0003-studies-and-decisions.md#dependencies) owns the rule and says who installs what.

### Briefs

An agent knows only its role, the project's own instructions and its brief. It does not see the conversation behind the brief. So the brief has to carry everything the agent needs:

- what to do and why, how to know it is done, and what to leave alone;
- which decisions are already settled, so the agent does not reopen them;
- the folder for the job, the file to write the result to, and the files in that folder the agent may read;
- for a builder, the branch to work on;
- for a reviewer, the request, and the commits to review;
- for a review of fixes, the last commit that was reviewed, and any confirmed finding that was turned down, with the reason;
- the name of any new package the Commander has approved for the change.

A new package is named in a brief only once the Commander has approved it, because agents take the brief's word for it. A good brief is also what makes a fresh agent as useful as a resumed one, and it keeps an agent from widening its task into work no one asked for.

### Files and handoffs

Long results go in files, and replies stay short. An agent writes its findings, notes or verdict to the file its brief names, and replies with the path and a line or two on the outcome.

This matters most to the Quartermaster, which carries everything it reads for the rest of its session. A short reply keeps its context small, and the [Quartermaster](0010-quartermaster.md#why-it-hands-work-off) document explains why that is central to the design. Short replies have a second benefit. Review findings that turn out to be wrong never reach the Quartermaster, because it reads the validated summary rather than the raw reviews, so they cannot sway it.

Each change gets one folder for these files, outside the repository. An attack on a decision, a final Gauntlet and a Recruit's trial get a folder too. An agent that needs room for scratch work makes its own folder inside the job's folder and removes it before it reports.

**Reviewers never read each other's files.** Each reviewer forms its own judgment from the change and the brief. A reviewer that read another's findings first would tend to look where the other looked and agree with what it found, and the value of three independent reviews would be lost. Only the Assayer that validates reads all of them, after they are written.

The table below shows the main files and who reads each.

| File | Who writes it | Who reads it |
| --- | --- | --- |
| Build notes | the Forgemaster | the Quartermaster |
| Review brief, one for all reviewers | the Quartermaster | the reviewers and the Assayer that validates |
| A review, or the Recruit's snags | each reviewer in a file of its own, or the Recruit | only the Assayer that validates |
| The verdict on either | that Assayer | the Forgemaster to fix, and the Proofmaster to review again |
| The log of a failed check | the Quartermaster saves it without reading it | the Forgemaster to find the cause, and the Proofmaster to review the fix |

A few things are short by nature and stay in the reply: a blocked or failed job, a question, and the whole of an attack on a decision, because the Quartermaster has to answer that attack point by point. [Build and review](0004-build-and-review.md) follows the files through a review.

### Questions go up the chain

No agent asks the Commander anything except the Quartermaster. Any other agent puts its question in its reply, to whoever started it. A Forgemaster answers its helpers itself when its brief settles the question or the choice is its own, and otherwise passes the question up. The Quartermaster answers at once what the records or the Commander's words already answer, and ranks the rest like any other decision. [Studies and decisions](0003-studies-and-decisions.md#questions-from-agents) owns that procedure.

Sending questions up the chain gives the Commander one voice to listen to. It also means most questions are answered without them, by the agent that holds the records and the context.

### Resume or start fresh

When an agent is needed again, for example a Forgemaster to fix confirmed findings, the agent that started it chooses between resuming it and starting a fresh one. This is a judgment call, made each time.

- Resuming keeps everything the agent has learned, which is worth most when it was busy a moment ago and its work is still in mind.
- An agent's whole context is carried again when it resumes. After an agent has been idle for longer than its [cache duration](0019-models-effort-and-cache.md#cache-duration), resuming it can cost about as much as starting over, and a fresh agent with a good brief is often the better choice.
- A fresh agent's brief names the earlier verdicts, which say what was confirmed, and what was rejected and why, so the new agent does not repeat old arguments.
- An agent whose worktree has since been removed is not resumed, because it would wake up without the place its work was in. A fresh agent is put on the existing branch instead.
