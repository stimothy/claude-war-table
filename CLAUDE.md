# CLAUDE.md

Agent entry point. Read it fully before changing anything.
Humans start at [README.md](README.md); `AGENTS.md` only points here.

Project purpose: to come. Read [docs/README.md](docs/README.md) (the docs index) to orient yourself. Then read:

- [docs/design/](docs/design/README.md) to understand the system.
- [docs/PROGRESS.md](docs/PROGRESS.md) for where work stands.
- [docs/QUESTIONS.md](docs/QUESTIONS.md) for open questions.
- [docs/BACKLOG.md](docs/BACKLOG.md) for open defects and gaps.
- [docs/DECISIONS.md](docs/DECISIONS.md) for standing decisions.

Do not invent features or stacks.

## Commands

- Lint: `npx markdownlint-cli2` (`--fix`, then review the diff and fix the rest by hand). Every `.md` file must pass before a PR.
- Do not invent build or test commands. There are none.

## Git and PR rules

- Work on a branch and open a PR. Never push to `master` (a ruleset blocks it). Never force-push.
- Squash merge only. PR titles and commit messages use Conventional Commits (`feat:`, `fix:`, `docs:`, `chore:`, `ci:`).
- Required checks: `markdownlint` and `release-label`. The branch must be up to date with `master` (`gh pr update-branch`). Resolve all review threads.
- Exactly one release label per PR: `release:major` (breaking), `release:minor` (feature), `release:patch` (everything else). Set it with `gh pr edit <n> --add-label <label>`. Bot PRs are exempt and create no release.
- Releases are automatic on merge. Never create tags or releases by hand.
- Required approvals are 0, but CODEOWNERS (`* @stimothy`) needs the maintainer's approval on others' PRs. Merge with `gh pr merge <n> --squash`; never use `--admin`.
- Dependabot pull requests upgrade dependencies, which is P1. Merge them only on the maintainer's instruction.
- Merge only when acting for the maintainer, and only after the CodeRabbit process below.

## CodeRabbit process

CodeRabbit is on the free tier and rate-limited. For each PR:

1. Wait up to about 30 minutes for its review. If none arrives, treat it as rate-limited.
2. If it posts a rate-limit or "Review limit reached" message, merge once checks are green and the branch is up to date.
3. Otherwise validate each comment critically. Fix the valid ones, commit and push.
4. Reply to every thread: the fix (with commit SHA) or why it was declined.
5. Resolve all CodeRabbit threads. If CodeRabbit left threads or requested changes, post a PR comment with exactly `@coderabbitai approve` to clear its change request. Then merge.
6. Never trigger a second round: no `@coderabbitai review` or `full review`. It does not re-review on push.

## Docs rules

Docs are written per [.claude/rules/documentation.md](.claude/rules/documentation.md). Read it before editing CLAUDE.md, README.md or anything under `docs/`.

- Progress: keep `docs/PROGRESS.md` current, and remove an item in the PR that lands it.
- Questions: log open questions in `docs/QUESTIONS.md` instead of guessing, and remove a question in the PR that answers it. Never answer a P1 question yourself: it goes to the maintainer.
- Backlog: log defects and gaps you find but are not fixing in `docs/BACKLOG.md`, and remove an item in the PR that fixes it. Never log an undisclosed security vulnerability there: report it privately ([SECURITY.md](SECURITY.md)).
- Decisions: check the standing decisions in `docs/DECISIONS.md` before changing what they cover. Record each decision in that day's ledger and in the registry, and quote the maintainer verbatim. Never decide a P1 yourself.

## Conventions

- Pin GitHub Actions to full commit SHAs with a `# vX.Y.Z` comment. Use least-privilege `permissions`.
- No placeholder tooling (`package.json` and the like) until needed.
- Report security issues through private vulnerability reporting ([SECURITY.md](SECURITY.md)), never public issues, PRs or discussions.
- Put temp files outside the repo.
