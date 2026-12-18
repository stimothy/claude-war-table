---
id: "0008"
title: Commander
description: The human the War Table works for, what they do and decide, what comes back to them, and what they never have to do.
createdAt: 2026-12-18T06:27:12Z
updatedAt: 2026-12-18T06:56:22Z
---

# Commander

The Commander is the human the War Table works for. They lead [the war party](0009-war-party.md), the team of Claude agents that does the work, and they own the project the war party works in.

Three things belong to the Commander and to no agent: the project's direction, its taste, and every call that is hard to undo. Everything else the war party can carry on its own, under rules that say who may settle what. That split is the point of the War Table. The Commander spends their attention on the decisions only a person should make, and the war party does the rest without asking for approval at every step.

## Where the Commander sits

The Commander deals with one agent only: the [Quartermaster](0010-quartermaster.md), the long-running session that runs the war party. The Commander brings work and answers decisions. The Quartermaster splits the work, briefs the other agents, and brings back what the Commander needs to see.

The diagram below shows the one line between the Commander and the war party.

```mermaid
flowchart TD
    commander(["Commander"])
    qm["Quartermaster"]
    party["The rest of the war party: Scout, Forgemaster and its helpers, the Gauntlet, the Recruit"]
    commander -->|"brings requests, answers decisions"| qm
    qm -->|"options A to D, calls it made, reports"| commander
    qm -->|"briefs and starts"| party
    party -->|"short replies and questions"| qm
```

No other agent talks to the Commander. A question from any agent goes up to whoever started it, and in the end to the Quartermaster, which answers what it can from the records and passes on only what the Commander alone can settle. This keeps the Commander's view to one voice that knows the whole state of the work, rather than many agents that each know a part.

## What the Commander does

**Brings the work.** The Commander brings an idea, a request or a standing directive, which is an instruction that stays in force until they change it. They design it together with the Quartermaster, which asks about what only the Commander can answer and finds out the rest itself. What the Commander asks for always goes ahead of the backlog. [Studies and decisions](0003-studies-and-decisions.md#how-work-starts) describes how a request becomes work.

**Starts the Quartermaster.** When starting the session, the Commander chooses the Quartermaster's model and effort, as [Models, effort and cache](0019-models-effort-and-cache.md#who-chooses-what) describes.

**Makes the decisions that are theirs.** For each such decision the Quartermaster offers up to four options, A to D, with a short reason for each and a recommendation. An answer can be as short as "1A, 2B". The Commander's words are recorded verbatim with the decision, so that the reason for it survives the conversation.

**Changes anything they disagree with.** Agents make many small calls on their own. The Quartermaster calls out each of them, apart from purely mechanical ones, when the Commander is next there, as theirs to change. The Commander can overrule any of them. They are never asked to confirm a call one by one, because a question opened only to confirm a decision already made would turn the Commander into a bottleneck for work that did not need them.

**Settles any question early.** Every open question has a rank, which says who settles it, and a priority, which says how urgently. The Commander may answer any question of any rank before its turn comes. If they seem to be missing something that might change their mind, the Quartermaster tells them before acting on the answer.

**Sets the backlog's order when they wish.** Defects and gaps get a priority when they land in the [backlog](../BACKLOG.md). A priority the Commander gives counts over the one the Quartermaster set. The most urgent kind, C1, is reported to them right away, so that they can move it ahead of other work.

**Picks the Quartermaster back up after a usage limit.** When the session comes close to a usage limit, the Quartermaster starts nothing new, records where things stand, tells the Commander and waits. It sets no timer for itself. The Commander picks the work back up once the limit has reset. [Process](0002-process.md#usage-limits) has the rule.

## What only the Commander decides

Every question is ranked on the chain of command, from R1 at the top to R6 at the bottom. The full table, with who settles each rank and how, lives in [Studies and decisions](0003-studies-and-decisions.md#the-chain-of-command). In plain words, the top two ranks belong to the Commander:

- **R1, reserved by its kind.** These are the decisions that belong to the Commander whatever their size, such as security, spending, publishing, dependencies, the project's checks, its direction and its taste.
- **R2, reserved by its weight.** Anything hard to undo, meaning that an agent could not put it back within about an hour, or that it has already left the machine.

The reasons differ by kind, but they share a root: each is a call where a mistake costs the Commander something an agent cannot repay.

- Work outside the project is theirs because the rest of their computer is theirs. Keeping agents inside the project keeps them out of the Commander's other projects, and keeps programs the Commander did not approve off their machine.
- Dependencies are theirs because every new package is someone else's code brought into their project. The war party may freely use what the project already has. When a new dependency would serve better than building the thing, the Quartermaster puts it to the Commander as an option, and the Commander's silence never counts as a yes.
- Checks are theirs because the checks are what the bar for merging rests on. An agent that could weaken a check could lower the bar for its own work.
- Publishing and anything hard to undo are theirs because they cannot be called back once done.
- Direction and taste are theirs because the project is theirs.

Pushing branches, opening pull requests and merging into the project's own repository are the one exception. Once a change has reached the proof mark, the Quartermaster merges it without asking. [Pull request and merge](0005-pull-request-and-merge.md#the-proof-mark) defines the proof mark.

Below R2, the Commander still has a hand. A key decision that the Quartermaster settles is first attacked by a fresh Proofmaster, and a planned question waits in the Commander's queue, marked with the decision the Quartermaster suggests and the time it will take it. Either can come back to the Commander, as the next section says.

## What comes back to the Commander

Most work runs to its end without the Commander. Three kinds of trouble come back to them, most of them after a fixed number of tries. The limits exist so that a disagreement or a stubborn fault cannot consume the session without end, and so that the Commander hears about it while it is still clear what went wrong.

| What comes back | When | Where the procedure lives |
| --- | --- | --- |
| A stalemate on a decision | The Quartermaster suggested a decision, and a fresh Proofmaster attacking it still disagrees after two rounds. The Commander gets both arguments and decides. | [Studies and decisions](0003-studies-and-decisions.md#how-a-decision-is-attacked) |
| A change that will not come clean | The change still carries an F1 or F2 finding after three reviews, counting the first. | [Build and review](0004-build-and-review.md#review-rounds) |
| A check that will not pass | The check still fails after three attempts to fix it, or it never finishes. | [Pull request and merge](0005-pull-request-and-merge.md#when-a-check-fails) |

Besides these, the Commander hears from the Quartermaster at a few other moments:

- when an agent needs something outside the project, because only the Commander can allow that;
- when a new dependency would serve better than building something, put to them as an option;
- when a C1 defect or gap lands in the backlog;
- when a series ends, with what was finished, what was found and what comes next;
- when the session stops close to a usage limit.

## What the Commander never has to do

**Approve each merge.** A change that has reached the proof mark, and has no failure left to fix, merges without the Commander. The proof mark is set by the required checks, which only the Commander chooses, and by the review findings, so the Commander controls the bar without having to stand at it.

**Ask for the documentation to be updated.** In every review of a change, the Proofmaster looks for documentation that the change makes untrue. That is a finding which stops the merge until the Forgemaster has corrected it.

**Talk to the other agents.** Only the Quartermaster talks to the Commander. Questions from the rest of the war party reach the Quartermaster first, and it passes on only what the Commander alone can answer.

**Answer at once.** Work that does not depend on an answer carries on while the question waits. Some lower-ranked questions the Quartermaster may settle itself once it runs out of decided work, under the rules of the chain of command. It never settles the ranks that belong to the Commander.

**Keep the records.** The Quartermaster records every decision, question, defect, gap and change of progress, and quotes the Commander's own words with each decision they make. [Records](0007-records.md) describes them.
