---
id: "G0018"
area: Design
summary: The dependency rule does not say whether the tools a project's instructions name for its checks, such as `npx markdownlint-cli2` and `shellcheck` here, count as listed.
priority: C4
foundBy: Quartermaster
createdAt: 2026-12-19T09:26:56Z
---

# The dependency rule and the tools a project's checks use

## Impact

A strict reader of an agent's own file cannot tell whether running the lint that `CLAUDE.md` requires before every pull request is a decision of rank R1. The project's instructions plainly mean that it is approved. The effect is hesitation, and in the case of `npx` a newer version of the tool can slip in without anyone choosing it.

## Details

The whole-repository review found this.

`docs/design/0003-studies-and-decisions.md`, under Dependencies, says approved dependencies are "the packages listed in the project's dependency files", and "Anything else is R1 ...: a new package, a newer version, or a tool the project does not list." `agents/forgemaster.md` and the reviewers' files say the same.

This repository has no dependency file, because `CLAUDE.md` forbids placeholder tooling. Yet `CLAUDE.md` requires `npx markdownlint-cli2`, which downloads whatever version is current when none is cached, and asks for `shellcheck`. Decision D0042 approved `shellcheck`. Nothing says that tools the project's instructions name for its checks count as listed, and `npx` without a version lets a newer version in, which the rule on versions exists to prevent.

## Proposed fix

Add one sentence to `0003` under Dependencies: "Tools that the project's instructions name for its checks count as listed." The sentence is a decision of rank R3. Pinning the version, such as `npx markdownlint-cli2@<version>`, is a separate choice, and pinning or changing a tool's version is the Commander's (rank R1).
