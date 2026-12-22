# Contributing

Thanks for your interest in contributing! This guide explains how to get involved.

By participating, you agree to abide by our [Code of Conduct](CODE_OF_CONDUCT.md).

## Reporting bugs

Open an issue using the **Bug report** template. Include clear steps to reproduce, what you expected, and what happened instead. If the maintainer accepts the report, it is logged in the [backlog](docs/BACKLOG.md) as a defect, and the pull request that fixes it closes the issue.

## Requesting features

Open an issue using the **Feature request** template. Describe the problem you want solved and any alternatives you considered. If the maintainer accepts the request, it is logged in the [backlog](docs/BACKLOG.md) as a gap, and the pull request that fixes it closes the issue.

## Security issues

Do not report vulnerabilities in public issues. See [SECURITY.md](SECURITY.md).

## Submitting changes

1. Fork the repository.
2. Create a branch from `master` named `<type>/<short-kebab-summary>`, where the type is the [Conventional Commits](https://www.conventionalcommits.org/) type of your pull request title: `feat`, `fix`, `docs`, `chore` or `ci` (for example `fix/lint-command`).
3. Make your changes, and never commit secrets: this is a public repository. Update every doc that your change affects in the same pull request. Code follows the [code conventions](.claude/code-conventions/README.md) installed in `.claude/rules/code-conventions/`. For setup and development commands, see the [README](README.md#development).
4. Run `npx markdownlint-cli2` and fix any errors. Markdown must pass before you open a pull request, and CI enforces the same check on every pull request. After changing `agents/`, `seed/`, `.claude/rules/documentation.md` or anything in `.claude/war-table/`, commit the change, run `bin/war-table .` in the clone and commit what it writes, because `bin/war-table --check` compares this repository's own installed copy. If your change touches the installer, its test or any file it ships, also run `bin/war-table --check` and `scripts/test-war-table.sh`, which the `installer` check runs on every pull request too. CI also lints every shell script with `shellcheck` on every pull request, so if your change touches any shell script, also run `shellcheck bin/war-table scripts/*.sh` first, where `shellcheck` is installed. Before merging, your branch must also be up to date with `master`. Update it by rebasing onto `master` rather than merging `master` in, and push it with `git push --force-with-lease`, never plain `--force`.
5. Open a pull request against `master` using the pull request template. Give it a [Conventional Commits](https://www.conventionalcommits.org/) title, such as `fix: correct the lint command`. Pull requests are squash-merged, so the title becomes the commit message.
6. The maintainer sets the release label during review; see [Release labels](#release-labels).

Guidelines:

- Keep pull requests focused: one logical change per PR.
- Describe what changed and why, and link any related issue.
- Be responsive to review feedback.

## Release labels

Every merged pull request except a bot's publishes a semantic version release, and its label picks the bump. Each pull request needs exactly one of:

- `release:major`: a breaking change.
- `release:minor`: a new feature.
- `release:patch`: a fix or any other small change, including docs, chore and CI work.

Outside contributors cannot set labels, so the maintainer applies the label during review. The `release-label` check stays red until then, and a pull request cannot be merged without it. Bot pull requests such as Dependabot's are exempt.

## Review process

Pull requests are reviewed by the maintainer and by an automated reviewer ([CodeRabbit](https://coderabbit.ai)). Please address feedback from both where it applies. The maintainer approves pull requests from contributors once they judge them valid.

## Documentation

The [README](README.md) is the entry point for humans. It explains what the repository is, how to set it up, how to find your way around it, and how to develop in it. This guide does not repeat that material, so keep setup and development details in the README.
The [docs index](docs/README.md) lists all other documentation.

Anyone writing or changing documentation follows [.claude/rules/documentation.md](.claude/rules/documentation.md), together with this repository's own additions in [.claude/rules/documentation-this-repo.md](.claude/rules/documentation-this-repo.md).
