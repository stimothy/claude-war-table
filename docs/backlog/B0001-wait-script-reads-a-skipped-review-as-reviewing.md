---
id: "B0001"
area: Scripts
summary: "`scripts/wait-for-pr.sh <n> coderabbit` prints `reviewing` when CodeRabbit's first comment says the review was skipped, as it does on a pull request whose base is not `master`."
priority: C3
foundBy: Claude
createdAt: 2026-12-18T07:07:05Z
---

# Wait script reads a skipped review as reviewing

## Impact

An agent that follows the CodeRabbit process in [CLAUDE.md](../../CLAUDE.md) is told that a review is coming when none is.
It affects only a stacked pull request, whose base is another branch instead of `master`.
The agent may then wait for review threads that never appear. The workaround is to read CodeRabbit's comment, or to see that its check shows as skipped.

## Details

CodeRabbit does not review a pull request whose base is not the default branch. Its first comment on such a pull request is headed "Review skipped" and says that auto reviews are disabled on base branches other than the default branch.

The `coderabbit` mode of `scripts/wait-for-pr.sh` looks only for a rate-limit notice in CodeRabbit's comments. Any other comment makes it print `reviewing`.

To reproduce, open a pull request against a branch other than `master` and run `scripts/wait-for-pr.sh <n> coderabbit`. The expected output is a word that says the review was skipped. The actual output is `reviewing`.

This was found on pull request 21, which was stacked on pull request 20.
The CodeRabbit process in CLAUDE.md does not cover stacked pull requests either: it does not say whether CodeRabbit reviews one once its base changes to `master`, or what to do if it does not.

## Proposed fix

- Have the `coderabbit` mode recognize the "Review skipped" comment and print a third word, such as `skipped`, and document that word in the script's header and in CLAUDE.md.
- Add a step to the CodeRabbit process in CLAUDE.md for a stacked pull request, once it is known how CodeRabbit behaves when the base changes to `master`.
