---
id: "Q0003"
area: Installer
question: "What should the installer be written in: POSIX sh, Bash, Node.js or Python?"
rank: R3
priority: P3
raisedBy: Claude
createdAt: 2026-12-19T04:53:02Z
---

# The installer's language

## Context

The Commander settled in [D0026](../decisions/2026-12-19.md#d0026-installer-on-the-path-updated-by-re-running) that the installer is a command a person puts on their PATH and runs in any repository, but not what it is written in. The language shapes the whole installer, and the pull request that builds it, the fourth of the [study's split](../study/S0001-war-table-installer.md#changes), needs the answer.

## Details

What must be decided is the language of the command. It must run on macOS and Linux, and every person who installs the War Table would need whatever it requires. This repository also avoids placeholder tooling such as a `package.json` until it is needed, and has no build or test commands beyond `npx markdownlint-cli2`.

The rank is R3, because it shapes the installer but is settled by the Quartermaster's suggestion and a Proofmaster's attack. It becomes R1 if a runtime is chosen, because that is a new dependency. The priority is P3, because the answer is needed before the installer pull request starts, and the first pull requests of the series do not wait on it.

## Options

- **A: POSIX `sh` using only standard tools.** It uses `cp`, `mkdir`, `cmp`, `sed`, a SHA-256 tool and, optionally, `git` to read the version. It runs on macOS and Linux with nothing to install. The one portability detail is the hash tool: macOS has `shasum -a 256` and Linux has `sha256sum`, so the script picks whichever is present. It is harder to test.
- **B: Bash written to run on the Bash 3.2 that macOS ships.** It has the same prerequisites as A, but it must avoid newer Bash features anyway, and `sh` makes that limit explicit.
- **C: Node.js.** This repository already uses it through `npx` for linting, and it would give better structure and testing. But every person installing the War Table would then need it, and it adds a dependency, which is R1.
- **D: Python.** It has the same drawbacks as C.

The suggested decision is A. It runs on macOS and Linux with nothing to install, adds no dependency, and keeps to this repository's rule against placeholder tooling. Its weakness is that it is harder to test, which a `--check` mode and an end-to-end run by hand partly answer.
