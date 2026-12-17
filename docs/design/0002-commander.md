---
id: "0002"
title: Commander
description: "Who the commander is, what the commander does and decides, and what the commander never has to do. It also defines the proof mark and lists what is still to come."
createdAt: 2026-12-17T22:48:43Z
updatedAt: 2026-12-17T22:48:43Z
---

# Commander

## Who the commander is

The commander is the human user who works with the war table.
In this repo the commander is the GitHub account `stimothy`.
This is the one doc that ties the role to the human. Everywhere else, the repo says "the commander".

The commander owns the direction, the taste, and every call that is hard to undo.

## The war table and the war party

The war table is the definition of a team of Claude agents, together with the docs system in this repo: the design docs, [progress](../PROGRESS.md), [questions](../QUESTIONS.md), [backlog](../BACKLOG.md) and [decisions](../DECISIONS.md).
The commander will use both in other projects.
The format and structure of the docs carry over between projects, but the content does not.
The decisions, progress, questions and backlog in this repo are about this repo and are never applied to another project.
How the war table is installed in other projects is to come.

The war table works for the commander and responds to the commander's requests.
The commander leads the war party, which is the Claude agents that do the work.

## Working through the Quartermaster

An agent named the Quartermaster is to come. The commander is the human who starts it.
The commander's entire interaction with the war party goes through the Quartermaster, and the commander never needs to talk to any other agent.

The following diagram shows the flow between the commander, the Quartermaster and the war party.

```mermaid
flowchart LR
    C[Commander] -->|requests and directives| Q[Quartermaster]
    Q -->|decisions with options A to D, and called-out decisions| C
    Q --> W[War party: Claude agents]
```

The commander launches the Quartermaster in any project with one of these commands. Both are planned, and the Quartermaster does not exist yet.

```sh
claude --agent quartermaster --effort high           # in a terminal
claude agents --agent quartermaster --effort high    # in the agents view
```

When the Quartermaster goes idle or uses up its token budget, the commander resumes it.

## What the commander does

- Brings the work: an idea, a request, or a standing directive. A standing directive is a decision the commander has already made. It is recorded, and the project is adjusted to match.
- Designs the change together with the Quartermaster.
- Makes decisions. The Quartermaster brings each decision with up to 4 options, labeled A to D, and recommends one of them.
- Overrules, where wanted. The Quartermaster calls out any decision it made without the commander, and the commander can overrule any of them. How it calls them out is to come.
- Resumes the Quartermaster when it goes idle or uses up its token budget.

## What only the commander decides

These decisions are rank R1, the commander's alone. This list is the canonical one, and the [Ranks section of QUESTIONS.md](../QUESTIONS.md#ranks) points here.

1. Every R1 question, whether it is logged in [QUESTIONS.md](../QUESTIONS.md) or comes up in a live session with the Quartermaster.
2. Anything that would take more than about an hour of work to undo.
3. Any work outside the project the agents were launched in. Claude's own job and temporary directories are the exception.
4. When to publish, release, package or deploy. In this repo the commander has approved automatic releases through GitHub Actions when a pull request is merged, as recorded in [D0010](../decisions/2026-12-17.md#d0010-releases-on-merge).
5. Adding or upgrading a dependency, whether in the project or as a tool on the commander's computer. Agents may suggest one, and the commander decides.
6. Skipping, weakening or removing a check.
7. Which GitHub checks are required for a pull request to be merged.
8. The project's taste, look and feel.
9. Stalemates. When the Proofmaster pushes back on a decision the Quartermaster made and they still disagree after 2 rounds, the decision goes to the commander with both arguments.
10. A change the Proofmaster has reviewed 3 times that still has an F1 or F2 finding, which are the high and medium findings.
11. Any check that still fails after 3 attempts to fix it.

Security also stays R1. It was P1 before ranks and priorities were split.

## What the commander does not do

- Approve each merge. When a pull request meets the proof mark, the Quartermaster merges it without asking.
- Ask for the docs to be updated. The Proofmaster catches that.
- Talk to any agent other than the Quartermaster.
- Hold up work while waiting for answers. Work that does not depend on a pending commander decision continues. So does work that follows a decision the Quartermaster made and the Proofmaster agreed with. Only R1 decisions block work, such as hard-to-undo calls and stalemates, and only the work that depends on them when nothing else can be done.

The chain of command is to come.

In short, the commander's entire interaction with the war party goes through the Quartermaster. Decisions that need the commander's sign-off go to the commander, and the Quartermaster can make the lesser ones.

## The proof mark

The proof mark is the merge gate. A pull request meets it when:

- every required check passes,
- every review comment and thread is resolved,
- CodeRabbit is not requesting changes,
- the branch is up to date with `master`, and
- there are no F1 or F2 findings.

The F1 and F2 condition applies once the Proofmaster and the F1–F4 scale exist. Until then it is to come.
The CodeRabbit process in [CLAUDE.md](../../CLAUDE.md) still applies.
The decision is recorded in [D0011](../decisions/2026-12-17.md#d0011-proof-mark).

## To come

[PROGRESS.md](../PROGRESS.md) tracks each of these items. The commander has not defined them yet:

- The Quartermaster, and how it calls out the decisions it made without the commander.
- The Proofmaster, which reviews changes, catches missing docs updates and pushes back on the Quartermaster's decisions, and the F1–F4 scale for its findings.
- The chain of command.
- How the war table is installed in other projects.
- The decision process: how agents and the commander decide, and what gets recorded.
