# Design docs

Design docs describe what the system in this repo is and how it works.
Each file is named `NNNN-<kebab-title>.md` with a 4-digit zero-padded id, covers one major topic, and starts with YAML front matter: `id`, `title`, `description`, `createdAt` and `updatedAt` (UTC, `YYYY-MM-DDTHH:MM:SSZ`).
`createdAt` never changes; `updatedAt` is set on every edit.
When a file grows past about 300 lines, split it by subtopic: one subtopic keeps the original file and id, the others move to new files with the next unused ids, and the files cross-link.
Update the index below in the same change whenever a doc is added, split or edited.

| ID | Title | Description | Created | Updated |
| --- | --- | --- | --- | --- |
| 0001 | [Architecture](0001-architecture.md) | Overall architecture of the system: what it is, its major components and how they fit together. Placeholder until the project's purpose is defined. | 2026-12-17T06:21:02Z | 2026-12-17T06:21:02Z |
