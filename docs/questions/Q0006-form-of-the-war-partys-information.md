---
id: "Q0006"
area: Installer
question: In what form should the war party's information reach an installed project, given that its source is this repository's design docs and those must not be copied?
rank: R3
priority: P2
raisedBy: Claude
createdAt: 2026-12-19T04:53:02Z
---

# The form of the war party's information

## Context

[D0023](../decisions/2026-12-19.md#d0023-installer-scope) has the installer copy the information on the war party into a project, but not the design docs it comes from. What a project's people and agents learn about the War Table depends on the form this takes, and the first pull request of the [study's split](../study/S0001-war-table-installer.md#changes), which writes it, needs the answer.

## Details

What must be decided is the form of the information: the process, the Commander's role, the chain of command and the records, as a project needs to know them.

The agent files already carry what each agent needs, so this information is mainly for people and for an agent that chooses to read it. It must link only to files that every installed project has, as the agent files do under [D0024](../decisions/2026-12-19.md#d0024-self-contained-agent-files), and it must be kept in step with the design docs it is written from.

The rank is R3, because it decides what every project learns about the War Table. The priority is P2, because the pull request that writes it is the first of the series.

## Options

- **A: a self-contained guide in `.claude/war-table/`.** It is written from the design docs and kept in step with them like the agent files, and it is not loaded into any session, so it costs nothing until it is opened.
- **B: the same guide as a rule with no `paths`.** It would load into every session of every project, putting several hundred lines into each.
- **C: the same guide as a skill.** It loads only on demand, but it turns reference reading into a command and adds a format with its own front matter for no gain.
- **D: copying the design docs themselves.** [D0023](../decisions/2026-12-19.md#d0023-installer-scope) rules this out unless the Commander reopens it.

The suggested decision is A, for the reasons given under [The war party's information](../study/S0001-war-table-installer.md#the-war-partys-information) in the study. It is a derived document with the design docs as its source, and it adds nothing of its own.
