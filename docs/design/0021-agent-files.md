---
id: "0021"
title: Agent files
description: The file that turns each role of the war party into an agent Claude Code can run, how it is written from the design docs, what its front matter holds, and why agents are bounded by instruction alone. It also covers the war party's guide, which is derived in the same way.
createdAt: 2026-12-19T04:27:38Z
updatedAt: 2026-12-19T05:50:49Z
---

# Agent files

The design docs say what each role of the [war party](0009-war-party.md) is for and how the [process](0002-process.md) runs. An agent file turns one role into an agent that Claude Code can run.
There is one agent file for each role, nine in all, in the `agents/` folder at the root of this repository: `quartermaster.md`, `scout.md`, `forgemaster.md`, `journeyman.md`, `apprentice.md`, `proofmaster.md`, `raider.md`, `assayer.md` and `recruit.md`.

Each file is a Markdown file that starts with YAML front matter. The front matter tells Claude Code the agent's name, when to use it and which model it runs on by default. The body becomes the agent's system prompt: the instructions it starts every job with, before it reads its brief.

## Written from the design docs

The design docs are the source, and an agent file is derived from them.
Each file gives its role's instructions, taken from that role's own document, from the parts of the process documents the role acts on, and from the [rules every agent shares](0009-war-party.md#rules-every-agent-shares).
It is addressed to the agent as "you", in dense, imperative sentences. It says where the role sits, what it does step by step, what it hands back and where, what it decides alone and what it passes up, and what it never does.
The Quartermaster's file is the largest, because the Quartermaster runs the whole process and has to carry all of it, from splitting a request to the end of a series.

An agent file adds nothing of its own. Every instruction in it traces to a design doc, and where the design docs are silent, so is the file.

### Self-contained

An agent file has to work in a project that has no copy of these design docs.
So it never links to a design doc of this repository or cites one of its decision IDs.
It carries the rules it needs in its own words, such as the chain of command in the Quartermaster's file and the finding scale in each reviewer's.
It refers only to what every project that uses the War Table has: the project's own records by their paths, such as `docs/DECISIONS.md` and `docs/PROGRESS.md`, the project's own design documents in `docs/design/`, the project's documentation rules and the project's own instructions.

### Kept in step

An agent file changes in the same pull request as the design doc it comes from.
A change to a design doc that changes what a role does, or how the process runs for it, updates that role's agent file too, so that the instructions an agent follows never drift from the design.
In review, agent and instruction files count as documentation, as [Build and review](0004-build-and-review.md#the-gauntlet) says, so the Proofmaster reads them as the agent that will follow them and asks where it would have to guess.

### The war party's guide

The war party's guide, `.claude/war-table/README.md`, is a second derived document, kept in step in the same way.
It explains the War Table to the people and agents of a project that uses it: what the War Table is, the Commander, the roster, the process, the chain of command, the scales, the records and how to start the Quartermaster.
Its sources are the design docs and the Priorities sections of [docs/QUESTIONS.md](../QUESTIONS.md#priorities) and [docs/BACKLOG.md](../BACKLOG.md#priorities), which hold the scales P1 to P4 and C1 to C4.
Like an agent file, it adds nothing of its own and is self-contained: it links only to files every project that uses the War Table has, which are the other installed files, the documentation rule and the project's own `docs/`.
A change to one of its sources that changes what the guide says updates the guide in the same pull request, and the Proofmaster checks it in review.
It lives in this repository at the path it will be installed to, and it is not loaded into any session, because the agent files already carry what each agent needs.

## The front matter

Each file's front matter holds only what Claude Code needs to start the agent with the design's defaults.

- **`name`** is the role in lowercase, such as `forgemaster`. The Quartermaster and the Forgemaster start agents by this name.
- **`description`** says in one or two sentences what the role is for and when it is started.
- **`model`** is the role's default or fixed model from [Models, effort and cache](0019-models-effort-and-cache.md#who-chooses-what), as an alias: `opus` for the Scout, the Forgemaster, the Proofmaster, the Raider and the Assayer, `sonnet` for the Journeyman and the Recruit, and `haiku` for the Apprentice.
- **`experimental.cacheTtl: 1h`** appears only in the Forgemaster's file, because it is the one role whose cache needs a setting.

The Quartermaster's file has no model, because the Commander chooses the Quartermaster's model when starting the session, and it stays the same for the whole session.
No file sets the effort, because effort is a property of the task more than of the role, and the agent that starts another chooses it each time.

The model in a definition is a default and not a lock. The agent that starts another names a model and an effort every time, as the [rules for choosing](0019-models-effort-and-cache.md#rules-for-choosing) require, and what it names takes precedence over the definition.
The default still matters: an agent started with no model named would otherwise run on the model of the agent that started it, which for most roles is the Quartermaster's.

The cache setting follows [Cache duration](0019-models-effort-and-cache.md#cache-duration). Within the plan's included usage the main session already gets one hour and every other agent five minutes, so only the Forgemaster, which is resumed after waiting on its helpers and its review, needs the hour set in its file.

## Bounded by instruction alone

The agent files set no tool restrictions, no hooks and no permission modes, and there are no guard scripts or settings files beside them.
With no tools named, an agent has every tool that Claude Code gives a subagent.
What an agent may and may not do is said in its instructions: the boundary of the project, that git and pull requests belong to the Quartermaster, that reviewers never fix, and every other limit the design docs set for the role.

The Commander chose this. An earlier attempt to block each specific action with hooks grew messy, and they asked for the agents to be defined and instructed in writing only.
If an agent starts to break an instruction, how to block that is decided at that time, with the Commander.
This is the same principle as [a failure becomes a rule](0001-architecture.md#the-ideas-behind-the-design), which [Process](0002-process.md#failure-to-rule) spells out: when a failure is seen, the class of mistake is named and the fix is encoded so that it cannot easily come back, preferring a tool or a check to a written rule. A guard is added for a failure that has been seen, not in advance of one.

## How each agent is run

The Commander runs the Quartermaster as the main session, with `claude --agent quartermaster` or with the `agent` setting, and chooses its model and effort when starting it.
Every other role runs as a subagent. The Quartermaster starts the Scout, the Forgemaster, the reviewers, the validating Assayers and the Recruit. Each Forgemaster starts its own Journeymen and Apprentices, which relies on a subagent being able to start subagents of its own.
The diagram below shows the layers this makes.

```mermaid
flowchart TD
    commander(["Commander: runs claude --agent quartermaster"])
    qm["Main session: Quartermaster"]
    first["First layer: Scout, Forgemaster, Proofmaster, Raider, Assayer, Recruit"]
    second["Second layer: Journeyman and Apprentice, started by a Forgemaster"]
    commander --> qm
    qm -->|"starts by name, naming model and effort"| first
    first -->|"the Forgemaster only, naming the fixed model and an effort"| second
```

Claude Code finds a project's agents in its `.claude/agents/` folder.
The files in `agents/` are the War Table's source, kept at the root of this repository so that they can be installed into other projects. They are not loaded when working on this repository itself.

## What this rests on

The design depends on the following facts about Claude Code today, and they may change.

- An agent definition is a Markdown file with YAML front matter, and its body becomes the agent's system prompt. `name` and `description` are the only required keys.
- An agent with no `tools` key inherits every tool available to subagents.
- A subagent can start subagents of its own by default, up to three layers below the main conversation.
- A definition can run as the main session, with `claude --agent <name>` or the `agent` setting.
- Project-level agent definitions live in the project's `.claude/agents/` folder.
- A model and an effort passed when an agent is started override its definition.
- `cacheTtl` goes inside the `experimental` map of the front matter and takes `5m` or `1h`.

The source is [Claude Code: subagents](https://code.claude.com/docs/en/sub-agents).

## What is still open

How the agent files and the War Table's information are installed into a project is not yet described in these documents.
The Commander has set its scope, as [D0023](../decisions/2026-12-19.md#d0023-installer-scope) records.
An installer will install at the project level only, never in the home directory, and will copy the agent files into the project's `.claude` folder together with the information on the documentation system and the war party.
It copies the documentation system and not this repository's records: none of the design docs, decisions or questions here go into an installed project, which may instead be seeded with empty registries and indexes and an empty `0001-architecture.md`.
The documentation rule, `.claude/rules/documentation.md`, has been generalized so that it can be copied from project to project as it is, and this repository's own additions to it are kept apart in `.claude/rules/documentation-this-repo.md`.
The installer's design is settled in its design study and the decision records, and the installer is being built as its own series of pull requests. Once it and the agent files have landed, the Commander starts work in this repository too by launching the Quartermaster.
