# Decisions

This file is the registry of the repo's standing decisions, for humans and AI agents alike.
It lists only standing decisions. A decision that is replaced or removed leaves the registry, but its ledger entry stays and records what happened.
Each decision's full record lives in its daily ledger in [decisions/](decisions/README.md). The ID cell of each row links to that decision's section in its ledger.
Before changing something a standing decision covers, check here first. Changing a standing decision means recording a new decision that replaces it.
How decisions are recorded is defined in [.claude/rules/documentation.md](../.claude/rules/documentation.md).

## Standing decisions

| ID | Area | Decision | Decided By | Created At |
| --- | --- | --- | --- | --- |
| [D0001](decisions/2026-12-17.md#d0001-human-readable-docs) | Docs | README.md is the entry point for humans and CLAUDE.md is the entry point for AI agents, while AGENTS.md only points to CLAUDE.md. README.md and the shared docs are written for humans and agents alike, as well-organized, structured prose in complete sentences with no run-on sentences or paragraphs, and each change is worked into the paragraph or sentence where it belongs. | stimothy | 2026-12-17T08:54:54Z |
| [D0002](decisions/2026-12-17.md#d0002-docs-land-with-the-change) | Docs | Docs stay up to date with the change that affects them and land in the same commit as that change. Pull requests are squash merged, so updating every affected doc in the same pull request lands them in one commit on `master`. | stimothy | 2026-12-17T08:54:54Z |
| [D0003](decisions/2026-12-17.md#d0003-branches-and-naming) | Git | Every change is made on a branch and never pushed directly to `master`. Branch names follow `<type>/<short-kebab-summary>`, where the type is the Conventional Commits type of the pull request title, and pull request titles follow Conventional Commits. | stimothy | 2026-12-17T08:54:54Z |
| [D0004](decisions/2026-12-17.md#d0004-rebase-to-update) | Git | A pull request branch is brought up to date with `master` by rebasing onto it, never by merging `master` in. The rebased branch is pushed with `git push --force-with-lease`, plain `--force` is never used, and `master` is never force-pushed. | stimothy | 2026-12-17T08:54:54Z |
| [D0005](decisions/2026-12-17.md#d0005-coderabbit-review-process) | Review | CodeRabbit is on the free tier and is rate-limited, so an agent waits for its review with a background poll and treats the PR as rate-limited if none arrives within about 30 minutes. Each of its threads is validated, answered and left for CodeRabbit to resolve, with at most 3 rounds per thread, and no second full review is ever requested. | stimothy | 2026-12-17T08:54:54Z |
| [D0006](decisions/2026-12-17.md#d0006-merge-gate-and-polling) | Git | An agent may merge its own pull request, with `gh pr merge <n> --squash` and never `--admin`, only when every required check passes, every review thread is resolved, CodeRabbit is not requesting changes and the branch is up to date with `master`. Every wait runs as a background poll with exponential backoff, using `scripts/wait-for-pr.sh`, which starts at 5 seconds, doubles each time and stops growing at 1 minute. | stimothy | 2026-12-17T08:54:54Z |
| [D0007](decisions/2026-12-17.md#d0007-no-committed-secrets) | Security | Secrets are never committed, because the repo is public. | stimothy | 2026-12-17T08:54:54Z |
| [D0008](decisions/2026-12-18.md#d0008-design-studies) | Docs | Design studies live in `docs/study/`, are named `NNNN-<kebab-title>.md`, and each is committed and merged to `master` before the work it studies begins. They are shared docs, written for humans and AI agents alike under the same prose rules as the other shared docs. | stimothy | 2026-12-18T05:40:39Z |
