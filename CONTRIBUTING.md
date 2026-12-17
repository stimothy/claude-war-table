# Contributing

Thanks for your interest in contributing! This guide explains how to get involved.

By participating, you agree to abide by our [Code of Conduct](CODE_OF_CONDUCT.md).

## Reporting bugs

Open an issue using the **Bug report** template. Include clear steps to reproduce, what you expected, and what happened instead.

## Requesting features

Open an issue using the **Feature request** template. Describe the problem you want solved and any alternatives you considered.

## Security issues

Do not report vulnerabilities in public issues. See [SECURITY.md](SECURITY.md).

## Submitting changes

1. Fork the repository.
2. Create a branch from `master` with a descriptive name (for example `fix/short-description`).
3. Make your changes. For setup and development commands, see the [README](README.md#development).
4. Run `npx markdownlint-cli2` and fix any errors. Markdown must pass before you open a pull request, and CI enforces the same check on every pull request. Before merging, your branch must also be up to date with `master`.
5. Open a pull request against `master` using the pull request template.

Guidelines:

- Keep pull requests focused: one logical change per PR.
- Describe what changed and why, and link any related issue.
- Be responsive to review feedback.

## Review process

Pull requests are reviewed by the maintainer and by an automated reviewer ([CodeRabbit](https://coderabbit.ai)). Please address feedback from both where it applies.

## Documentation

The [README](README.md) is the entry point for humans. It explains what the repository is, how to set it up, how to find your way around it, and how to develop in it. This guide does not repeat that material, so keep setup and development details in the README.

When you write or change documentation:

- Write for humans. Keep the structure clear, and avoid run-on paragraphs and sentences.
- Work changes into the existing paragraphs and sentences instead of adding them to the end of the file.
- Keep the README and this guide from duplicating each other. Link instead.
