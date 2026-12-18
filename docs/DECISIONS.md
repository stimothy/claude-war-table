# Decisions

This file is the registry of the repo's standing decisions, for humans and AI agents alike.
It lists only standing decisions. A decision that is replaced or removed leaves the registry, but its ledger entry stays and records what happened.
Each decision's full record lives in its daily ledger in [decisions/](decisions/README.md). The ID cell of each row links to that decision's section in its ledger.
Before changing something a standing decision covers, check here first. Changing a standing decision means recording a new decision that replaces it.
How decisions are recorded is defined in [.claude/rules/documentation.md](../.claude/rules/documentation.md).

## Standing decisions

| ID | Area | Decision | Decided By | Created At |
| --- | --- | --- | --- | --- |
| [D0001](decisions/2026-12-17.md#d0001-human-readable-docs) | Docs | README.md is the entry point for humans and CLAUDE.md the entry point for AI agents. The shared docs are written as structured prose for both. | Commander | 2026-12-17T08:54:54Z |
| [D0002](decisions/2026-12-17.md#d0002-docs-land-with-the-change) | Docs | Docs are updated in the same pull request as the change that affects them. | Commander | 2026-12-17T08:54:54Z |
| [D0003](decisions/2026-12-17.md#d0003-branches-and-naming) | Git | Every change goes through a pull request from a branch named after its Conventional Commits type, never straight to `master`. | Commander | 2026-12-17T08:54:54Z |
| [D0004](decisions/2026-12-17.md#d0004-rebase-to-update) | Git | Branches are updated by rebasing onto `master` and pushing with `--force-with-lease`, never by merging `master` in. | Commander | 2026-12-17T08:54:54Z |
| [D0005](decisions/2026-12-17.md#d0005-coderabbit-review-process) | Review | Every pull request goes through a CodeRabbit review process built around its free-tier rate limit. | Commander | 2026-12-17T08:54:54Z |
| [D0006](decisions/2026-12-17.md#d0006-merge-gate-and-polling) | Git | An agent merges its own pull request only once the merge gate is met. Every wait is a background poll with backoff. | Commander | 2026-12-17T08:54:54Z |
| [D0007](decisions/2026-12-17.md#d0007-no-committed-secrets) | Security | Secrets are never committed, because the repo is public. | Commander | 2026-12-17T08:54:54Z |
| [D0008](decisions/2026-12-18.md#d0008-design-studies) | Docs | Design studies live in `docs/study/`, and each is merged before the work it studies begins. | Commander | 2026-12-18T05:40:39Z |
| [D0009](decisions/2026-12-18.md#d0009-short-decision-summaries) | Docs | Each decision's summary in the registry is one or two short sentences. Its context, specification and details live in its ledger entry. | Commander | 2026-12-18T05:42:14Z |
| [D0010](decisions/2026-12-18.md#d0010-the-commander) | Docs | The person this repo works for is called the Commander throughout the docs. Contributor-facing files and anything GitHub reads keep the word maintainer and the real GitHub login. | Commander | 2026-12-18T06:25:35Z |
