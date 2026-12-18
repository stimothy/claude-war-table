---
id: "Q0001"
area: Design
question: "Should the roles whose model the spawner chooses have a named default model, and if so, which model for each?"
rank: R3
priority: P3
raisedBy: Claude
createdAt: 2026-12-18T06:56:21Z
---

# Default models for spawned roles

## Context

[Models, effort and cache](../design/0019-models-effort-and-cache.md) says that the agent that starts another chooses its model and effort for the job.
For the Scout, the Forgemaster, the three reviewers and the Recruit, that leaves the model open each time.
The recommendation the Commander accepted spoke of giving each role "a default to start from", and it offered two ways to keep an agent from quietly inheriting its spawner's model: "a default per role, or a rule that the spawner always names a model".
It named no default model for any of these roles.

The design doc uses the second way, the rule that a spawner always names a model, because that needed no further decision.
The question is needed before the agents' definitions are written, since a definition either carries a default model or does not.

## Details

Two things must be decided.

- Whether the Scout, the Forgemaster, the Proofmaster, the Raider, the Assayer and the Recruit each have a named default model, which the spawner would move away from only for a reason it states in the brief.
- If they do, which model each one defaults to.

Two parts of the decision already made constrain the answer. A reviewer never runs on a less capable model than the agent whose work it reviews, so a reviewer's default cannot sit below the Forgemaster's. The Journeyman and the Apprentice are fixed on Sonnet and Haiku and are not part of this question.

The rank is R3 because the answer shapes how the war party behaves and is easy to change later. It decides what the work costs, though, so the Commander may well want to settle it themselves.

## Options

- **No named defaults.** The spawner chooses every time, guided by the size of the study or the difficulty of the change. This is the simplest, and it is what the design doc says today. The cost of the work then depends on the spawner's judgment each time, with nothing to compare its choice against.
- **One default for all six roles.** A single model is the starting point everywhere, and the spawner moves up or down from it. It is easy to remember, but it treats a Recruit's trial and a hard build as the same kind of job.
- **A default for each role.** Each role gets the model that suits its usual job. This gives the most predictable cost and the clearest signal when a spawner departs from it, at the price of six values to choose now and to revisit as models change.
