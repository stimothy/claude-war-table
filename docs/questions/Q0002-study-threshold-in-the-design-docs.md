---
id: "Q0002"
area: Design
question: The design docs have every request written up as a design study, while this repo's documentation rule requires one only for work that spans more than one pull request. Should the design docs, and so the Quartermaster's agent file, state that threshold themselves?
rank: R3
priority: P3
raisedBy: Claude
createdAt: 2026-12-19T04:33:35Z
---

# Study threshold in the design docs

## Context

[Process](../design/0002-process.md#study-and-decide), [Studies and decisions](../design/0003-studies-and-decisions.md#the-design-study) and the [Quartermaster](../design/0010-quartermaster.md#what-it-does) doc have every request written up as a design study.
This repo's [documentation rule](../../.claude/rules/documentation.md#design-studies), following decision D0019, requires a study only for work that spans more than one pull request, and the work since has been done that way.
The two disagree, and the design docs say nothing about a threshold.

The Quartermaster's agent file, `agents/quartermaster.md`, is written from the design docs. It tells the Quartermaster to have each request written up as a study, "following the project's documentation rules for when a study is needed and how it is written", which defers to whatever rule a project has.
The installer will copy a generalized documentation rule into other projects, as [D0023](../decisions/2026-12-19.md#d0023-installer-scope) records, so the question needs an answer before that work starts.

## Details

What must be decided is where the threshold for a study lives: in the design docs, and so in the Quartermaster's agent file, or only in each project's documentation rules.
The answer must leave the design docs, the generalized documentation rule and the agent file saying the same thing.

The suggested rank is R3, because it shapes how the Quartermaster plans every request, and R3 is nearer R1 than R4, which also fits as a planned question.
The suggested priority is P3, because it is needed before the installer work starts and blocks nothing now.

## Options

- **A: state the threshold in the design docs.** The design docs and the Quartermaster's agent file say that work spanning more than one pull request needs a study and work that fits in one needs none, matching the documentation rule. Every project gets the same behavior, and the design docs no longer disagree with the rule they ship with.
- **B: keep deferring to each project's documentation rules.** The design docs say a study is written when the project's rules call for one, and the threshold lives only in the rule. A project can choose its own threshold, but the design docs say less about how the process really runs.
- **C: state the threshold in the design docs as a default that a project's rules may change.** This combines A and B, at the cost of one more thing to explain.

The suggested decision is A. The installer will copy the same generalized rule into every project, so a threshold that differs by project is not needed, and stating it in the design docs removes the disagreement at its source.
