---
id: "0019"
title: Models, effort and cache
description: How the model, the effort level and the cache duration of each agent in the war party are chosen, and who chooses them.
createdAt: 2026-12-18T06:56:22Z
updatedAt: 2026-12-19T04:27:38Z
---

# Models, effort and cache

Each agent in the [war party](0009-war-party.md) runs with three settings: a model, an effort level and a cache duration. This document says what each setting is, who chooses it and by what rule. Each role's default model and the Forgemaster's cache duration are also written into its agent file, as [Agent files](0021-agent-files.md) describes. An agent has no tool restrictions and is bounded by its instructions alone.

## The three settings

- **Model.** Which Claude model the agent runs on. A more capable model costs more per token.
- **Effort.** How much the model thinks and how thoroughly it works on a task. It is the finer dial, and it is a property of the task more than of the role.
- **Cache duration.** How long the service keeps an agent's context ready for reuse between that agent's own turns, either five minutes or one hour. A turn that arrives after the cache has expired pays to have the whole context read again.

## Who chooses what

The agent that starts another agent, its spawner, chooses that agent's model and effort for the job at hand. Cache duration is fixed per role. The diagram below shows who chooses for whom.

```mermaid
flowchart TD
    commander(["Commander"])
    qm["Quartermaster"]
    scout["Scout"]
    forge["Forgemaster"]
    gauntlet["Proofmaster, Raider and Assayer"]
    validator["Assayer, validating"]
    recruit["Recruit"]
    journeyman["Journeyman"]
    apprentice["Apprentice"]
    commander -->|"model and effort"| qm
    qm -->|"model and effort"| scout
    qm -->|"model and effort"| forge
    qm -->|"model and effort"| gauntlet
    qm -->|"model and effort"| validator
    qm -->|"model and effort"| recruit
    forge -->|"effort only"| journeyman
    forge -->|"effort only"| apprentice
```

The table below is the decision, role by role.

| Role | Model | Effort | Cache duration |
| --- | --- | --- | --- |
| [Quartermaster](0010-quartermaster.md) | The Commander chooses it when starting the session, and it stays the same for the whole session. | The Commander chooses it. | One hour |
| [Scout](0011-scout.md) | Opus by default. The Quartermaster moves off it for a reason, such as the size of the study. | The Quartermaster chooses. | Five minutes |
| [Forgemaster](0012-forgemaster.md) | Opus by default. The Quartermaster moves off it for a reason, such as the difficulty of the change. | The Quartermaster chooses. | One hour |
| [Journeyman](0013-journeyman.md) | Sonnet, fixed. | The Forgemaster chooses. | Five minutes |
| [Apprentice](0014-apprentice.md) | Haiku, fixed. | The Forgemaster chooses. | Five minutes |
| [Proofmaster](0015-proofmaster.md), [Raider](0016-raider.md) and [Assayer](0017-assayer.md) | Opus by default, and never below the agent whose work is under review. | The Quartermaster chooses. | Five minutes |
| [Recruit](0018-recruit.md) | Sonnet by default. | The Quartermaster chooses. | Five minutes |

The reviewers share the Forgemaster's default, so the rule below that a reviewer is never weaker than what it reviews rarely forces a change of model. The Recruit tries the result as a first-time user would, which does not need the strongest model.

## Rules for choosing

These rules bind whoever chooses.

1. **Always name both.** A spawner names the model and the effort every time it starts an agent. An agent with no model named anywhere runs on its spawner's model, so leaving it out would quietly put every agent on the Quartermaster's model, which is likely the most expensive one in use.
2. **Turn effort first.** Effort is set freely for each task. The model is the coarser choice. Each role whose model the spawner chooses has a default model to start from, and the spawner moves off it only for a reason it states in the brief, such as the size of a study or the difficulty of a change.
3. **A reviewer is never weaker than what it reviews.** The Gauntlet never runs on a less capable model than the Forgemaster that built the change, and an Assayer that validates findings follows the same rule. A Proofmaster that attacks a decision the Quartermaster suggested never runs on a less capable model than the Quartermaster, because the Quartermaster is choosing the strength of the check on its own suggestion. For a final Gauntlet over a whole series, the bar is the most capable model any Forgemaster in that series ran on. The rule covers the model only, not effort.
4. **The Quartermaster's model does not change mid-session.** The cache is kept per model, so switching models makes the next turn read the whole of a long session again at full price.

The Journeyman and the Apprentice have fixed models because the Forgemaster already chooses the level of a helper by choosing which of the two to start. Fixing their models keeps that choice simple.

## Cache duration

One rule gives every row of the table: an agent that waits more than five minutes between its own turns gets one hour, and an agent that works straight through gets five minutes.

- The Quartermaster waits on the Commander.
- The Forgemaster waits while its helpers work, and it is idle while its change is reviewed, then resumed to fix confirmed findings or a failed check.
- The Scout, the helpers, the reviewers and the Recruit work straight through.

Writing to a one-hour cache costs twice the normal input price, against one and a quarter times for five minutes. Every read restarts the timer at no extra cost. So one hour is wasted on an agent that never pauses, and it pays for itself on one that does.

Cache duration is fixed per role and not chosen per job, for two reasons. It cannot be chosen when an agent is started, as the next section says. And it follows from the shape of the role, not from the task.

This ties to the rule in [War party](0009-war-party.md#resume-or-start-fresh) on resuming an agent. An agent on a five-minute cache that has been idle longer than that has lost its cache, so resuming it costs about as much as starting fresh. That is one more reason a fresh reviewer with a good brief is often the better choice. It is also why the Forgemaster, the agent most often resumed, gets the hour.

## What this rests on

The design depends on the following facts about Claude Code today, and they may change.

- A model and an effort level can be passed each time an agent is started, and they take precedence over whatever the agent's definition says.
- An agent with no model named, either when it is started or in its definition, runs on the model of the agent that started it.
- Cache duration can be set in an agent's definition or for all agents at once, but not when an agent is started.
- On a Claude subscription, within the plan's included usage, the main session gets a one-hour cache by default and every other agent gets five minutes. So in practice only the Forgemaster needs a setting.
- A one-hour setting in an agent's definition is ignored while a subscription is drawing on usage credits past the plan's limit.

The sources are [Claude Code: subagents](https://code.claude.com/docs/en/sub-agents), [Claude Code: prompt caching](https://code.claude.com/docs/en/prompt-caching) and [Claude API: prompt caching](https://platform.claude.com/docs/en/build-with-claude/prompt-caching).

## What is still open

How the agent files are installed into a project, which an installer will do, is not defined yet. [Agent files](0021-agent-files.md#what-is-still-open) says what is known of its scope.
