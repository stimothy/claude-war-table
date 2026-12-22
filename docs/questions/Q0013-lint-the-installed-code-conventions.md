---
id: "Q0013"
area: Checks
question: Should the two folders of installed code conventions be left out of the Markdown lint, as the conventions' own guide advises, or stay linted?
rank: R1
priority: P4
raisedBy: Proofmaster
createdAt: 2026-12-22T20:02:40Z
---

# Whether to lint the installed code conventions

## Context

[D0048](../decisions/2026-12-22.md#d0048-code-conventions-in-this-repo) installed the code conventions in `.claude/rules/code-conventions/` and `.claude/code-conventions/`. Their command owns those files, so they are never edited by hand.
[Their guide](../../.claude/code-conventions/README.md#markdown-lint) advises a project to leave both folders out of its Markdown lint. This repo lints every Markdown file, and `markdownlint` is a required check. The review of the install found the difference.

## Details

What must be decided is whether `.markdownlint-cli2.jsonc` ignores the two folders. Leaving files out narrows a required check, so the rank is R1.

Nothing waits on the answer, so the priority is P4. The installed files pass the lint today, because this repo turns off the rule on line length, which is the guide's main reason for its advice. The question matters only when a later version of the conventions fails the lint. The pull request that brings that version would then be blocked by files that must not be edited here.

## Options

- **A: keep linting them.** The check stays as it is. A version that fails the lint is seen in the pull request that updates the conventions, and is fixed in the conventions' own repository, which the Commander also owns.
- **B: leave both folders out.** This follows the guide, and an update can never be blocked by the lint. The check then covers less, and `CLAUDE.md` and `docs/design/0022-installer.md`, which say that every Markdown file is linted, change with it.

The suggested decision is A, because nothing fails today and B can be chosen when something does.
