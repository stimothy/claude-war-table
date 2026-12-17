# CLAUDE.md

Agent entry point. Read it fully before changing anything.
Humans start at [README.md](README.md); `AGENTS.md` only points here.

Project purpose: to come. Read `docs/design/` (index: [docs/design/README.md](docs/design/README.md)) to understand the system. Do not invent features or stacks.

## Commands

- Lint: `npx markdownlint-cli2` (`--fix`, then review the diff and fix the rest by hand). Every `.md` file must pass before a PR.
- Do not invent build or test commands. There are none.

## Git and PR rules

- Work on a branch and open a PR. Never push to `master` (a ruleset blocks it). Never force-push.
- Squash merge only. PR titles and commit messages use Conventional Commits (`feat:`, `fix:`, `docs:`, `chore:`, `ci:`).
- Required checks: `markdownlint` and `release-label`. The branch must be up to date with `master` (`gh pr update-branch`). Resolve all review threads.
- Exactly one release label per PR: `release:major` (breaking), `release:minor` (feature), `release:patch` (everything else). Set it with `gh pr edit <n> --add-label <label>`. Bot PRs are exempt and create no release.
- Releases are automatic on merge. Never create tags or releases by hand.
- Required approvals are 0, but CODEOWNERS (`* @stimothy`) needs the maintainer's approval on others' PRs. The maintainer's own PRs merge with `gh pr merge --squash --admin`.
- Merge only when acting for the maintainer, and only after the CodeRabbit process below.

## CodeRabbit process

CodeRabbit is on the free tier and rate-limited. For each PR:

1. Wait for its review.
2. If it posts a rate-limit or "Review limit reached" message, merge once checks are green and the branch is up to date.
3. Otherwise validate each comment critically. Fix the valid ones, commit and push.
4. Reply to every thread: the fix (with commit SHA) or why it was declined.
5. Resolve all CodeRabbit threads, post a PR comment with exactly `@coderabbitai approve` to clear its change request, then merge.
6. Never trigger a second round: no `@coderabbitai review` or `full review`. It does not re-review on push.

## Docs rules

- README.md is for humans and stays lean. For README.md and design docs alike: no run-on sentences or paragraphs, and work each change into the existing text where it belongs, not onto the end.
- CLAUDE.md stays agent-oriented and lean: dense, imperative, links over copies. AGENTS.md stays a pointer; never copy instructions into it.
- Design docs live in `docs/design/` and describe what the system is and how it works:
  - Design docs are for humans and agents alike: well-organized, well-written prose (proper sentences, logical headings, no run-ons, no agent-only shorthand).
  - Name files `NNNN-<kebab-title>.md` (4-digit id). A new doc takes the next unused id. One major topic per file.
  - Front matter has exactly: `id` (quoted 4-digit string), `title`, `description` (1-2 sentences), `createdAt`, `updatedAt` (UTC, `YYYY-MM-DDTHH:MM:SSZ`; get it with `date -u +%Y-%m-%dT%H:%M:%SZ`).
  - `createdAt` never changes. Set `updatedAt` to the current UTC time on every edit.
  - Past about 300 lines, split by subtopic: one keeps the original file and id, the others move to new files with the next ids, in order. Cross-link them.
  - Keep the table in `docs/design/README.md` (ID, Title, Description, Created, Updated) in sync with front matter in the same change.
- When behavior, commands or workflow change, update README.md, CLAUDE.md and design docs in the same PR (and CONTRIBUTING.md if affected).

## Conventions

- Pin GitHub Actions to full commit SHAs with a `# vX.Y.Z` comment. Use least-privilege `permissions`.
- No placeholder tooling (`package.json` and the like) until needed.
- Report security issues through private vulnerability reporting ([SECURITY.md](SECURITY.md)), never public issues, PRs or discussions.
- Put temp files outside the repo.
