---
id: "0004"
title: Build and review
description: How a change is built, handed back and reviewed, how findings are rated F1 to F4 and validated, and how review rounds end.
createdAt: 2026-12-18T06:27:47Z
updatedAt: 2026-12-18T06:40:36Z
---

# Build and review

This stage turns one change from the split into work that is fit to merge.
It sits between [Studies and decisions](0003-studies-and-decisions.md) and [Pull request and merge](0005-pull-request-and-merge.md), and each change of a series goes through it on its own.

The stage rests on one principle: nothing merges on the builder's word.
The Commander has agreed that changes may merge without a person reading them, so a fault the review misses goes in.
For that reason every change is reviewed by agents that did not build it, and every finding is checked by an agent that did not raise it.
A false finding has a cost too, because it sends the builder off to fix nothing, which is why findings are validated before they are fixed.

## The build

The Quartermaster starts one Forgemaster for each change, each in its own worktree and on its own branch.
Several Forgemasters can run at once, as long as their changes do not touch the same files.
Each one gets a brief that says what to build and why, how to know it is done, what to leave alone, and which decisions are already settled.
The [war party](0009-war-party.md#briefs) document describes briefs and the files agents hand work back in.

The Forgemaster writes the code, its tests and its documentation.
Tests go where the project's own layout puts them.
It hands whole routine jobs, not single commands, to Journeymen for edits and to Apprentices for searches and commands, while design, tricky logic and final judgment stay with the Forgemaster.
It checks what its helpers bring back and answers for it.

The Forgemaster also keeps the design documents true, in the same commit as the code they describe.
It runs the project's local checks and fixes what fails.
A failure that it can show comes from somewhere else is not fixed in this change but reported, as described in [Pull request and merge](0005-pull-request-and-merge.md#when-a-check-fails).

The Forgemaster never pushes, merges, widens its task or talks to the Commander, because git, pull requests and the Commander all belong to the Quartermaster.
The [Forgemaster](0012-forgemaster.md), [Journeyman](0013-journeyman.md) and [Apprentice](0014-apprentice.md) documents describe these roles.

## The handoff

The build ends with a handoff, shown below.

```mermaid
sequenceDiagram
    participant Q as Quartermaster
    participant F as Forgemaster
    participant H as Journeymen and Apprentices
    Q->>F: Brief for one change
    F->>H: Routine jobs
    H-->>F: Results, checked by the Forgemaster
    F->>F: Runs the local checks and commits to the branch
    F-->>Q: Short reply, with the build notes in a file
    Q->>Q: Reads the diff and the build notes
    alt Work is missing or much larger than it should be
        Q->>F: Sends it back
    else Work is done
        Q->>Q: Starts the review
    end
```

The Forgemaster commits to the change's branch and writes its choices and notes to a file.
Its reply is short: the result, the branch, the commit, the checks it ran, what is not done, any finding it disagrees with and any question it has.

The Quartermaster then reads the diff and the build notes itself.
It does not take the Forgemaster's word that the work is done.
Anything missing, or much larger than the change should be, goes back to the Forgemaster before any reviewer is started, because a review of unfinished work is wasted.

## The Gauntlet

Which review a change gets depends on what it changed.

- **Only documentation:** the Proofmaster reviews alone. Agent and instruction files count as documentation here.
- **Code:** the full Gauntlet reviews it: the Proofmaster, the Raider and the Assayer, all at once.

The three reviewers each look from a different side.
The Proofmaster asks whether the change is what was asked for, whether it works, and whether the documentation has kept up.
The Raider asks how the change can be broken, or broken into, and looks at security and unusual cases.
The Assayer asks whether the change is sound and whether anything in it should not be there, and looks at the tests and at simplicity.
The [Proofmaster](0015-proofmaster.md), [Raider](0016-raider.md) and [Assayer](0017-assayer.md) documents describe each of them.

There are never more than three reviewers, and the Gauntlet runs only once on a change.
More reviewers cost more than they find, and the later rounds, described below, are checks of fixes, which one reviewer can do well.

All reviewers get the same brief at the same time: the request, the base and head commits, and the file to write their review to.
Each writes its findings to its own file and replies with the path and "done", or with "no issues found" if it has nothing to report.
Reviewers do not read each other's files, so that each one's judgment stays its own.
If a reviewer fails or never reports, a fresh one gets the same brief.

## Findings

Each finding is a concrete case: the input or steps, the wrong result, the file and line, how the reviewer confirmed it, and the direction of a fix, as small as will do.
Each finding also gets a severity, from F1 to F4.

| Severity | What it means |
| --- | --- |
| F1 | It loses data, opens a security hole, or does not do what was asked. |
| F2 | It is wrong in a case that will plausibly happen, it adds behavior with no test, it leaves documentation that the change makes untrue, or it adds behavior that is not described where the project describes such things. |
| F3 | It is a real but minor flaw, such as a mistake in a case that is unlikely to happen, or something small that a reader would stumble over. |
| F4 | It is polish, such as wording, naming or style. |

An open F1 or F2 finding stops a change from reaching the proof mark.
F3 and F4 findings are fixed too, but they do not need another review.

A few rules keep the scale honest:

- A finding is rated by what happens if the change merges as it is, not by how sure the reviewer is or how hard the fix would be.
- A test that still passes when the behavior is broken counts as no test.
- A document is wrong in the same sense as code: if someone who follows it goes wrong.
- A problem that was there before the change, and that the change does not make worse, is not a finding. A serious one gets a line in the review so that it is not lost, and goes to the backlog.
- "No issues found" is a good result. A reviewer does not look for something to report just to have a finding.

## Validation by the Assayer

Reviewers can be wrong, and duplicates and contradictions are common when three of them look at the same change.
So, once every reviewer has reported, the Quartermaster starts one fresh Assayer to validate the findings.
It is fresh because it judges findings it did not raise, and it does not review the change again.

The flow of files and replies is shown below.

```mermaid
sequenceDiagram
    participant Q as Quartermaster
    participant R as Proofmaster, Raider and Assayer
    participant V as Fresh Assayer
    participant F as Forgemaster
    Q->>R: The same brief, at the same time
    R-->>Q: Each writes a review file and replies "done"
    Q->>V: The paths of all the reviews
    V->>V: Merges duplicates, settles contradictions, tests each finding
    V-->>Q: Verdict path, counts by severity, one line per confirmed finding
    Q->>F: The verdict path, to fix what is confirmed
```

The Assayer merges duplicates, settles contradictions and then tests what is left.
It writes a verdict with what is confirmed, and what is rejected and why.
Its reply to the Quartermaster holds the path of the verdict, the number of confirmed findings at each severity, one line for each confirmed finding, a line for anything else serious, and a line for any documentation that was already wrong before the change.
That documentation goes to the backlog as a gap.

The Quartermaster does not open the reviews or the verdict.
Keeping them out of its context saves usage, and findings that turn out to be wrong cannot sway it.
If every reviewer replied "no issues found", no Assayer is needed.

## Review rounds

The Forgemaster reads the verdict and fixes what was confirmed.
If it disagrees with a finding, it says so, and the Quartermaster decides.
What happens next depends on the most serious confirmed finding, as shown below.

```mermaid
flowchart TD
    verdict["Assayer: confirms the findings"] --> worst{"Quartermaster: what is the most serious one?"}
    worst -->|"none"| pr(["Quartermaster: opens a pull request"])
    worst -->|"F3 or F4"| small["Forgemaster: fixes them"]
    small --> check["Quartermaster: checks the diff"]
    check --> pr
    worst -->|"F1 or F2"| count{"Quartermaster: was that the third review?"}
    count -->|"no"| fix["Forgemaster: fixes them"]
    fix --> again["Proofmaster: reviews the fixes alone"]
    again --> verdict
    count -->|"yes"| commander(["Commander: decides what happens"])
```

- **No confirmed findings:** the change goes on to its pull request.
- **Only F3 or F4:** the Forgemaster fixes them, and the Quartermaster checks that diff itself. Another review would cost more than the fixes are worth.
- **Any F1 or F2:** the Forgemaster fixes them, and the Proofmaster alone reviews again. Its findings are validated by a fresh Assayer in the same way. This repeats until no F1 or F2 is left.

In a re-review, the Proofmaster checks every confirmed finding, whoever raised it, by trying the original case again rather than trusting a note that says it is fixed.
It checks that each fix deals with the cause, and that a test added for it fails without the fix.
It then reads everything that changed since the last review as carefully as in a first review.
A finding that an earlier verdict rejected is raised again only with evidence the rejection did not take into account.

After three reviews, counting the first, any F1 or F2 still open goes to the Commander.
A change that has not converged in three rounds usually has a problem that more rounds will not solve, such as a misunderstood request or a design that does not fit, and that is the Commander's call.

When the review is done, the change moves on to its pull request, as described in [Pull request and merge](0005-pull-request-and-merge.md).

## Documentation keeps up with the code

The Proofmaster is responsible for the documentation keeping up with the code.
In every review of a code change, including the review of fixes, it searches the whole project for documentation of what changed: the README, guides, help text, examples, comments and instruction files, and the design documents.
Nobody may have touched those files, so the diff alone does not show them.

- Documentation that the change makes untrue is an F2 finding like any other. The Forgemaster corrects it in the same change, because the Proofmaster reports and does not write.
- Documentation that was already wrong before the change is not a finding. It goes to the backlog as a gap.
- A project without a README, guides or help text does not have to get them. Design documents are different: when a change touches a part of the system that has none, the Forgemaster starts one.

When documentation changed, with or without code, the Proofmaster also checks what the text claims against the code and tries the commands it gives.
It looks for other documents that now say something different, and for text that nobody needs.
It reads instructions as the person or agent who will follow them, knowing only what they will know, and asks where they would have to guess.
For design documents, it checks that a person can follow them and that each change was worked into the text where it belongs, rather than added at the end.
[Records](0007-records.md#keeping-the-design-documents-true) describes how design documents are kept.
