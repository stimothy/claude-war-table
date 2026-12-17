---
paths:
  - "CLAUDE.md"
  - "README.md"
  - "docs/design/**"
---

# Documentation rules

This file is the single source of truth for how CLAUDE.md, README.md and the design docs in `docs/design/` are written.
Read it before editing any of them.

## Shared rules

- Use a clear structure and a logical heading hierarchy.
- Avoid run-on sentences and run-on paragraphs.
- Work each change into the existing document, in the paragraph or sentence where it belongs. Never tack it onto the end.
- Keep files lean. Link to other files rather than copying their content.
- When behavior, commands or workflow change, update README.md, CLAUDE.md and the design docs in the same PR. Update CONTRIBUTING.md too if it is affected.

## CLAUDE.md

- It is the entry point for AI agents: how to work in the repo and find your way around it.
- Write it for agents: dense and imperative, with exact commands and paths.
- It points to `docs/design/` for what the system is.
- AGENTS.md stays a pointer to CLAUDE.md and holds no instructions of its own.

## README.md

- It is the entry point for humans: what the repo is, how to set it up, how to find your way around, and how to develop in it.
- Write it for humans, in well-written prose.
- It points to `docs/design/` for the system design.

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
