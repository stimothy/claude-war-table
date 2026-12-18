---
id: "Q0001"
area: Design
question: "Which model is the default for each role whose model the spawner chooses: the Scout, the Forgemaster, the Proofmaster, the Raider, the Assayer and the Recruit?"
rank: R3
priority: P3
raisedBy: Claude
createdAt: 2026-12-18T06:56:21Z
---

# Default models for spawned roles

## Context

[Models, effort and cache](../design/0019-models-effort-and-cache.md#rules-for-choosing) says that the agent that starts another chooses its model for the job. It starts from the role's default model and moves off it only for a reason it states in the brief.
The Commander accepted that each role has such a default. The recommendation they accepted named no model for the six roles whose model the spawner chooses, so the defaults themselves are still open.

Until they are named, a spawner has no default to start from and chooses by what the job needs.
The question is needed before the agents' definitions are written, since each definition carries its role's default.

## Details

The default model must be decided for each of these roles: the Scout, the Forgemaster, the Proofmaster, the Raider, the Assayer and the Recruit.

Two parts of the decision already made bear on the answer.

- A reviewer never runs on a less capable model than the agent whose work it reviews. That floor applies to each run, not to the default, so a reviewer's default may sit below the Forgemaster's, and the spawner raises it for a job where the builder ran on a more capable model. A reviewer default that is often below the builder's would be overridden often, which weakens it as a default.
- The Journeyman and the Apprentice are fixed on Sonnet and Haiku and are not part of this question.

The rank is R3 because the answer shapes how the war party behaves and is easy to change later. It decides what the work costs, though, so the Commander may well want to settle it themselves.

## Options

- **One default for all six roles.** A single model is the starting point everywhere, and the spawner moves up or down from it. It is easy to remember, but it treats a Recruit's trial and a hard build as the same kind of job.
- **A default for each role.** Each role gets the model that suits its usual job. This gives the most predictable cost and the clearest signal when a spawner departs from it, at the price of six values to choose now and to revisit as models change.
