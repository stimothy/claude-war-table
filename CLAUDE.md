# CLAUDE.md

Agent entry point. Read it fully before changing anything.
Humans start at [README.md](README.md); `AGENTS.md` only points here.

The Commander is the person this repo works for and who owns it (GitHub `stimothy`).

This repo defines the Claude War Table, a team of Claude agents (the war party) led by the Commander, as design docs covering the roles, the process and the records, and as one agent file per role in `agents/`, written from those docs. Start at [docs/design/0001-architecture.md](docs/design/0001-architecture.md). The War Table is installed in this repo: Claude Code loads the agents from `.claude/agents/`, and the Commander starts work here by launching the Quartermaster (`claude --agent quartermaster`). The rules below are this project's own instructions, which every member of the war party follows.

Read [docs/README.md](docs/README.md) (the docs index) to orient yourself. Then read:

- [docs/design/](docs/design/README.md) to understand the system.
- [docs/study/](docs/study/README.md) for design studies of upcoming work.
- [docs/PROGRESS.md](docs/PROGRESS.md) for where work stands.
- [docs/QUESTIONS.md](docs/QUESTIONS.md) for open questions.
- [docs/BACKLOG.md](docs/BACKLOG.md) for open defects and gaps.
- [docs/DECISIONS.md](docs/DECISIONS.md) for standing decisions.

Do not invent features or stacks.

Where things live: `agents/` is the source of the agent files, and `.claude/agents/` holds their installed copies. `bin/war-table` is the installer, described in [docs/design/0022-installer.md](docs/design/0022-installer.md), and `scripts/test-war-table.sh` is its test. `seed/` holds the files the installer writes once into a project that lacks them. `.claude/war-table/README.md` is the war party's guide. `.claude/rules/code-conventions/` holds the code conventions this repo's code follows, and `.claude/code-conventions/README.md` is their guide.

## Commands

- Lint: `npx markdownlint-cli2` (`--fix`, then review the diff and fix the rest by hand). Every `.md` file must pass before a PR.
- Poll a PR: `scripts/wait-for-pr.sh <pr-number> <mode> [timeout-seconds]`. Modes: `coderabbit` (CodeRabbit's first comment: prints `rate-limited` or `reviewing`), `checks` (until no check is pending; a check that has not appeared yet is not waited for), `answered` (until every thread CodeRabbit opened is resolved, or its last comment is CodeRabbit's own or carries a CodeRabbit reaction), `approved` (until CodeRabbit's latest approving or change-requesting review is an approval) and `ready` (until no review thread is unresolved, the review decision is not changes requested, no check is pending and the branch merges cleanly; it prints `fail` and stops as soon as any check has failed or been cancelled, required or not, and `behind` when the branch is behind `master`). The script reads at most 100 comments, reviews and threads, and 50 reactions per comment, and exits 1 beyond that. A timeout after a failed lookup exits 1, not 2. Its header documents the timeouts and exit codes.
- The poller and the `gh` commands below need the GitHub CLI, signed in.
- Check the installer's shipped files: `bin/war-table --check`. Test the installer end to end: `scripts/test-war-table.sh` (it works only in throwaway repositories under a temporary folder; set `WAR_TABLE_TEST_SHELL=dash` to run the installer under `dash`). Run `bin/war-table --check` and `scripts/test-war-table.sh` in every PR that touches the installer, its test, `agents/`, `seed/`, `.claude/rules/documentation.md` or `.claude/war-table/`, and run `shellcheck bin/war-table scripts/*.sh`, where `shellcheck` is installed, in every PR that touches a shell script.
- Never run `bin/war-table` on another project unless the Commander asks: that is work outside this repo, which is R1.
- Do not invent build or test commands. There are none beyond these.

## Git and PR rules

Git remotes and pull requests belong to the Quartermaster: it pushes, opens and merges pull requests and runs the CodeRabbit process below. No other agent pushes, or opens, changes or merges a pull request. A Forgemaster commits only to the branch of its change.

- Work on a branch and open a PR. Name the branch `<type>/<short-kebab-summary>` with the Conventional Commits type of the PR title, such as `docs/record-initial-decisions`. Never push to `master` (a ruleset blocks it) and never force-push it. Open the PR with the template in `.github/pull_request_template.md`.
- Squash merge only. PR titles and commit messages use Conventional Commits (`feat:`, `fix:`, `docs:`, `chore:`, `ci:`).
- Required checks: `markdownlint` and `release-label`. The `installer` and `shellcheck` checks run on every PR too, and are not required.
- Update a branch from `master` by rebasing: `git fetch origin && git rebase origin/master`, then `git push --force-with-lease`. Never merge `master` into a branch and never use plain `--force`.
- Exactly one release label per PR: `release:major` (breaking), `release:minor` (feature), `release:patch` (everything else). Set it with `gh pr edit <n> --add-label <label>`. Bot PRs are exempt and create no release.
- Releases are automatic on merge. Never create tags or releases by hand.
- Required approvals are 0, but CODEOWNERS (`* @stimothy`) needs the Commander's approval on others' PRs. The Commander decides whether a PR from anyone else is valid.
- Merge gate: merge your own PR only when acting for the Commander, every required check passes, every review thread is resolved, CodeRabbit is not requesting changes, the branch is up to date with `master`, and the CodeRabbit process below is done. Merge with `gh pr merge <n> --squash`; never use `--admin`. If `ready` prints `fail` for a check that is not required, handle the failure as [When a check fails](docs/design/0005-pull-request-and-merge.md#when-a-check-fails) says.
- Dependabot pull requests upgrade dependencies, which is R1. Merge them only on the Commander's instruction.
- Every wait runs in the background through `scripts/wait-for-pr.sh`, which polls with backoff: 5 seconds first, doubling each time, capped at 1 minute. Never wait with a foreground sleep.

## CodeRabbit process

CodeRabbit is on the free tier and rate-limited. For each PR:

1. After opening the PR, run `scripts/wait-for-pr.sh <n> coderabbit` in the background. It waits up to about 30 minutes for CodeRabbit's first comment. `reviewing` means a review is coming. `rate-limited`, or a timeout, means treat the PR as rate-limited.
2. When rate-limited, CodeRabbit's status check is skipped and does not block the PR. Merge once the merge gate above is met (`scripts/wait-for-pr.sh <n> ready`).
3. A review with no findings is approved by CodeRabbit automatically. With findings, it usually requests changes.
4. Read every thread. Validate each comment critically and never accept it blindly. Fix the valid ones, commit and push. Reply to every thread with the fix and its commit SHA, or with why it was declined.
5. Never resolve CodeRabbit threads yourself. CodeRabbit reads your replies, answers with an emoji or a reply, and resolves a thread itself when it deems it resolved. After replying, wait for that with `scripts/wait-for-pr.sh <n> answered`.
6. A pushback reply from CodeRabbit is a new review round on that thread: validate it again, fix it if valid, and reply. Go at most 3 rounds per thread. After the third, reply that the thread is being bypassed, resolve it so the merge gate can pass, and tell the Commander.
7. CodeRabbit does not remove its change request on its own. If it is still requesting changes once all its threads are resolved, post a PR comment with exactly `@coderabbitai approve`; a review with no findings is already approved. After posting it, wait with `scripts/wait-for-pr.sh <n> approved`, confirm the merge gate with `scripts/wait-for-pr.sh <n> ready`, then merge.
8. Never request another full review: no `@coderabbitai review` or `@coderabbitai full review`. It does not re-review on push.

## Docs rules

Docs are written per [.claude/rules/documentation.md](.claude/rules/documentation.md), the portable rule, and [.claude/rules/documentation-this-repo.md](.claude/rules/documentation-this-repo.md), this repo's own additions. Read both before editing CLAUDE.md, README.md or anything under `docs/` or `seed/`.

Only the Quartermaster creates records: decisions, questions, backlog items and progress. Any other agent reports what it found or decided in its reply, and the Quartermaster records it, naming that agent's role. The exceptions are a Scout's design study and the design docs a Forgemaster writes or updates as part of its change. An agent that deals with the Commander directly is acting as the Quartermaster, whether or not it was started as one.

- Progress: the Quartermaster keeps `docs/PROGRESS.md` current, and removes an item in the PR that lands it.
- Ranks: every question and decision has a rank, R1 to R6, and is settled as the [chain of command](docs/design/0003-studies-and-decisions.md#the-chain-of-command) says ([docs/QUESTIONS.md](docs/QUESTIONS.md#ranks) summarizes it). R1 and R2 go to the Commander. The Quartermaster settles an R3, or an R4 whose date in the Commander's queue has passed, by suggesting a decision that a fresh Proofmaster attacks, and the decision stands only if the two agree within two rounds. An agent decides an R5 alone and reports it; the Quartermaster records it as a decision under that agent's role, such as `Forgemaster`, and tells the Commander it is theirs to change. Just do an R6.
- Questions: the Quartermaster logs open questions in `docs/QUESTIONS.md` instead of guessing, gives each a rank and a priority, and removes a question in the PR that answers it. Any other agent puts its question in its reply. Never answer an R1 or R2 question yourself, and an R3 or R4 only as the chain of command allows.
- Backlog: the Quartermaster logs defects and gaps that are found but not being fixed in `docs/BACKLOG.md`, and removes an item in the PR that fixes it. Any other agent reports them in its reply. Never log an undisclosed security vulnerability there: report it privately ([SECURITY.md](SECURITY.md)).
- Studies: work that spans more than one PR needs a design study in `docs/study/`, merged before that work begins and removed in the last PR of its series. Work that fits in one PR needs none.
- Same PR: update every doc a change affects in the same PR as the change. The squash merge lands them in one commit.
- Agent files: write each `agents/<role>.md` from the design docs and invent nothing. Change it in the same PR as the design doc it comes from. Keep it self-contained, because it must work in a project with no copy of these docs: no links to this repo's design docs and no decision IDs. Front matter holds only `name`, `description`, `model` (none for the Quartermaster) and, for the Forgemaster only, `experimental.cacheTtl: 1h`. Add no tool restrictions, hooks, permission modes or settings files. See [docs/design/0021-agent-files.md](docs/design/0021-agent-files.md).
- Installed copies: `.claude/agents/` holds the installed copies and is never edited by hand. After changing `agents/`, `seed/`, `.claude/rules/documentation.md` or anything in `.claude/war-table/`, commit the change, run `bin/war-table .` in this repo and commit what it writes, in the same PR (a new seed is also written into this repo's own `docs/` by that run, and is committed with it), so the copies and the record match, which `bin/war-table --check` verifies. Committing first keeps a `-dirty` mark out of the record.
- War party's guide: `.claude/war-table/README.md` is written from the design docs and the Priorities sections of `docs/QUESTIONS.md` and `docs/BACKLOG.md`, is self-contained in the same way as an agent file, and changes in the same PR as its source.
- Portable rule: `.claude/rules/documentation.md` is installed into other projects too, so it is self-contained in the same way as an agent file: `bin/war-table --check` fails when a file the installer owns links into `docs/design/`, links outside the installed files, or names an ID of this repo's records outside code.
- Decisions: check the standing decisions in `docs/DECISIONS.md` before changing what they cover, including the rationale for the Git and CodeRabbit rules above. The Quartermaster records each decision in that day's ledger and in the registry, and quotes the Commander verbatim. Never decide an R1 or R2 yourself, and an R3 or R4 only as the chain of command allows.

## Conventions

- Pin GitHub Actions to full commit SHAs with a `# vX.Y.Z` comment. Use least-privilege `permissions`.
- Code follows the [code conventions](.claude/rules/code-conventions/overview.md), which the `code-conventions` command installs from [github.com/stimothy/code-conventions](https://github.com/stimothy/code-conventions). Never edit the installed files. Where a convention and this file differ, this file governs. [Their guide](.claude/code-conventions/README.md) explains how to update them and how to depart from one.
- No placeholder tooling (`package.json` and the like) until needed.
- Report security issues through private vulnerability reporting ([SECURITY.md](SECURITY.md)), never public issues, PRs or discussions.
- The repo is public: never commit secrets, credentials or tokens.
- Put temp files outside the repo.
