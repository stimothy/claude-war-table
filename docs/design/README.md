# Design docs

Design docs describe what the system in this repo is and how it works.
Both humans and AI agents read them, so write them as well-organized, well-written prose: complete sentences, a logical heading hierarchy, no run-on sentences or paragraphs, and no terse shorthand that only an agent would follow.
When a doc changes, work the change into the paragraph or sentence where it belongs instead of adding it to the end.

## Conventions

- **Naming:** files are named `NNNN-<kebab-title>.md` with a 4-digit zero-padded id. A new doc takes the next unused id, and each file covers one major topic.
- **Front matter:** every doc starts with YAML front matter holding exactly `id` (a quoted string), `title`, `description`, `createdAt` and `updatedAt`. Timestamps are UTC, in the form `YYYY-MM-DDTHH:MM:SSZ`. `createdAt` never changes, and `updatedAt` is set on every edit.
- **Splitting:** when a file grows past about 300 lines, split it by subtopic. One subtopic keeps the original file and id, the others move to new files with the next ids, and the files cross-link.
- **Index:** update the table below in the same change whenever a doc is added, split or edited.

## Index

| ID | Title | Description | Created | Updated |
| --- | --- | --- | --- | --- |
| 0001 | [Architecture](0001-architecture.md) | Overall architecture of the system: what it is, its major components and how they fit together. Placeholder until the project's purpose is defined. | 2026-12-17T06:21:02Z | 2026-12-17T06:21:28Z |
