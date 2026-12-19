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
| [D0012](decisions/2026-12-18.md#d0012-the-scout) | Process | A Scout writes the design study for a large topic, in place of a Forgemaster. The Quartermaster writes a small one itself when that is cheaper than handing it off. | Commander | 2026-12-18T06:33:59Z |
| [D0013](decisions/2026-12-18.md#d0013-question-rank-and-priority) | Process | A question carries a rank, R1 to R6, for who settles it, and a priority, P1 to P4, for how urgently it needs an answer. R1 is the Commander only. | Commander | 2026-12-18T06:34:00Z |
| [D0014](decisions/2026-12-18.md#d0014-findings-f1-to-f4) | Process | Review findings are graded F1 to F4, and a change with an open F1 or F2 finding does not pass the proof mark. | Commander | 2026-12-18T06:34:02Z |
| [D0015](decisions/2026-12-18.md#d0015-final-gauntlet-and-recruit-in-parallel) | Process | At the end of a series the final Gauntlet and the Recruit's trial run in parallel. | Commander | 2026-12-18T06:34:03Z |
| [D0016](decisions/2026-12-18.md#d0016-study-contents-and-removal) | Docs | A design study holds the request, the current state, the approach, the split into changes, the questions and the risks. It is removed in the last pull request of its series. | Claude | 2026-12-18T06:34:04Z |
| [D0017](decisions/2026-12-18.md#d0017-models-effort-and-cache-duration) | Design | The agent that starts another chooses its model and effort for the job, and cache duration is fixed per role. A Journeyman runs on Sonnet and an Apprentice on Haiku, and a reviewer never runs on a less capable model than the agent whose work it reviews. | Commander | 2026-12-18T06:56:21Z |
| [D0019](decisions/2026-12-18.md#d0019-when-a-study-is-required) | Docs | A design study is required only for work that spans more than one pull request. Work that fits in one pull request needs none. | Commander | 2026-12-18T07:02:48Z |
| [D0020](decisions/2026-12-18.md#d0020-default-models-for-spawned-roles) | Design | The Scout, the Forgemaster, the Proofmaster, the Raider and the Assayer default to Opus, and the Recruit defaults to Sonnet. | Commander | 2026-12-18T07:16:48Z |
| [D0021](decisions/2026-12-19.md#d0021-documentation-system-design-doc) | Design | The documentation system is part of the War Table's design and has a design doc of its own, because it carries over to other projects. | Commander | 2026-12-19T04:24:59Z |
| [D0022](decisions/2026-12-19.md#d0022-agent-files-by-instruction-only) | Design | The agent files live in `agents/` at the repo root, one per role, written from the design docs. Agents are bounded by written instruction alone, with no tool restrictions or hooks. | Commander | 2026-12-19T04:27:38Z |
| [D0023](decisions/2026-12-19.md#d0023-installer-scope) | Design | The installer, once built, installs the War Table at the project level only, never in the home directory. It copies the agent files, the documentation system and the war party's information, but none of this repo's own design docs, decisions or questions. | Commander | 2026-12-19T04:27:39Z |
| [D0024](decisions/2026-12-19.md#d0024-self-contained-agent-files) | Design | Each agent file is self-contained. Its front matter holds only the name, the description, the role's default model and, for the Forgemaster, the one-hour cache. | Claude | 2026-12-19T04:27:40Z |
| [D0025](decisions/2026-12-19.md#d0025-the-chain-of-command-applies-in-this-repo) | Process | This repo is worked on with the War Table from now on, so its ranks follow the chain of command as the design docs define it. There is no interim rule. | Commander | 2026-12-19T04:31:50Z |
| [D0026](decisions/2026-12-19.md#d0026-installer-on-the-path-updated-by-re-running) | Design | The installer is a command a person puts on their PATH and runs in any repo. Running it again updates that repo to the latest, and the root `README.md` explains both. | Commander | 2026-12-19T04:53:29Z |
| [D0027](decisions/2026-12-19.md#d0027-the-installer-command) | Design | The installer is the command `war-table`, kept in `bin/`. It takes an optional project path that defaults to the current directory, and the README shows both ways of putting it on the PATH. | Commander | 2026-12-19T05:00:26Z |
| [D0028](decisions/2026-12-19.md#d0028-a-check-for-the-installer) | Design | The installer gets a workflow job that runs its `--check` mode and a test install and re-run in a temporary repository, with `shellcheck` on the script. The job is not required for merging at first. | Commander | 2026-12-19T05:00:26Z |
