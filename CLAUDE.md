# CLAUDE.md

Agent entry point for this repo. Read it fully before changing anything.
Humans start at [README.md](README.md). `AGENTS.md` only points here.

## Purpose and layout

- Project purpose: information to come. Do not invent features, stacks or build/test commands.
- Today the repo holds only Markdown docs, GitHub config and one CI workflow. There is no source code.

| Path | Purpose |
| --- | --- |
| `README.md` | Human entry point: what the repo is, setup, layout, development |
| `CLAUDE.md` | Agent entry point (this file) |
| `AGENTS.md` | Pointer to this file; no instructions of its own |
| `CONTRIBUTING.md` | Human contribution guide |
| `SECURITY.md` | Private vulnerability reporting policy |
| `CODE_OF_CONDUCT.md` | Contributor Covenant 2.1 |
| `.markdownlint-cli2.jsonc` | Markdown lint config (globs `**/*.md`; ignores `.claude/`, `.serena/`, `node_modules/`) |
| `.editorconfig`, `.gitattributes`, `.gitignore` | Editor, line-ending and ignore rules |
| `.github/CODEOWNERS` | `* @stimothy` |
| `.github/dependabot.yml` | Weekly updates for GitHub Actions |
| `.github/pull_request_template.md` | PR template; fill it in |
| `.github/ISSUE_TEMPLATE/` | Bug and feature forms; blank issues disabled |
| `.github/workflows/lint.yml` | `Lint` workflow, job `markdownlint`, PRs only |
| `.github/workflows/release-label.yml` | `Release label` workflow, job `release-label`; requires exactly one release label, bots exempt |
| `.github/workflows/release.yml` | `Release` workflow (runs on push to `master`, never checks out code); finds the merged PR and its labels, then creates the `vX.Y.Z` release |
| `.github/release.yml` | Categories for generated release notes |

## Commands

- Lint all Markdown: `npx markdownlint-cli2`
- Auto-fix: `npx markdownlint-cli2 --fix`, then review the diff and fix the rest by hand.
- Config: `.markdownlint-cli2.jsonc`.
- Every `.md` file must pass before you open a PR.
- There are no build or test commands. Do not invent any.

## Git and PR workflow (hard rules)

- Never push to `master`; a ruleset blocks it. Work on a branch and open a PR.
- Never force-push to shared branches.
- Squash merge only. The squash commit message is just the PR title.
- PR titles and commit messages use Conventional Commits: `feat:`, `fix:`, `docs:`, `chore:`, `ci:` and so on.
- The `markdownlint` check (workflow `Lint`) and the `release-label` check (workflow `Release label`) are required. Both run only on pull requests.
- Every PR needs exactly one release label: `release:major` for breaking changes, `release:minor` for features, `release:patch` for everything else, including docs, chore and ci work. Set it with `gh pr edit <n> --add-label <label>`.
- Bot PRs (Dependabot and the like) are exempt from the label and create no release.
- Releases are automatic on merge (workflow `Release`). Never create tags or releases by hand.
- The branch must be up to date with `master` before merging, for example `gh pr update-branch`.
- All review threads must be resolved.
- Required approvals are 0, but CODEOWNERS (`* @stimothy`) requires code-owner approval, so PRs from other contributors need the maintainer's approval. The maintainer's own PRs merge through admin bypass on PR merge: `gh pr merge --squash --admin`. Direct pushes stay impossible.
- Merge only when acting for the maintainer, and only after the CodeRabbit process below is complete.

## CodeRabbit review process

CodeRabbit runs on the free tier and is rate-limited. For each PR:

1. Wait for its review.
2. If it posts a rate-limit or "Review limit reached" message, merge once the required checks are green and the branch is up to date.
3. If it reviews, validate each comment critically; do not accept blindly. Fix the valid ones, commit and push.
4. Reply to every CodeRabbit thread: what was fixed (with the commit SHA) or why it was declined.
5. Resolve all CodeRabbit threads. Then post a PR comment with exactly `@coderabbitai approve` to clear its change request. Then merge.
6. Never trigger a second review round. Never post `@coderabbitai review` or `full review`. It does not re-review on push.

## Documentation rules

- README.md is for humans: what the repo is, setup, layout, development.
- Keep README prose well organized. No run-on sentences or paragraphs.
- When editing the README, work changes into the existing paragraphs and sentences. Do not append them at the end.
- When layout, commands or workflow change, update README.md and CLAUDE.md in the same PR. Update CONTRIBUTING.md too if it is affected.
- Keep CLAUDE.md agent-oriented: dense, imperative, no duplicated human prose. Link instead of copying.
- Keep AGENTS.md a pointer. Never copy instructions into it.

## Conventions

- `.editorconfig`: UTF-8, LF, 2-space indent, final newline.
- Pin GitHub Actions to full commit SHAs with a `# vX.Y.Z` comment. Dependabot updates them.
- Workflows use least-privilege `permissions`.
- Do not add placeholder tooling (`package.json` and the like) until the project needs it.
- Report security issues through private vulnerability reporting (see `SECURITY.md`). Never use public issues, PRs or discussions.
- Put temp files outside the repo.
