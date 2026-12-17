---
paths:
  - "CLAUDE.md"
  - "README.md"
  - "docs/**"
---

# Documentation rules

This file is the single source of truth for how CLAUDE.md, README.md and the docs under `docs/` are written, including `docs/README.md`, `docs/PROGRESS.md` and the design docs in `docs/design/`.
It also covers the logs of open questions and open defects and gaps: `docs/QUESTIONS.md` with the question files in `docs/questions/`, and `docs/BACKLOG.md` with the item files in `docs/backlog/`.
Finally, it covers the decision registry `docs/DECISIONS.md` and the daily ledgers in `docs/decisions/`.
Read it before editing any of them.

## Shared rules

- Use a clear structure and a logical heading hierarchy.
- Avoid run-on sentences and run-on paragraphs.
- Work each change into the existing document, in the paragraph or sentence where it belongs. Never tack it onto the end.
- Keep files lean. Link to other files rather than copying their content.
- When behavior, commands or workflow change, update README.md, CLAUDE.md and the design docs in the same PR. Update CONTRIBUTING.md too if it is affected. Keep `docs/PROGRESS.md` current in the same PR as the work it tracks.

## CLAUDE.md

- It is the entry point for AI agents: how to work in the repo and find your way around it.
- Write it for agents: dense and imperative, with exact commands and paths.
- It points to `docs/README.md` (the docs index) for finding your way around the docs.
- AGENTS.md stays a pointer to CLAUDE.md and holds no instructions of its own.

## README.md

- It is the entry point for humans: what the repo is, how to set it up, how to find your way around, and how to develop in it.
- Write it for humans, in well-written prose.
- It points to `docs/README.md` (the docs index) for the design docs and where work stands.

## Docs index (`docs/README.md`)

- It is the index of `docs/`: it links each directory and doc and explains what each is for.
- It has no front matter.
- Update it in the same change that adds, renames or removes a directory or doc under `docs/`.

## Progress (`docs/PROGRESS.md`)

Humans and agents read it alike, so write it in the same well-written prose as README.md and the design docs: complete sentences, no agent-only shorthand.

- It holds where work stands, in four fixed sections, in this order:
  - `## In progress`: work being done now.
  - `## Waiting on the maintainer`: work that needs a decision or input from the maintainer.
  - `## Up next`: work that can start once something in progress finishes.
  - `## Blocked`: work that cannot start or continue, with its blocker.
- Each section opens with one short sentence on what belongs there. An empty section then says "Nothing right now."
- It holds only current work. The PR that lands an item on `master` removes it, because the generated release notes record landed work. Never keep finished items or history.
- Update it when work starts, when it waits on the maintainer, and when it gets blocked or unblocked.
- Use short bullets, each a complete sentence. Each blocked item names its blocker. An item that is blocked or waiting on a question links to that question's file in `docs/questions/`. An item that fixes a logged defect or gap links to that item's file in `docs/backlog/`.
- It has no front matter.

## Questions (`docs/QUESTIONS.md` and `docs/questions/`)

`docs/QUESTIONS.md` and the files in `docs/questions/` log the open questions that must be answered for current or upcoming work.
Humans and agents read them alike, so write the index and every question file in the same well-organized prose as README.md, `docs/PROGRESS.md` and the design docs: complete sentences, no agent-only shorthand and no run-ons.

### Question index

- `docs/QUESTIONS.md` is the index. It has no front matter, and `docs/questions/` has no README.
- It holds a table with the columns ID (linked to the question file), Area, Question (one or two sentences), Priority (`P1` to `P4`), Raised By and Created At (UTC, `YYYY-MM-DDTHH:MM:SSZ`).
- Keep it in sync with each question file's front matter, in the same change that adds, edits or removes a question.

### Question naming

- Name files `QNNNN-<kebab-title>.md`, with a 4-digit zero-padded id prefixed by `Q`, such as `Q0001`.
- A new question takes the next unused id. Ids are never reused.

### Question front matter

Every question file starts with YAML front matter holding exactly these keys. Their values are the ones shown in the `docs/QUESTIONS.md` index row:

- `id`: the id as a quoted string, such as `"Q0001"`.
- `area`: the part of the system or project the question concerns.
- `question`: one or two sentences. Quote the value if it contains a colon.
- `priority`: `P1` to `P4`, as defined in the [Priorities section of `docs/QUESTIONS.md`](../../docs/QUESTIONS.md#priorities).
- `raisedBy`: the GitHub login of the person who raised it, or `Claude` for an agent.
- `createdAt`: a UTC timestamp, `YYYY-MM-DDTHH:MM:SSZ`, from `date -u +%Y-%m-%dT%H:%M:%SZ`.

### Question body

The body is the specification of the question, in prose, with these sections:

- `## Context`: why the question matters and which work needs it.
- `## Details`: what exactly must be decided, and any constraints.
- `## Options`: the known options and their trade-offs, if there are any.

Mermaid diagrams are allowed where they help, following the diagram guidance in the design docs section below.

### Answering a question

Answering a question takes these steps, all in the same PR:

- Record the answer as a decision in that day's ledger and in the registry, as described in the [Decisions section](#decisions-docsdecisionsmd-and-docsdecisions).
- Work the answer into the relevant design doc.
- Delete the question file and its index row. The log holds only open questions and is not a history.

The decision's Context names the question's id as plain text, because the question file is deleted.

## Backlog (`docs/BACKLOG.md` and `docs/backlog/`)

`docs/BACKLOG.md` and the files in `docs/backlog/` log the open defects and gaps: things that do not work as intended and things that are missing.
Humans and agents read them alike, so write the index and every item file in the same well-organized prose as README.md, `docs/PROGRESS.md` and the design docs: complete sentences, no agent-only shorthand and no run-ons.

### Backlog index

- `docs/BACKLOG.md` is the index. It has no front matter, and `docs/backlog/` has no README.
- It holds two tables, Defects and Gaps, with the columns ID (linked to the item file), Area, Defect or Gap (one or two sentences), Priority (`C1` to `C4`), Found By and Created At (UTC, `YYYY-MM-DDTHH:MM:SSZ`).
- Keep it in sync with each item file's front matter, in the same change that adds, edits or removes an item.

### Backlog naming

- Name defect files `BNNNN-<kebab-title>.md` and gap files `GNNNN-<kebab-title>.md`, each with a 4-digit zero-padded id, such as `B0001` or `G0001`.
- Defect and gap ids are numbered independently. A new item takes the next unused id of its type. Ids are never reused.

### Backlog front matter

Every item file starts with YAML front matter holding exactly these keys. Their values are the ones shown in the `docs/BACKLOG.md` index row:

- `id`: the id as a quoted string, such as `"B0001"` or `"G0001"`.
- `area`: the part of the system or project the item concerns.
- `summary`: one or two sentences. Quote the value if it contains a colon.
- `priority`: `C1` to `C4`, as defined in the [Priorities section of `docs/BACKLOG.md`](../../docs/BACKLOG.md#priorities).
- `foundBy`: the GitHub login of the person who found it, or `Claude` for an agent.
- `createdAt`: a UTC timestamp, `YYYY-MM-DDTHH:MM:SSZ`, from `date -u +%Y-%m-%dT%H:%M:%SZ`.

### Backlog body

The body is the specification of the item, in prose, with these sections:

- `## Impact`: who or what is affected, and how badly.
- `## Details`: for a defect, the steps to reproduce and the expected versus the actual behavior. For a gap, what is missing and what is wanted.
- `## Proposed fix`: the known approaches and their trade-offs, if there are any.

Mermaid diagrams are allowed where they help, following the diagram guidance in the design docs section below.

### Closing a backlog item

- Delete the item file and its index row in the same PR that fixes it. The log holds only open items and is not a history, because the generated release notes record landed work.
- While an item is being worked on, its entry in `docs/PROGRESS.md` links to the item file.

## Decisions (`docs/DECISIONS.md` and `docs/decisions/`)

`docs/DECISIONS.md` is the registry of standing decisions, and `docs/decisions/` holds the daily ledgers that record every decision in full.
Humans and agents read them alike, so write them in the same well-organized prose as README.md and the design docs: complete sentences, no agent-only shorthand and no run-ons.
Agents may record only decisions they are allowed to make. P1 decisions are the maintainer's, as defined in the [Priorities section of `docs/QUESTIONS.md`](../../docs/QUESTIONS.md#priorities).

### Decision registry

- `docs/DECISIONS.md` is the registry. It has no front matter.
- It holds a table with the columns ID, Area, Decision (one or two sentences), Decided By and Created At (UTC, `YYYY-MM-DDTHH:MM:SSZ`).
- The ID cell links to the decision's section in its ledger, such as `[D0001](decisions/2026-12-17.md#d0001-squash-merge-only)`.
- It lists standing decisions only. Remove a row in the same change that replaces or removes its decision.
- Keep each row in sync with the metadata of its ledger entry.

### Decision ids

- An id is `D` plus a 4-digit zero-padded number, such as `D0001`.
- A new decision takes the next unused id. Ids are never reused.

### Decision ledgers

- There is one file per UTC day with at least one decision, named `YYYY-MM-DD.md`.
- Its H1 is the date.
- Its front matter holds exactly these keys. Their values are the ones shown in the ledger's index row:
  - `date`: the date as a quoted string, such as `"2026-12-17"`.
  - `decisions`: a YAML list of quoted ids, such as `["D0001", "D0002"]`.
- `docs/decisions/README.md` is the index. It has no front matter and holds a table with the columns Date (linked to the ledger file) and Decisions, such as `D0001–D0004`, or a comma list when the ids are not contiguous.
- Keep the index in sync in the same change that adds a decision.

### Decision entries

Each decision is one section in its day's ledger, headed `## DNNNN: <short title>`. The heading gives a stable anchor, such as `#d0001-short-title`, which the registry links to. Never rename a heading once it is linked.

Directly under the heading, a list holds the metadata:

- Area: the part of the system or project the decision concerns.
- Decision: one or two sentences, the same as in the registry.
- Decided by: the GitHub login of the decider, or `Claude` for an agent.
- Created at: a UTC timestamp, `YYYY-MM-DDTHH:MM:SSZ`, from `date -u +%Y-%m-%dT%H:%M:%SZ`.
- Status: `Standing`, `Replaced by [DNNNN](...)` on a UTC timestamp, or `Removed` on a UTC timestamp with the reason.

The entry then has these subsections:

- `### Context`: what led to the decision, including the question, recommendation or options it answered. Quote or summarize them so that a short answer can be understood.
- `### Details`: the full specification of the decision.
- `### Maintainer's words`: required when the maintainer decided. Quote their words verbatim as a blockquote, without fixing typos or wording. When the answer is short, such as "go with your recommendation", also quote the message they replied to. Omit this subsection for decisions made by an agent.
- `### Consequences`: what changes as a result.

These subheadings repeat across entries, so `.markdownlint-cli2.jsonc` sets MD024 to `siblings_only`.

### Replacing or removing a decision

A ledger is append-only history. Never delete or rewrite an entry. Only the Status line of an old entry ever changes.

- To replace a decision, record a new decision in that day's ledger. In the same change, set the old entry's Status to `Replaced by ...` and remove the old row from the registry.
- To remove a decision, set its Status to `Removed` with the reason, and remove its registry row in the same change.

## Design docs (`docs/design/`)

Design docs describe what the system is and how it works.
Humans and agents read them alike, so write them in well-written prose with complete sentences and no agent-only shorthand.
The one exception is `docs/design/README.md`: it is the index, not a design doc. It has no front matter and no `NNNN` name, and the Naming, Front matter and Splitting rules below do not apply to it.

### Diagrams

Use Mermaid diagrams wherever a visual aid helps explain architecture, components, flows, sequences, state, data relationships or charts.
Write them as fenced `mermaid` code blocks, which GitHub renders natively.

- A diagram supports the prose and never replaces it. Introduce it with a sentence.
- Keep each diagram small and focused, and split large ones.
- Pick the fitting type: `flowchart`, `sequenceDiagram`, `stateDiagram-v2`, `erDiagram`, `classDiagram` and so on.

### Naming

- Name files `NNNN-<kebab-title>.md`, with a 4-digit zero-padded id.
- A new doc takes the next unused id.
- Each file covers one major topic.

### Front matter

Every doc starts with YAML front matter holding exactly these keys:

- `id`: the id as a quoted string, such as `"0001"`.
- `title`: the document title.
- `description`: one or two sentences. Quote the value if it contains a colon.
- `createdAt`: a UTC timestamp, `YYYY-MM-DDTHH:MM:SSZ`.
- `updatedAt`: a UTC timestamp in the same form.

Get timestamps with `date -u +%Y-%m-%dT%H:%M:%SZ`.
`createdAt` never changes. Set `updatedAt` to the current time on every edit.

### Splitting

- When a file grows past about 300 lines, split it by subtopic.
- One subtopic keeps the original file and id.
- Each other subtopic moves to a new file with the next ids, in order.
- Cross-link the files that came from the split.

### Index

`docs/design/README.md` holds an index table with the columns ID, Title (linked to the file), Description, Created and Updated.
Keep it in sync with each doc's front matter, in the same change that adds, splits or edits a doc.
