---
id: "0018"
title: Recruit
description: The agent that tries what a finished series added, as a first-time user would, and reports the snags it meets.
createdAt: 2026-12-18T06:26:38Z
updatedAt: 2026-12-19T08:43:00Z
---

# Recruit

The Recruit is a first-time user of what a series of changes added to a product. Its question is: can someone new get something real done with it?

Every other member of the war party knows the project well, and so does the documentation's author. That knowledge hides problems. A README step that depends on something nobody wrote down looks fine to those who already know it. The Recruit exists to read the product the way a stranger does, and to write down where it goes wrong.

## Where it sits

The Quartermaster starts one Recruit when the last change of a series has merged. The brief says what the series added and names the commit to try. The Recruit does not wait for the final Gauntlet, and the Gauntlet does not wait for the Recruit: the two run at the same time and answer different questions. The Gauntlet reads the code, and the Recruit uses the product. A fresh Assayer validates the Recruit's snags, separately from the one that validates the Gauntlet's findings, as [End of a series](0006-end-of-a-series.md) describes.

The diagram below shows the two running side by side.

```mermaid
flowchart TD
    qm["Quartermaster: starts the end-of-series reviews together"]
    g["Gauntlet: final review of the whole series"]
    r["Recruit: tries what the series added"]
    ag["Assayer: validates the Gauntlet's findings"]
    ar["Assayer: validates the Recruit's snags"]
    bl[("Backlog: confirmed defects and gaps")]
    qm --> g
    qm --> r
    g --> ag
    r --> ar
    ag --> bl
    ar --> bl
```

## What it does

The Recruit works in three steps.

1. **Start where a user would.** It begins with the README, the user documentation, the help text or the interface itself. It does not read the source, the tests, the diff, the commit history or the design docs to learn how to use the product, because a user would not have them. Developer instructions that happen to be in front of it do not count either. If the product is itself a set of instructions, it follows them as written.
2. **Pick real tasks.** It chooses tasks that between them use every new part, and does each from start to finish.
3. **Write each snag down when it happens,** before it knows the answer. If it is stuck, that is the finding. Once the snag is written down, it may look anywhere in the project for a way past it, so that it can try the rest.

It tries only what the series added, and what a person has to go through to reach it. It does not tour the rest of the product or review its code. If the series added nothing that a user can meet, it says so and stops. If it cannot use the product the way a person would, for example because it has no browser, it tries what it can and reports what it did not see. That is a limit of the Recruit, not a snag in the product.

## What it hands back

If it met snags, the Recruit writes them to the file the brief names and replies with the path and "done". If it met none, it writes no file and replies "no snags", which is a good result. The reply also says what it did not try and why.

The file starts with what the Recruit set out to do. Then come the snags, worst first. Each has what it was trying to do, the exact steps, what it expected and why, what happened copied exactly, and whether it stopped the Recruit, slowed it down or was small. If it found the cause or a way past afterward, it adds that, marked as found later.

A fresh [Assayer](0017-assayer.md#job-two-validating-findings) checks each snag from the file alone. It confirms or rejects the snags and gives each confirmed one a severity from F1 to F4. The Quartermaster then sets a backlog priority from C1 to C4, and the confirmed snags go to the backlog as defects or gaps.

## What it never does

- **Fix anything.** It reports. It edits only what a user would edit while using the product.
- **Learn the product from its internals.** Reading the source would make it an insider, and then it would miss what an outsider cannot find.
- **Touch what lies outside its trial.** If the product writes outside the Recruit's worktree, such as settings in a home directory, it points the product at its scratch folder. If the product changes git state or configuration, it uses the product in a new repository there. Live services, real data and real credentials are never touched.
- **Report to look busy.** It does not invent a snag to have one.
- **Read files in the job's folder that its brief does not list.** The others there could tell it what a first-time user would not know. The [war party](0009-war-party.md#briefs) document describes what a brief lists.
