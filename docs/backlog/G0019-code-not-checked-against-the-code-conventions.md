---
id: "G0019"
area: Code
summary: The installer and the shell scripts were written before the code conventions were installed and have not been checked against them, and this repo has neither the formatter nor the coverage tool the conventions ask for.
priority: C4
foundBy: Quartermaster
createdAt: 2026-12-22T19:57:19Z
---

# The code is not checked against the code conventions

## Impact

An agent that changes `bin/war-table` or a script in `scripts/` reads conventions that the code around its change may not follow, so it has to choose between matching the file and following the convention. Nothing the scripts do is affected.

## Details

[D0048](../decisions/2026-12-22.md#d0048-code-conventions-in-this-repo) installed the conventions in `.claude/rules/code-conventions/`. `bin/war-table`, `scripts/test-war-table.sh` and `scripts/wait-for-pr.sh` are older than that, and nobody has compared them with the conventions.

Two conventions ask for tooling this repo does not have:

- [Formatting and linting](../../.claude/rules/code-conventions/general/formatting-and-linting.md) asks for a formatter and a linter in every project. `shellcheck` and `markdownlint` are linters, and there is no formatter for the shell scripts.
- [Testing](../../.claude/rules/code-conventions/general/testing.md) asks for a focus on 80% code coverage. Nothing here measures coverage.

## Proposed fix

Compare the three scripts with the conventions. Fix what is worth changing, and name each convention this repo departs from in `.claude/rules/code-conventions-local.md`, as [the conventions' guide](../../.claude/code-conventions/README.md#departing-from-a-convention) describes. Adding a formatter or a coverage tool is a new dependency, which is the Commander's to decide (rank R1).
