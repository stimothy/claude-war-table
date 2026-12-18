---
id: "0005"
title: Pull request and merge
description: How a reviewed change becomes a pull request, which checks it runs, what the proof mark is, why only one pull request is ready at a time, and what happens when a check fails.
createdAt: 2026-12-18T06:27:47Z
updatedAt: 2026-12-18T06:40:36Z
---

# Pull request and merge

This stage takes a change that has passed review, as described in [Build and review](0004-build-and-review.md), and merges it into the default branch.
It is the last stage each change goes through on its own.
When the last change of a series has merged, the series moves on to the [end of a series](0006-end-of-a-series.md).

The Quartermaster runs this whole stage, because git and pull requests belong to it alone.
The Commander does not have to approve a merge: a change that reaches the proof mark merges without asking.
That trust rests on the checks being run properly, on the right commit, which is what most of the rules below are about.

## Quick and full checks

A project's automated checks fall into two groups, and the names only say when they run.

- **Quick checks**, such as linting, formatting and unit tests, run on every push, including the pushes to a draft pull request.
- **Full checks**, such as integration and end-to-end tests, take longer and run only once the pull request is marked ready.

The split keeps the expensive checks from running on every small fix while a change is still settling.
A project that has no full checks simply skips that part.

## From draft to merge

The path of a pull request is shown below.

```mermaid
flowchart TD
    push["Quartermaster: runs the local checks, pushes and waits for the push's checks to start"] --> draft["Quartermaster: opens a draft pull request"]
    draft --> quick{"Quick checks: lint, format, unit tests"}
    quick -->|"a failure is the change's to fix"| fix["Forgemaster: fixes it. Proofmaster: reviews the fix"]
    fix --> quick
    quick -->|"nothing left to fix"| turn{"Quartermaster: is another pull request ready?"}
    turn -->|"yes: waits its turn"| turn
    turn -->|"no"| update["Quartermaster: renumbers, updates the branch and the records, pushes"]
    update --> ready["Quartermaster: marks it ready once that push's checks have finished"]
    ready --> full{"Full checks: integration and end-to-end"}
    full -->|"a failure is the change's to fix: back to draft"| fix
    full -->|"proof mark reached"| moved{"Quartermaster: has the default branch moved since?"}
    moved -->|"yes: updates the branch"| full
    moved -->|"no"| merge["Quartermaster: merges without asking, then cleans up"]
```

### The draft

The Quartermaster runs the local checks once more in the Forgemaster's worktree and pushes the branch.
If that push starts checks, it waits until they have started, and only then opens a draft pull request.
The wait matters because a run that starts later can cancel an earlier one, and a canceled run leaves checks that never ran.
Checks that run only on pull requests start nothing until the pull request is open.

Any number of drafts may be open at once, one for each change that has passed review.

### Waiting for checks

After every push, the Quartermaster waits until every check has run and finished, in the background and with a time limit.
It is not enough that nothing is pending, because a check can take a moment to appear.
A check that never finishes goes to the Commander.

### Marking ready

A draft is marked ready once three things hold: no required check is red, no failure is left for the change to fix, and its Forgemaster has finished.
Its turn must also have come, because only one pull request is marked ready at a time, as explained below.

When its turn comes, the Quartermaster prepares the branch in one go, so that the full checks run only once:

1. It renumbers any record whose ID the default branch has taken since, as described in [Records](0007-records.md#id-numbering-across-branches).
2. It updates the branch from the default branch. Whether that is done by merging or rebasing is the project's own rule. If code conflicts, the Forgemaster settles the conflict in the files, and the Proofmaster reviews the result.
3. It updates the records that belong to the change, such as progress.
4. It commits and pushes, and waits until that push's checks have started and finished.

Only then does it mark the pull request ready.
Marked sooner, the push's run could start after the ready run and cancel it, and the full checks would be skipped.
The full checks now run, and the Quartermaster waits for them in the same way, on that commit.
If a full check still says "skipped", it has not run, so the pull request is made a draft and marked ready again, once.
If a check fails and the failure is the change's to fix, the pull request goes back to draft and is fixed there.

## The proof mark

The proof mark is the bar a change must reach before it may merge.
It is named after the stamp that gunsmiths put on a barrel that survived its test firing.

A change has reached the proof mark when:

- its required checks are green, and
- no F1 or F2 finding is open.

The finding scale is defined in [Build and review](0004-build-and-review.md#findings).
A project may add conditions of its own to the proof mark, such as a review process of its own.

A change that has reached the proof mark, and has no failure left to fix, merges without asking the Commander.
This is the exception in the chain of command, described in [Studies and decisions](0003-studies-and-decisions.md#the-chain-of-command), that lets the war party push, open pull requests and merge in the project's own repository.
If the project has no automated checks, or its hosted runs are used up, a local run of the same checks counts instead.

The checks must have run on a commit that contains the latest default branch.
If the default branch has moved since, the Quartermaster updates the branch and waits for the checks again.
Checks that passed on an older base say nothing about how the change behaves alongside what has merged since.

## One ready pull request at a time

Any number of drafts may be open, but only one pull request at a time is marked ready.
Because the checks must have run on the latest default branch, each merge leaves every other ready pull request behind, and each of them would have to be updated and run its full checks again.
Marking them ready one after another runs the expensive checks once per change instead of once per merge.

## When a check fails

Two terms decide what a failure means.

- **Required** means that the project marks the check as required in its repository host, for example in a ruleset or in branch protection. If no check is marked, none is required. Only the Commander decides which checks are required.
- **Flaky** means that a check both passes and fails on the same commit. A flaky check counts as failing, and running it again until it passes is not a fix.

What happens next depends on where the failure comes from.

| Where the failure comes from | Who fixes it | Does it stop the merge? |
| --- | --- | --- |
| Around code the change touched, even if the check already failed or was flaky before | The Forgemaster, in this change. The Proofmaster reviews the fix. | Yes, whether the check is required or not, until it is fixed. |
| Somewhere else | Nobody in this change. It goes to the backlog as a gap. | Only if the check is required. |

The handling of a failure is shown below.

```mermaid
flowchart TD
    fail(["A check fails"]) --> log["Quartermaster: saves the log in the change's folder"]
    log --> cause{"Forgemaster: can it show the cause lies elsewhere?"}
    cause -->|"no"| fix["Forgemaster: fixes it. Proofmaster: reviews the fix"]
    fix -->|"third failed attempt"| commander(["Commander: decides what happens"])
    cause -->|"yes"| gap["Quartermaster: logs a gap in the backlog"]
    gap --> required{"Quartermaster: is the check required?"}
    required -->|"no"| goes(["The merge goes ahead"])
    required -->|"yes, and flaky"| rerun["Quartermaster: runs it again once"]
    required -->|"yes, and always failing"| first["Quartermaster: puts this pull request back to draft until the check is fixed in a change of its own"]
```

- **The Quartermaster does not read the log.** It saves the log in the change's folder, and the Forgemaster finds the cause there. This keeps a long log out of the Quartermaster's context.
- **"Somewhere else" has to be shown.** Either the check also fails on the commit the branch started from, or it is flaky and the change touched nothing it tests. If nobody can show it, the change is treated as the cause.
- **The gap records** which check it is, how it failed and on which commit. A flaky check is normally a C2 gap, because it slows down every later change. A later pass does not close the gap. Backlog priorities are defined in the [backlog](../BACKLOG.md#priorities).
- **A required check that is red for a reason outside the change** holds up this change, but other work goes on. A flaky check is run again once its gap is recorded. A check that always fails is fixed first, in a change of its own, because it stops every merge. Once that has merged, this branch is updated.
- **After three failed attempts** to fix a check, it goes to the Commander.

The same rules apply to a failure the Forgemaster meets in the local checks while it builds.

## Clean-up after the merge

After the merge, the Quartermaster removes the worktrees of everyone who worked on the change, and their branches, both locally and in the remote repository.
Once everything that has to last is in the records, it also deletes the change's folder of working files.
It does the same after every other job that had a folder, such as an attack on a decision or a Recruit's trial.

If the change was the last of its series, the series moves on to the [end of a series](0006-end-of-a-series.md).
Otherwise the other changes of the series carry on.
