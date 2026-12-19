---
id: "0003"
title: Studies and decisions
description: How work starts, how a request is split and, when its work spans more than one pull request, written up as a design study, and how each decision it needs is ranked, settled, attacked and recorded through the chain of command.
createdAt: 2026-12-18T06:27:47Z
updatedAt: 2026-12-19T05:08:27Z
---

# Studies and decisions

This stage turns a request into work that is ready to build.
It comes first in the [process](0002-process.md): a request arrives, it is split into small changes, a design study sets out how it will be done when the work spans more than one pull request, and every decision the work needs is settled by the right person and recorded.
Building, described in [Build and review](0004-build-and-review.md), starts only on work whose decisions are settled.

The reason for this stage is cost.
A wrong decision found during review means rebuilding, and a decision that was the Commander's to make but was taken by an agent means undoing work the Commander never agreed to.
Settling the questions first, with each one going to the right person, avoids both.

## How work starts

Work comes from two places, in a fixed order.

1. The Commander brings an idea, a request or a standing directive, and shapes it with the Quartermaster. The Quartermaster asks about what only the Commander can answer, such as what they want and why, and finds out the rest from the project itself. What the Commander asked for always goes first.
2. When nothing the Commander asked for is left to do, the Quartermaster takes the defect or gap of highest [priority](../BACKLOG.md#priorities) from the backlog. That item then goes through the same steps as a request.

## The split

The Quartermaster sizes the work and breaks it into small changes.
Each change must be reviewable on its own: a reviewer should be able to judge it without holding the rest of the series in mind.
The split also says which changes can be built at the same time, which is the case when they do not touch the same files.
All the changes split from one request together form a series, and the series ends when the last of them has merged, as described in [End of a series](0006-end-of-a-series.md).

The sizing also decides whether the work needs a design study, as the next section describes.
When it does, the split is written into the study, and it is checked again once the study's decisions are made, because a decision can change how the work divides.

## The design study

A design study is the written plan for one request whose work spans more than one pull request.
It lives in the project's study folder as `docs/study/SNNNN-<kebab-title>.md`, with the front matter keys `id`, `title`, `description`, `createdAt` and `updatedAt`.

### When a study is needed

Work that spans more than one pull request needs a design study, and work that fits in one pull request needs none.
The Quartermaster tells which when it sizes the request.
A study is there so that every agent briefed on a series, and the Commander, read the same plan.
Work that fits in one pull request is a single change with one Forgemaster, so its brief can carry that plan instead.

For work that fits in one pull request, the brief carries what a study would have carried.
The Forgemaster's brief, as the [war party](0009-war-party.md#briefs) document defines it, states what to build and why, how to know it is done, what to leave alone and which decisions are already settled.
The decisions the work needs are still logged as questions, each with a rank and a priority, and settled through the chain of command before the work that depends on them begins, exactly as for studied work.
The change then goes through build and review like any other.

### What a study contains

A study holds, in this order:

- **The request and its goal**: what was asked for, and what it is meant to achieve.
- **What exists today**: the code, documents and records that the work touches, and how they behave now.
- **The approach**: how the work will be done, together with the alternatives that were weighed and why they were set aside.
- **The split**: the small changes, each reviewable alone, and which of them can be built at the same time.
- **The decisions the work needs**: each written as a question, with a suggested rank and a suggested priority, and the options where there are any.
- **Risks and scope**: what could go wrong, and what is deliberately left out.

### Who writes it

For a large topic, the Quartermaster starts a Scout to write the study.
The Scout reads the project, meaning its code, its documents and its records, and researches the topic, then writes the study.
It decides nothing, builds nothing, never talks to the Commander and changes nothing but its study.
Its reply is short: the path of the study and what it could not settle.
There is one Scout per study.

For a small topic, the Quartermaster writes the study itself when that is easier or cheaper than briefing a Scout.
The default is to hand the work off, because the Quartermaster is the one long-running session and everything that lands in its context is carried through the rest of that session.
The [Quartermaster](0010-quartermaster.md#why-it-hands-work-off) and [Scout](0011-scout.md#why-the-role-exists) documents explain this principle.

### From study to work

The Quartermaster reads the study and logs its questions, because only the Quartermaster creates records.
The Scout's rank and priority for each question are suggestions: the Quartermaster sets the final ones.
The study does not go through the Gauntlet, because it decides nothing itself, and every decision in it still goes through the chain of command below.
The Quartermaster merges it to the default branch before the work it studies begins, so that every agent briefed on the work, and the Commander, read the same plan.

The flow from request to the start of building, with a study and without one, is shown below.

```mermaid
flowchart TD
    request(["Commander: brings a request"]) --> span{"Quartermaster: does the work span more than one pull request?"}
    span -->|"no: it needs no study"| own_questions["Quartermaster: logs the questions the work needs and sets their rank and priority"]
    own_questions --> settle_one["Commander or Quartermaster: settles the questions by rank"]
    settle_one --> brief["Quartermaster: records the decisions and briefs the Forgemaster with the plan"]
    brief --> build
    span -->|"yes"| size{"Quartermaster: how large is the topic?"}
    size -->|"large"| scout["Scout: researches and writes the study"]
    size -->|"small"| own["Quartermaster: writes the study itself"]
    scout --> read["Quartermaster: reads it, logs its questions and sets their rank and priority"]
    own --> read
    read --> merge["Quartermaster: merges the study to the default branch"]
    merge --> settle["Commander or Quartermaster: settles the questions by rank"]
    settle --> recheck["Quartermaster: rechecks the split, records the decisions and updates the study"]
    recheck --> build(["Forgemaster: starts building a change"])
```

Once questions are settled, the Quartermaster checks the split against the decisions, updates the study, and merges the updated study and the decision records together, before any Forgemaster starts on work that depends on them.
Work that depends on no open question may start as soon as the study is merged.

A study is a working document, not a lasting one.
It is removed in the last pull request of its series, once what was worth keeping has moved into the design documents and the decision records, which are where the lasting account of the system lives.
[Records](0007-records.md) describes both.

## Questions: rank and priority

Every decision the work needs is logged as a question, and every question carries two separate labels.

- **The rank**, from R1 to R6, says who makes the decision. R1 is the top and belongs to the Commander alone. The ranks together form the chain of command described below.
- **The priority**, from P1 to P4, says how urgently the question needs an answer, judged by the work it blocks. A P1 question blocks all work, and a P4 question blocks nothing yet. The scale is defined in the [questions log](../QUESTIONS.md#priorities).

The two labels answer different questions and do not depend on each other.
A P4 question can still be R1 because it concerns security, and a P1 question can be R5 because it is easy to undo.
Among the open questions, the one of highest priority is settled first.

A question is never opened only to have a decision that was already made confirmed.
A decision an agent takes on its own is recorded and called out instead, as the next section describes.

## The chain of command

The chain of command is the table below.
Each row is a rank, from what only the Commander may decide down to what any agent may simply do.
If more than one rank fits a decision, the one nearest R1 counts, so a decision that is both a key design choice and hard to undo is R2.

| Rank | Kind of decision | Who settles it |
| --- | --- | --- |
| R1 | Reserved for the Commander by its kind: security; work outside the project; spending above a cap; publishing, such as releases, packages and deploys; adding, upgrading or removing dependencies, or downloading other software; skipping, weakening or removing a check; which checks are required; the project's direction; taste, look and feel. | The Commander only. |
| R2 | Reserved for the Commander by its weight: anything hard to undo. | The Commander. |
| R3 | Other key decisions that shape behavior or design. | The Quartermaster suggests a decision and a fresh Proofmaster attacks it. It stands if the two agree within two rounds. If not, the Commander decides, with both arguments in front of them. |
| R4 | Planned questions, seen far enough ahead of the work that needs them for the Commander to answer first. | The question waits in the Commander's queue, marked with the decision the Quartermaster suggests and when the Quartermaster will take it. If the Commander has not answered by then, it is settled like R3. |
| R5 | Small or medium to undo. | An agent decides alone and flags it: "this is my reading, yours to change". It is not attacked. |
| R6 | Mechanical and in scope, such as running checks, formatting or following a written rule. | An agent, with no flag needed. |

**Hard to undo** means that an agent alone could not put it back within about an hour, by a commit or a re-run, or that it has left the machine: it was published, sent, spent or deleted for good.

**The exception for pull requests.** Pushing a branch, opening a pull request and merging into the default branch of the project's own repository would otherwise count as leaving the machine.
They are allowed without asking once a change has reached the proof mark, defined in [Pull request and merge](0005-pull-request-and-merge.md#the-proof-mark), because the proof mark exists to stand in for the Commander's approval.
Releases, packages and deploys are not covered by the exception and remain R1.

**Calls made alone.** Except at R6, every decision an agent makes alone is recorded, and the Quartermaster calls it out to the Commander in the session, when they are next there, as theirs to change.
This keeps the Commander informed without asking them to confirm each call.

**The Commander may go first.** The Commander may settle any question, of any rank, at any time.
If they seem to be missing context that might change their mind, the Quartermaster says so before acting on their answer.

### How each rank is settled

The diagram below shows the path a decision takes, by its rank.

```mermaid
flowchart TD
    need(["A decision is needed"]) --> rank{"Quartermaster: which rank fits, nearest R1?"}
    rank -->|"R1 or R2"| options["Quartermaster: puts options A to D to the Commander"]
    options --> commander["Commander: decides"]
    rank -->|"R4"| queue["Quartermaster: queues it with a suggested decision and a date"]
    queue -->|"answered in time"| commander
    queue -->|"no answer by the date"| attack
    rank -->|"R3"| late["Quartermaster: waits until it runs out of decided work"]
    late --> attack["Proofmaster: attacks the suggested decision"]
    attack -->|"agreed within two rounds"| record
    attack -->|"no agreement"| commander
    rank -->|"R5"| flag["Agent: decides and flags it as theirs to change"]
    flag --> record
    commander --> record["Quartermaster: records the decision"]
```

R6 decisions do not appear in the diagram, because they are part of doing the work and are neither flagged nor recorded.

**Decisions for the Commander.** For an R1 or R2 question, the Quartermaster gives the Commander up to four options, labeled A to D.
Each option gets one or two sentences of reasoning, and the one the Quartermaster recommends gets one or two more on why.
Where a decision concerns a user interface or the feel of a product, the Quartermaster shows mocks, because a picture settles taste faster than a description.

**Decisions the Quartermaster may take.** The Quartermaster settles an R3 question itself only when it has run out of decided work to do, and then it takes the question of highest priority first.
Deciding late keeps the Commander's window open as long as possible: while decided work remains, the Commander may still answer, and their answer always wins.
The same holds for a stopped agent waiting on an answer, which does not count as a blocker while other work is left.

## How a decision is attacked

An attack is the last check before a decision takes effect without the Commander.
The Quartermaster starts a fresh Proofmaster and gives it the suggested decision, the Quartermaster's reasons and the commit to check them against.
The Proofmaster is fresh so that it has no stake in the suggestion.

The Proofmaster looks for the strongest case against the suggestion:

- a fact it rests on is wrong, which the Proofmaster checks for itself in the code or by trying it;
- a better option was missed, where doing nothing is also an option, and so is a dependency that would do the job better than building it;
- a cost shows up later, such as upkeep, or a choice the decision closes off;
- the decision belongs to the Commander after all, because it is R1 or R2.

It then weighs that case honestly and either agrees or says what would change its mind: a fact, a test or a change to the decision.
Agreeing for the sake of it would make the attack worthless, and so would objecting for the sake of it.
The whole attack comes back in the Proofmaster's reply rather than in a file, because the Quartermaster has to answer it.

The exchange is shown below.

```mermaid
sequenceDiagram
    participant Q as Quartermaster
    participant P as Proofmaster
    participant C as Commander
    Q->>P: Suggested decision, reasons and commit
    P-->>Q: Verdict and the strongest case against it
    alt Proofmaster agrees
        Q->>Q: Records the decision
    else Proofmaster objects
        Q->>P: Answers the objection
        P-->>Q: Second verdict
        alt Agreement in round two
            Q->>Q: Records the decision
        else Still no agreement
            Q->>C: Both arguments
            C-->>Q: Decision
        end
    end
```

Two rounds is the limit because an attack that has not converged by then is unlikely to, and the Commander is better placed to weigh two clear arguments than two agents are to keep arguing.
The Proofmaster does not need to give in to finish.

## How a decision is recorded

Every decision gets a row in the decision registry and a section in that day's ledger, in the same pull request that settles it.
When the Commander decided, the ledger quotes their own words, without the conversation around them.
The question that the decision answers is removed in the same pull request, and the answer is worked into the documents it affects.
[Records](0007-records.md) describes these records.

## Dependencies

What the project already depends on is approved.
That means the packages listed in the project's dependency files on the default branch, together with whatever those packages need themselves.
The Forgemaster, the reviewers and the Recruit may download and use them without asking.

- If there is a lock file, they install exactly what it says, so that no newer version slips in.
- The package manager may put files where it usually does, such as a cache in the home directory, but no program is installed for the whole computer.
- Journeymen and Apprentices install nothing. Their Forgemaster installs what they need before it starts them.

Anything else is R1 and needs the Commander's yes: a new package, a newer version, or a tool the project does not list.
The Commander's silence never counts as a yes, because a dependency brings in code that nobody on the project wrote or reviewed.
Once the Commander has approved a package, the Quartermaster names it in the Forgemaster's brief, and the Forgemaster installs it.
The reviewers' briefs name it too, so that they can run the change's tests.

A dependency is sometimes the better choice than building the thing in the project.
In that case, the Quartermaster puts it to the Commander as an option, with its reasons.
Building it in the project only to avoid asking is not allowed.
If the Commander is away and the question blocks the work, the Quartermaster finds the rank of building it in the project instead.
If that is a rank it may settle, it does so and moves on, but it still brings the dependency up later: why it would be better and what switching would take.
If not, the work waits for the Commander.

## Questions from agents

No agent asks the Commander anything directly.
An agent with a question puts it in its reply to whoever started it.
A Forgemaster answers its own Journeymen and Apprentices when its brief settles the question or the choice is its own, and passes the question on otherwise.

When a question reaches the Quartermaster, it is handled in three steps.

1. If the records or the Commander's own words already answer it, the Quartermaster answers at once.
2. Otherwise the Quartermaster gives it a rank and a priority, like any question it found itself, and the rules above for when and by whom it is settled apply. A question that goes to the Commander enters their queue right away, so that it waits as short a time as possible.
3. The Quartermaster gives the answer to the agent that asked, or to a fresh agent with a full brief, and records it.
