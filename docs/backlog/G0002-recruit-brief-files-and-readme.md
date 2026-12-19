---
id: "G0002"
area: Design
summary: The Recruit doc tells the Recruit both to read only the files its brief lists and to start from the README or the help text.
priority: C3
foundBy: Quartermaster
createdAt: 2026-12-19T04:33:35Z
---

# The Recruit's reading rules contradict each other

## Impact

A Recruit that follows its doc to the letter cannot start its trial, because a brief that does not list the README forbids the very file it is told to start from.
The impact is limited, because the intended reading is plain enough: the rule on listed files is about the job's folder. The Recruit's agent file, `agents/recruit.md`, applies the rule to the files in the job's folder for that reason.

## Details

[Recruit](../design/0018-recruit.md#what-it-does) says the Recruit starts with the README, the user documentation, the help text or the interface itself.
Under [What it never does](../design/0018-recruit.md#what-it-never-does), the same doc says it never reads files that its brief does not list, because the rest could tell it what a first-time user would not know.
The [war party](../design/0009-war-party.md#briefs) doc lists, among what a brief carries, "the files in that folder the agent may read", meaning the job's folder, which suggests the rule is about the job's folder and not the whole project.

What is wanted is a Recruit doc whose reading rules agree.

## Proposed fix

- Say in the Recruit doc that the rule covers the files in the job's folder, such as other agents' reviews and notes, and not the product the Recruit is trying. This matches the agent file as written.
- Or have the Quartermaster list the user-facing entry points in the Recruit's brief. This contradicts the doc's reason for not telling the Recruit how to use the product, so it is the weaker option.
