---
id: "S0001"
title: War Table installer
description: How a command on the Commander's PATH installs and updates the War Table in any project, what it writes there, what must become portable in this repo first, and how the work splits into pull requests.
createdAt: 2026-12-19T04:45:40Z
updatedAt: 2026-12-19T07:59:55Z
---

# War Table installer

## Request

The Commander wants an installer that puts the Claude War Table into other repositories and projects, so that any project can be worked on by the war party the way this repository defines it.
This repository holds the design documents, the agent files in `agents/` and the documentation system, which is the rule file `.claude/rules/documentation.md` and the `docs/` layout it defines. The installer carries the reusable parts of these into a target project.

The goal of this study is to set out what the installer is, exactly what it copies and seeds, what must change in this repository first so that those things are portable, how the work splits into small pull requests, and which decisions it needs.

### Already decided

The following are settled and are not reopened here.

- [D0023](../decisions/2026-12-19.md#d0023-installer-scope) sets the scope. The installer works at the project level only, never in the home directory or anywhere outside the target project. It copies the agent files into the project's `.claude` folder, and under that folder it also copies the information a project needs to set itself up with the documentation system and the information on the war party. It copies the documentation system and never this repository's records: no design document, decision, question, backlog item or study of this repository lands in a target. It may seed empty registries and indexes and an empty `0001-architecture.md`. The documentation rule is to be generalized so that it can be copied from project to project.
- [D0022](../decisions/2026-12-19.md#d0022-agent-files-by-instruction-only) keeps the agent files in `agents/` at the root of this repository and bounds every agent by instruction alone. The installer adds no tool restriction, permission mode, hook, guard script or setting that blocks anything.
- [D0024](../decisions/2026-12-19.md#d0024-self-contained-agent-files) makes every agent file self-contained: it never links to this repository's design documents or cites its decision IDs.
- [D0025](../decisions/2026-12-19.md#d0025-the-chain-of-command-applies-in-this-repo) and D0023 say that once the installer lands, the Commander starts work in this repository too by launching the Quartermaster with `claude --agent quartermaster`. So this repository must also be able to load its own agents.
- This repository adds no placeholder tooling, such as a `package.json`, until it is needed, and it has no build or test commands, only `npx markdownlint-cli2`.

While this study was being written, the Commander settled three more points:

> readme should be updated as well for the installer to tell the user how to add the installler to their path and how to install claude-war-table in any repo. installer can be ran multiple times so that if there are updates a repo can get updated to its latest by just running installer again.

This means:

1. The installer is a command that a person puts on their PATH and runs against any repository. Only forms that fit that are weighed below.
2. Running it again is how a project is updated. The installer is idempotent, and a re-run brings a project up to the version of the clone it runs from.
3. The root `README.md` of this repository gets a section that tells a person how to put the installer on their PATH and how to install the War Table into any repository, including that a re-run updates it. That section lands in the same pull request as the installer it describes.

## Current state

### What this repository holds

- **Agent files.** Nine files in `agents/`, one per role, each with front matter holding `name`, `description`, `model` where the role has a default, and `experimental.cacheTtl: 1h` for the Forgemaster only. They refer only to what every project has: "the project's documentation rules", "the project's own instructions", `docs/design/`, `docs/DECISIONS.md` and the other record paths, and "the default branch". None of them names `master`, CodeRabbit or this repository's design documents. They need no change to be portable, apart from the open items under [Open items this work depends on](#open-items-this-work-depends-on).
- **The documentation rule.** `.claude/rules/documentation.md`, 331 lines, with `paths` front matter covering `CLAUDE.md`, `AGENTS.md`, `README.md` and `docs/**`, so that it loads whenever an agent works on those files. It is written for this repository and is not yet portable, as [Generalizing the documentation rule](#generalizing-the-documentation-rule) lists.
- **The records.** `docs/` holds the docs index, 21 design documents with their index, the empty study index, progress, the questions log, the backlog and the decision registry with three daily ledgers. These are this repository's own and never leave it. Some of their framing text is system text, such as the Ranks and Priorities sections of `docs/QUESTIONS.md` and the Priorities section of `docs/BACKLOG.md`, mixed with text that is particular to this repository, such as the paragraph in Ranks saying that this repository's pull request workflow is already approved.
- **Scripts and checks.** `scripts/wait-for-pr.sh` is this repository's own CodeRabbit-aware poller and is not portable. Two workflows run on pull requests, `markdownlint` and `release-label`, and a release workflow tags `vX.Y.Z` on every labeled merge to `master`.
- **No installer.** `README.md` says under Getting started that there is no installer yet and that one is the next planned piece of work.

### Documents the work will make untrue

- [0001-architecture.md](../design/0001-architecture.md), under What is not defined here, says how the War Table is installed into a project is still open.
- [0019-models-effort-and-cache.md](../design/0019-models-effort-and-cache.md) says, near its end, that how the agent files are installed is not defined yet.
- [0020-documentation-system.md](../design/0020-documentation-system.md) says, at the end of What carries over and what is a project's own, that how the documentation system is set up in another project, including how the rule file gets there, is not defined.
- [0021-agent-files.md](../design/0021-agent-files.md) says under How each agent is run that the files in `agents/` "are not loaded when working on this repository itself", and its What is still open section describes the installer as unsettled.
- `README.md` says there is no installer, and its Getting started gives Node.js as the only prerequisite.
- `CLAUDE.md` says that Claude Code does not load the files in `agents/` automatically and that the installer is not built yet, which stops being true once the installer has run here.
- `docs/PROGRESS.md` lists the installer under In progress.
- The documentation rule itself, and every document that links to it, once it is split into a portable part and this repository's own part.

### What Claude Code does with these files

Every statement here was checked against the official documentation on the date of this study. Where the documentation is silent, the study says so.

- **Project agents** are Markdown files in the project's `.claude/agents/`. That folder is scanned recursively, and an agent's identity comes only from its `name` front matter, not from its file name or subfolder. Project agents take precedence over agents in `~/.claude/agents/` and over plugin agents of the same name. Claude Code watches the folder and picks up added or edited files within seconds, with no restart. If two files in the same folder declare the same name, only one loads. Source: [Subagents, Choose the subagent scope](https://code.claude.com/docs/en/sub-agents#choose-the-subagent-scope).
- **Running an agent as the main session** works with `claude --agent <name>`, or with `"agent": "<name>"` in `.claude/settings.json`, and the flag overrides the setting. Source: [Subagents](https://code.claude.com/docs/en/sub-agents).
- **What a subagent starts with**: its own prompt, the task message, every level of the CLAUDE.md hierarchy the main session loads, including project rules, and the git status. Source: [Subagents, What loads at startup](https://code.claude.com/docs/en/sub-agents#what-loads-at-startup).
- **Rules** are Markdown files in `.claude/rules/`, discovered recursively. A rule with no `paths` loads at session start. A rule with `paths` loads when Claude reads, writes or edits a matching file, and its patterns are relative to the folder that holds the `.claude` folder. `paths` is the only front matter key a rule reads. `.claude/rules/` supports symlinks, but a symlink whose target is outside the working directory is treated like an external import and needs approval. Source: [Memory, Organize rules with .claude/rules/](https://code.claude.com/docs/en/memory#organize-rules-with-claude/rules/).
- **CLAUDE.md and AGENTS.md.** A project's instructions live in `./CLAUDE.md` or `./.claude/CLAUDE.md`, and either can import other files with `@path`. Claude Code reads an `AGENTS.md` only when there is no `CLAUDE.md`, `.claude/CLAUDE.md` or `CLAUDE.local.md` in the working directory or above it, unless a `CLAUDE.md` imports it. So adding a `CLAUDE.md` to a project that relies on `AGENTS.md` silently stops Claude Code from reading that `AGENTS.md`. Source: [Memory, AGENTS.md](https://code.claude.com/docs/en/memory#agents-md).
- **Other folders under `.claude/`.** The [`.claude` directory reference](https://code.claude.com/docs/en/claude-directory) lists every file and folder Claude Code reads there: `settings.json`, `settings.local.json`, `rules/`, `skills/`, `commands/`, `output-styles/`, `agents/`, `workflows/` and `agent-memory/`. A folder of plain Markdown such as `.claude/war-table/` is not among them, so it should load nothing into any session. The page does not say outright that unknown folders are ignored, so this is inferred and not verified.
- **Plugins.** A plugin can ship agents, skills, commands, hooks and servers, but not rules, and a `CLAUDE.md` at a plugin's root is not loaded. Its agents are namespaced, such as `war-table:quartermaster`, though `claude --agent quartermaster` still finds a plugin agent by its bare name. Installed plugins are recorded and cached under `~/.claude/plugins`, even for a project-scope install, and a plugin kept in a project's `.claude/skills/` loads only after the workspace trust check. Sources: [Plugin manifest reference](https://code.claude.com/docs/en/plugins-reference) and [Plugin loading reference](https://code.claude.com/docs/en/plugins/loading).
- **Skills** live in `.claude/skills/<name>/SKILL.md`. Only their descriptions are in context until one is used. Source: [Skills](https://code.claude.com/docs/en/skills).
- **Not verified:** whether Claude Code follows a symlink in `.claude/agents/`, or a `.claude/agents` folder that is itself a symlink. The subagents page does not say, and only rules are documented as supporting symlinks.

## Approach

The installer is a small POSIX shell command kept in this repository, which a person puts on their PATH from a clone. Run in a project, it copies a fixed set of files that it owns into the project's `.claude` folder, seeds whatever parts of the `docs/` layout are missing, and records what it installed and from which version. Running it again updates the files it owns and leaves everything else alone.

The sections below take each part in turn.

### The form of the installer

The Commander's words narrow the form to a command on the PATH. Within that, the choices are the language, the name and arguments, and how it reaches the PATH.

**Language.** A POSIX `sh` script that uses only standard tools (`cp`, `mkdir`, `cmp`, `sed` and `git`) runs on macOS and Linux with nothing to install. macOS ships Bash 3.2, so a Bash script would have to avoid newer Bash features anyway, and `sh` makes that limit explicit. A Node.js or Python program would give better structure and testing, but it makes a runtime a prerequisite of installing the War Table. It would also add a dependency, which is R1, and it brings the placeholder tooling this repository avoids. Git is a prerequisite, not an option, because the installer only installs into the top level of a git work tree. File hashes come from `git hash-object --no-filters`, with both sides of every comparison computed in the same repository context, or the bytes are compared with `cmp` where both files are at hand. That avoids choosing between `shasum` and `sha256sum`, neither of which is POSIX, and avoids git's line-ending conversion changing a hash. As [D0030](../decisions/2026-12-19.md#d0030-installer-language) decides, the end-to-end run is also done under `dash`, because on macOS `/bin/sh` is Bash in POSIX mode and accepts constructs that a stricter shell rejects.

**Name, place and arguments.** The installer is the command `war-table`, kept in `bin/` in this repository, run as `war-table [--dry-run] [<project>]`, as [D0027](../decisions/2026-12-19.md#d0027-the-installer-command) decides. Keeping the command alone in `bin/` lets a person put that folder on their PATH without also exposing `scripts/wait-for-pr.sh`. The project argument defaults to the current directory, so the usual use is to `cd` into a repository and run `war-table`. Because that default makes it easy to run in the wrong place, the command refuses a directory that is not the top level of a git work tree, refuses `/` and the home directory, and prints what it will do before writing. `--dry-run` prints the plan and writes nothing. Requiring git also means every change the installer makes shows up in `git status` and can be reviewed or undone, and a project without git cannot follow the War Table's pull request process anyway.

**Reaching the PATH.** A person clones this repository once and either adds the clone's `bin/` folder to `PATH` in their shell profile, or links `bin/war-table` into a folder already on their PATH, such as `~/.local/bin`. That step is the person's own setup of their machine, which the README describes. The installer itself never writes there. Because the command may be reached through a link, it resolves its own real location to find the files it copies, without relying on `readlink -f`, which older macOS lacks.

**Updating, and what "latest" means.** The installer installs the version of the clone it runs from. To get the latest, a person updates the clone with `git pull` on `master` and runs `war-table` again in each project. Every labeled merge to `master` publishes a release, so the tip of `master` is the latest. A person who wants a fixed version checks out a release tag in the clone instead. [D0037](../decisions/2026-12-19.md#d0037-updating-and-the-version-an-install-records) decides all of this, and also what an install records about the version, as [Versioning](#versioning) describes.

**Testing.** This repository has no test tooling. The command can still check itself: a `--check` mode, run in this repository, verifies that every file the installer ships is self-contained, meaning it has no link into `docs/design/`, no `../` link out of the installed set and no decision or question ID. It does not run the linter, because the required `markdownlint` check already lints the seeds and owned files with every other Markdown file. An end-to-end run, installing into an empty temporary git repository, re-running, and confirming the second run changes nothing, can be done by hand in each pull request, and also under `dash`. The Commander decided on a new workflow job that runs both, not required for merging at first, with `shellcheck` run on every shell script as a job of its own in the Lint workflow, also not required, as [D0042](../decisions/2026-12-19.md#d0042-checks-for-the-installer-and-the-shell-scripts) records. It replaced [D0028](../decisions/2026-12-19.md#d0028-a-check-for-the-installer), which put `shellcheck` in the installer's job.

**Alternatives set aside.**

- **A Claude Code plugin.** A plugin cannot ship rules or project instructions, so the documentation rule and the war party's information would still need another route. Its install record and cache live under `~/.claude/plugins`, which is outside the project and against D0023. Its agents are namespaced, which every agent file's instructions would have to account for.
- **A skill or slash command that an agent follows.** It would need to live somewhere before the War Table is installed, which means the home directory, and an agent writing into another project is work outside its project. Its result would also vary from run to run.
- **A documented manual copy.** It needs no code, but it records no version and no ownership, so a re-run cannot tell what it may overwrite, and that is the update path the Commander asked for.

### What lands in a target project

The list below gives every file, its path in the target, where it comes from in this repository and how it is written. "Owned" means the installer updates it on every re-run. "Seeded" means it is written only when its path is missing and is not on the record's list of handled seed paths, and it is the project's own from then on. Paths follow the layout decided in [D0031](../decisions/2026-12-19.md#d0031-installed-layout).

| Target path | Source in this repository | How it is written |
| --- | --- | --- |
| `.claude/agents/quartermaster.md`, `scout.md`, `forgemaster.md`, `journeyman.md`, `apprentice.md`, `proofmaster.md`, `raider.md`, `assayer.md`, `recruit.md` | `agents/*.md` | Owned, copied as is. |
| `.claude/rules/documentation.md` | `.claude/rules/documentation.md`, once generalized | Owned, copied as is. |
| `.claude/war-table/README.md`, and any further files of the war party's information | `.claude/war-table/` | Owned, copied as is. |
| `.claude/war-table/installed.txt` | Generated | Owned. It records the version, the list of owned files with their hashes and the seed paths the installer has handled, as [Versioning](#versioning) and [Existing files and re-runs](#existing-files-and-re-runs) describe. |
| `docs/README.md` | `seed/docs/README.md` | Seeded. The docs index, listing each folder and record and pointing to `.claude/rules/documentation.md`. |
| `docs/design/README.md` | `seed/docs/design/README.md` | Seeded, with one row for `0001` whose timestamps are filled in at install time. |
| `docs/design/0001-architecture.md` | `seed/docs/design/0001-architecture.md` | Seeded and generated: front matter with `id`, `title`, a short `description` and both timestamps set to the install time, then the H1 and one sentence saying that this document describes the project's architecture and is to be written. |
| `docs/study/README.md` | `seed/docs/study/README.md` | Seeded, with an empty table. |
| `docs/PROGRESS.md` | `seed/docs/PROGRESS.md` | Seeded, with the four sections each saying "Nothing right now." |
| `docs/QUESTIONS.md` and `docs/questions/.gitkeep` | `seed/docs/` | Seeded, with an empty table. |
| `docs/BACKLOG.md` and `docs/backlog/.gitkeep` | `seed/docs/` | Seeded, with empty Defects and Gaps tables. |
| `docs/DECISIONS.md` | `seed/docs/DECISIONS.md` | Seeded, with an empty table. |
| `docs/decisions/README.md` | `seed/docs/decisions/README.md` | Seeded, with an empty table. |
| `CLAUDE.md`, and `AGENTS.md` | `seed/claude-entry-point.md` and `seed/agents-entry-point.md` | Seeded only when the project has no entry point at all, as [D0034](../decisions/2026-12-19.md#d0034-entry-points-in-a-target) decides, and otherwise not written. The `CLAUDE.md` points to `docs/README.md` and the guide, and the `AGENTS.md` is a one-line pointer to it. |

Two design points follow from re-runs being the update path.

- **System text lives only in owned files.** A seeded file stops being updated the moment it is written, so any text in it that describes the War Table would go stale in every project. In this repository, `docs/QUESTIONS.md` carries the full Ranks and Priorities sections and `docs/BACKLOG.md` the Priorities table. In a seed, each of these becomes one sentence that links to the owned rule or to `.claude/war-table/README.md`, where the text is kept current.
- **The seeds live in `seed/`, not under `docs/`.** They are templates, not this repository's records, so they sit in their own folder, where no agent mistakes them for records. They are Markdown, so `npx markdownlint-cli2` checks them like any other file. Placeholders for install-time values, such as the timestamps, are replaced by the installer. The templates of the two entry points are named `seed/claude-entry-point.md` and `seed/agents-entry-point.md`, not `CLAUDE.md` and `AGENTS.md`, because Claude Code would load a `seed/CLAUDE.md` as instructions for this repository whenever an agent reads a file in `seed/`.

Nothing else is written. In particular the installer writes no `.claude/settings.json`, no hook and no permission rule, as D0022 requires, and it copies nothing from `docs/` of this repository, `scripts/` or `.github/`.

### The war party's information

The process, the Commander's role, the chain of command and the records are what a target project's people and agents need to know, but they live in this repository's design documents, which D0023 keeps out of targets.

As [D0032](../decisions/2026-12-19.md#d0032-the-war-partys-guide) decides, the war party's information is one short, self-contained guide in `.claude/war-table/README.md`, written from the design documents in the same way as the agent files. It is kept as short as it can be, because every line is hand-derived and kept true only by review. It covers what the War Table is; the Commander and what only they decide; the roster and who starts whom; the chain of command with ranks R1 to R6, what "hard to undo" means, and priorities P1 to P4; the four stages of the process; the finding scale F1 to F4 and the backlog priorities C1 to C4; the records and the documentation rule; how to start, with `claude --agent quartermaster`; how to set the `agent` setting for a person who wants every session to be a Quartermaster; what the installer put in the project and how to update it; how a lost install record behaves, which is that the project's deleted seeds come back once; and how to remove the installed files by hand, using the list in the record.

- **Its source of truth** is the copy in this repository, `.claude/war-table/`, which is also the path it is installed to. It is a derived document, like the agent files: the design documents stay the source, and it adds nothing of its own. Its sources are the design documents and the Priorities sections of `docs/QUESTIONS.md` and `docs/BACKLOG.md`, which hold the scales P1 to P4 and C1 to C4.
- **It avoids drift** by the same rule as the agent files. A change to a design document, or to one of those Priorities sections, that changes what the guide says updates the guide in the same pull request, and the Proofmaster checks it in review. [0021-agent-files.md](../design/0021-agent-files.md#kept-in-step) says so in the pull request that adds the guide, and this repository's own documentation rule says so in the pull request that creates that rule.
- **It avoids linking back** to this repository's records by the rule D0024 sets for agent files: it links only to files every installed project has, which are the other owned files, the documentation rule and the project's own `docs/`. The installer's `--check` mode enforces this mechanically for every owned file, which is the encoding [a failure becomes a rule](../design/0002-process.md#failure-to-rule) prefers to a written rule. It covers links and not meaning.
- **It is not loaded into context.** The agent files already carry what each agent needs, so the guide is for people and for an agent that chooses to read it. Kept outside `rules/`, it costs nothing until it is opened. The owned documentation rule and the seeded docs index link to it.

The alternatives were to copy the design documents themselves into the target, which D0023 rules out; to make the guide a rule with no `paths`, which would put several hundred lines into every session of every project; or to make it a skill, which loads only on demand but turns reference reading into a command and adds a format with its own front matter for no gain.

### Generalizing the documentation rule

Reading `.claude/rules/documentation.md` in full, these parts are particular to this repository or assume its host:

- the link to [0020-documentation-system.md](../design/0020-documentation-system.md) for the design and reasons behind the rules (line 11);
- `CONTRIBUTING.md` in the list of documents kept in sync (line 33), which a target may not have;
- the sentence that the agent files in `agents/` are written from the design documents (line 34);
- "Pull requests are squash merged, so the change and its docs land together in one commit on `master`" (line 35), which assumes this repository's merge method and branch name;
- "which GitHub renders natively" for Mermaid (line 49), which assumes GitHub and stays in the portable rule under its one stated assumption;
- the links to this repository's chain of command in `docs/design/0003-studies-and-decisions.md` (lines 57 and 209) and to the Scout's design document (line 155);
- "merged to `master`" (lines 159 and 187);
- "the GitHub login for any other person" (lines 211, 258 and 310), and the backlog lifecycle that has bug reports arrive as GitHub issues (lines 266 and 275), which assume GitHub and stay in the portable rule for the same reason;
- the note that entries D0001 to D0007 keep longer Decision lines (line 309);
- the note that `.markdownlint-cli2.jsonc` sets MD024 to `siblings_only` (line 324);
- the one exception to the append-only ledgers, [D0010](../decisions/2026-12-18.md#d0010-the-commander) (line 328);
- the links to the Ranks and Priorities sections of `docs/QUESTIONS.md` and `docs/BACKLOG.md` (lines 57, 210 and 257), which hold system text in this repository but, under this approach, only a pointer in a seed;
- the Entry points section, which says that `AGENTS.md` stays a pointer to `CLAUDE.md`, which does not hold for a project whose instructions live in `AGENTS.md`;
- "because the generated release notes record landed work" in the Progress lifecycle, which assumes this repository's release process.

The study suggests splitting the file in two.

- **The portable rule** stays at `.claude/rules/documentation.md`, in this repository and in every target. It says "the default branch" instead of `master`, keeps the principle that a change and its documents land in the same pull request without naming a merge method, states GitHub as its one assumption about the repository host, as [D0041](../decisions/2026-12-19.md#d0041-what-the-portable-rule-assumes-and-how-the-entry-points-refer-to-each-other) decides, says in its Entry points section that one of `CLAUDE.md` and `AGENTS.md` holds the project's instructions, that an `AGENTS.md` beside a `CLAUDE.md` that holds them points to it, and that a `CLAUDE.md` beside an `AGENTS.md` that holds them imports it, and links the chain of command, the priorities and the system's reasons to `.claude/war-table/README.md`. Its `paths` front matter names only paths every project has, and gains `.claude/CLAUDE.md`, as D0041 decides.
- **This repository's own additions** move to a second rule, `.claude/rules/documentation-this-repo.md`, with the same `paths` plus `seed/**`. It holds the squash merge on `master`, `CONTRIBUTING.md`, the agent files and the war party's guide being written from the design documents, how this repository narrows the Entry points rule so that `CLAUDE.md` holds the instructions and `AGENTS.md` only points to it, the rules for seeds, including the install-time placeholder, the markdownlint setting, the D0001 to D0007 note and the D0010 and D0039 exceptions, the sentence about the generated release notes, and the link to 0020 for the reasons behind the rules.

Keeping the portable rule's path unchanged matters because the append-only ledgers link to `.claude/rules/documentation.md`, and those links can never be edited. It also means the portable rule in this repository is the installed copy, so there is only one.

The alternative, installing the rule under a subfolder such as `.claude/rules/war-table/` to avoid clashing with a target's own `documentation.md`, would break every ledger link here or leave this repository with two copies, unless this repository's own additions stayed at the old path to keep the links working. [D0031](../decisions/2026-12-19.md#d0031-installed-layout) kept the plain paths as the simpler layout, since a clash in a target is uncommon. A clash in a target is handled like any other file the installer does not own, by asking. If the person keeps the project's own `.claude/rules/documentation.md`, the install is incomplete, because the agents and the seeds point to the rule, and the installer says so prominently. The same statement in [0020-documentation-system.md](../design/0020-documentation-system.md) about `AGENTS.md` changes with the rule.

### The target's entry points

Editing a file a project already owns is the sensitive case, and the installer never edits an existing `CLAUDE.md`, `AGENTS.md` or `README.md`.

- **`CLAUDE.md` and `AGENTS.md`.** As [D0034](../decisions/2026-12-19.md#d0034-entry-points-in-a-target) decides, a project counts as having an entry point when it has a `CLAUDE.md` at the root, a `.claude/CLAUDE.md`, or an `AGENTS.md` anywhere in the repository, whether tracked or only on disk and not ignored. Only when it has none of those, the installer seeds a root `CLAUDE.md`, which points to `docs/README.md` and to `.claude/war-table/README.md`, says how to start the Quartermaster, and tells agents not to invent build or test commands, and a root `AGENTS.md` that is a one-line pointer to it. In every other case it writes no entry point and prints the lines it suggests the person add to their own. An existing `AGENTS.md` counts as the project's entry point. The installer generates no `@AGENTS.md` import, because once a `CLAUDE.md` exists in the working directory or above it, Claude Code reads the `CLAUDE.md` files only, so every nested `AGENTS.md` and `.claude/AGENTS.md` would silently stop loading. The two are seeded together or not at all, and the installer decides this once: on its first run in a project, both paths go on the record's handled list, whether or not it seeded them. So an entry point is never seeded twice, and a project that removes its own entry point later does not get a lone pointer to a file that is gone. The diagram after this list shows the decision.
- **`README.md`.** Never touched. The installer prints a suggested pointer for the person to add.
- **`.claude/settings.json`.** Never written. The `agent` setting would make every session in the project a Quartermaster, which is a choice for the Commander, and [0021-agent-files.md](../design/0021-agent-files.md#bounded-by-instruction-alone) says there are no settings files beside the agents. The guide tells the person how to set it if they want it.

```mermaid
flowchart TD
    first{"Installer: are the two entry-point paths on the handled list?"}
    has{"Installer: does the project have any entry point?"}
    seed["Installer: writes CLAUDE.md and AGENTS.md"]
    suggest["Installer: writes neither and prints the lines it suggests"]
    mark["Installer: adds both paths to the handled list"]
    done["Installer: writes nothing"]
    first -->|"yes"| done
    first -->|"no"| has
    has -->|"no"| seed
    has -->|"yes"| suggest
    seed --> mark
    suggest --> mark
```

The alternative of appending a marked block to an existing `CLAUDE.md`, which a re-run could then update, was weighed and set aside. It keeps the pointer current, but it edits a file the project owns on every run, and a project's `CLAUDE.md` is exactly where its people least expect a tool to write.

### Existing files and re-runs

Because re-running is the update path, the installer must tell the files it owns from everything else, and must never lose a person's work. It does this with a record, `.claude/war-table/installed.txt`, written at the end of every run. As [D0035](../decisions/2026-12-19.md#d0035-how-re-runs-treat-files) decides, the record names the version installed, lists each owned file with the hash of the content the installer wrote, and lists the seed paths the installer has handled. The hashes come from `git hash-object --no-filters`.

On each run, the installer decides for each owned file and each seed as the following diagram shows. The two entry points are seeds with one more condition, which [The target's entry points](#the-targets-entry-points) shows. A file is "as installed" when its current hash matches the one in the record.

```mermaid
flowchart TD
    start(["Installer: takes the next file this version ships"])
    kind{"Installer: is it an owned file or a seed?"}
    handled{"Installer: is the seed path on the handled list?"}
    seedexists{"Installer: does the target have the file?"}
    seedwrite["Installer: writes the seed and adds its path to the handled list"]
    seedfound["Installer: keeps the file and adds its path to the handled list"]
    skip["Installer: does nothing"]
    exists{"Installer: does the target have the file?"}
    same{"Installer: is it byte-identical to what it would write?"}
    owned{"Installer: does its hash match the record?"}
    write["Installer: writes it and records its hash"]
    adopt["Installer: adopts it into the record"]
    leave["Installer: keeps it and reports it"]
    ask{"Person: overwrite it?"}
    start --> kind
    kind -->|"seed"| handled
    handled -->|"yes"| skip
    handled -->|"no"| seedexists
    seedexists -->|"no"| seedwrite
    seedexists -->|"yes"| seedfound
    kind -->|"owned"| exists
    exists -->|"no"| write
    exists -->|"yes"| same
    same -->|"yes"| adopt
    same -->|"no"| owned
    owned -->|"yes"| write
    owned -->|"no: edited locally, or never installed"| ask
    ask -->|"yes"| write
    ask -->|"no, or no terminal to ask on"| leave
```

- **Owned files** are overwritten on a re-run when they are as installed. Identical content is not rewritten. The record holds no time of the run and is rewritten only when its content differs, so a run that changes nothing leaves `git status` clean.
- **An existing file that is byte-identical to what would be written** is adopted into the record without asking, whether it is missing from the record or recorded with an older hash. This is what the first run on this repository needs.
- **An owned file the project edited** is not overwritten silently. The installer asks, and keeps the local copy when the answer is no or when it is not running in a terminal, such as when an agent runs it. It reports every file it kept, so the person can compare it with the new version. The record keeps the old hash for a kept file, so the next run asks again.
- **A file that exists but was never installed**, such as a project's own `.claude/agents/scout.md` or `.claude/rules/documentation.md`, is treated the same way: the installer asks, and keeps it by default. With no terminal to ask on, it is kept. It also reads the `name` of every other file in `.claude/agents/` and warns when one declares the same name as a War Table agent, because Claude Code would load only one of them.
- **A file a newer version no longer ships** is in the old record but not in the new list. It is deleted only if it is as installed, and kept and reported if it was edited.
- **Seeds** are written only when their path is missing and is not on the record's list of handled seed paths. A path goes on that list when the installer writes the seed or finds a file already there, and the two entry-point paths go on it on the first run either way. The list is never used for deletion, and a seed is never recorded as owned or changed by a later run. So a seed the project deleted, renamed or retired does not come back, which matters for a retired `0001-architecture.md` that would return with a duplicate ID, or a removed `.gitkeep` that would dirty `git status` on every run. A seed that is new in a later version still arrives in existing projects on their next run. If the record is lost, deleted seeds come back once, which cannot be avoided.
- **A project that already keeps records in another form**, such as a `docs/adr/` decision log or a `CHANGELOG.md`, is not detected beyond the file names the installer writes. The installer seeds only the files that are missing and not handled, and lists the `docs/` files it found already there. Reconciling the two is the Quartermaster's job in the project, and the agent files already tell it to ask the Commander before changing a record that clashes.

The record is also the safety boundary for deletions, so the installer validates it before trusting it: every path in it must be relative and must contain no `..`, and every owned path, which is the only kind the installer ever deletes, must lie under `.claude/`. A record that fails is not used, and the run stops with an error.

**Uninstall** would follow from the record: delete each owned file that is as installed, ask about each edited one, and leave the seeds and entry points, which belong to the project. It is not in this series, as [D0038](../decisions/2026-12-19.md#d0038-uninstall-is-left-out-of-the-installer-series) decides, and gap [G0004](../backlog/G0004-installer-has-no-uninstall.md) records it. Until then the guide describes removing the owned files by hand.

### Versioning

Every install records its version, in the first lines of `.claude/war-table/installed.txt`: the release tag of the clone from `git describe --tags`, the full commit, and a `-dirty` mark when the clone has uncommitted changes. A clone that is not a git checkout records `unknown`. The record holds no time of the run, because that would make every run change the file, against the rule that a run which changes nothing leaves `git status` clean. [D0037](../decisions/2026-12-19.md#d0037-updating-and-the-version-an-install-records) and [D0035](../decisions/2026-12-19.md#d0035-how-re-runs-treat-files) decide this. The record is committed in the target with everything else, so anyone in the project can see which version of the War Table it runs, and a pull request that updates it shows the version change in its diff.

The alternatives were to record nothing, which leaves a project unable to tell whether it is out of date, or to put a version line into every owned file, which changes every file on every release and buries the real changes.

### How this repository consumes it

This repository must load its own agents from `.claude/agents/` once the Quartermaster runs here, without two copies of each agent file that drift apart. The documentation rule and the war party's guide already live at the paths they are installed to, so only the agent files are in question, because D0022 keeps their source in `agents/`.

- **Run the installer on this repository itself.** The nine agent files are copied into `.claude/agents/` and committed, the rule and the guide are found identical to their sources and adopted into the record, and no seed is written, because a file already exists at every seed path, including `docs/questions/.gitkeep` and `docs/backlog/.gitkeep`, so each path only goes on the handled list. There are two copies of each agent file, but `war-table --check` fails when they differ, so the drift is caught mechanically, and every change to an agent file is followed by a re-run in the same pull request. It also uses the installer on a real project at every change, which is its best test. This is the option [D0036](../decisions/2026-12-19.md#d0036-this-repo-installs-the-war-table-on-itself) chose. This repository's own record sits in the guide's source folder and is never shipped to a target, and `--check` ignores the record's version lines, because the recorded commit here is always one that the squash merge replaces. The workflow job that [D0042](../decisions/2026-12-19.md#d0042-checks-for-the-installer-and-the-shell-scripts) sets runs `--check` on every pull request.
- **Make `.claude/agents` a symlink to `../agents`.** There is one copy and nothing to keep in step. But Claude Code documents symlinks only for rules, so this depends on undocumented behavior, and a symlink checked out on Windows without symlink support becomes a plain text file.
- **Move the source to `.claude/agents/`.** There is one copy and loading is documented. But it changes where D0022 put the agent files, and the Commander chose that location, so the choice is the Commander's to make.

### Open items this work depends on

- **The study threshold, settled.** [D0029](../decisions/2026-12-19.md#d0029-study-threshold-in-the-design-docs) states in the design documents and in `agents/quartermaster.md` that work fitting in one pull request needs no study. The design documents and the agent file are updated in the same pull request as that decision, which is the one that carries this study's decisions, so pull requests 1 and 2 of the split no longer need to carry anything for it. The rule, the guide and the agent file agree before the first install.
- **[G0001](../backlog/G0001-scout-research-outside-the-boundary.md), Scout research outside the boundary.** The installer does not depend on it. But every project installed before it is fixed gets a Scout whose instructions contradict the shared boundary on web research, and each of them only receives the fix on its next re-run. Fixing it before the first install into another project is better, and it is small.
- **[G0002](../backlog/G0002-recruit-brief-files-and-readme.md), the Recruit's reading rules.** No dependency. The agent file already applies the intended reading.
- **[G0003](../backlog/G0003-undefined-mechanisms-for-running-agents.md), mechanisms for running agents.** The installer does not depend on it, but the gap says some of its mechanisms "may be best settled together with the installer". Under this approach the installer ships no scripts: `scripts/wait-for-pr.sh` is this repository's own and CodeRabbit-specific, and job folders outside the repository cannot be created by an installer bound to the project. When G0003 is settled, any file it adds, such as a portable wait script, joins the owned list and reaches every project on its next re-run. The record and the owned list are designed so that this needs no change to the installer's logic, but adding a script to every project widens D0023's scope and is the Commander's call.

### Safety

The installer writes into other projects on the Commander's machine, so it holds to these limits, and the Raider reviews the installer pull requests against them.

- **It writes only inside the target.** It resolves the target to a physical path, requires it to be the top level of a git work tree, and refuses `/` and the home directory. Before writing each file, it checks that the file's folder resolves inside the target and that neither the file nor any folder on its path is a symlink that leads out of it. [D0043](../decisions/2026-12-19.md#d0043-the-installer-refuses-a-link-at-the-war-tables-own-folders) later narrowed this: the installer also stops when one of the War Table's own folders is a symlink, wherever it leads.
- **It writes only a fixed list of files**, which the command itself defines, and the seeds. Nothing in the target decides what is written.
- **It never overwrites a file it did not install, or that was edited since, without asking**, and with no terminal to ask on, it keeps the file. A file that is byte-identical to what it would write is adopted without asking, because nothing is lost.
- **It never edits an entry point.** It never edits an existing `CLAUDE.md`, `AGENTS.md` or `README.md`, and it seeds the first two only in a project that has no entry point at all.
- **It deletes only owned files that are as installed**, listed in a record whose paths it has validated. [D0044](../decisions/2026-12-19.md#d0044-the-installer-deletes-only-files-git-tracks) later added the condition that git tracks the file, so that anything the installer deletes without asking can be restored from git.
- **It runs nothing downloaded and nothing from the target.** It makes no network request, sources no file, and treats every file in the target as data. It runs only from a local clone, and the person chooses which version that clone holds.
- **It contains no secrets**, and it writes none.
- **It adds no restriction**: no hook, permission rule, permission mode or settings file, as D0022 requires.

Running the installer against another project is also work outside this project, which is R1. The Quartermaster of this repository never runs it on another project unless the Commander asks, and the README addresses the person running it, not an agent.

## Changes

The work splits into five pull requests. The first three touch different files and can be built at the same time, because [D0031](../decisions/2026-12-19.md#d0031-installed-layout) has fixed the paths. The fourth needs all three, and the fifth needs the fourth.

```mermaid
flowchart LR
    guide["1: the war party's guide"]
    rule["2: the generalized rule"]
    seeds["3: the seeds"]
    installer["4: the installer and README"]
    self["5: this repository loads its agents"]
    guide --> installer
    rule --> installer
    seeds --> installer
    installer --> self
```

1. **The war party's guide** (`docs/war-party-guide`, `release:patch`). Adds `.claude/war-table/README.md`, written from the design documents, with everything except what it says about the installer, which has no design document until pull request 4. Updates [0021-agent-files.md](../design/0021-agent-files.md) to describe the guide as a derived document kept in step with the design documents, like the agent files.
2. **The generalized rule** (`docs/generalize-documentation-rule`, `release:patch`). Makes `.claude/rules/documentation.md` portable and moves this repository's additions into `.claude/rules/documentation-this-repo.md`. Adds there the rule that the guide is kept in step with the design documents. Gives this repository's own rule `seed/**` in its `paths`, with a sentence telling the agent to read the portable rule too, because a seed follows it for the file it becomes. The portable rule's own `paths` name only paths every project has, and gain `.claude/CLAUDE.md`. Leaves this repository's `docs/QUESTIONS.md` and `docs/BACKLOG.md` as they are, as D0041 decides, and has the keep-in-step rule name their Priorities sections as sources of the guide. States the Entry points wording of D0041 in the rule and in [0020-documentation-system.md](../design/0020-documentation-system.md). Updates [0020-documentation-system.md](../design/0020-documentation-system.md), [0007-records.md](../design/0007-records.md) where it names the rule file, `CLAUDE.md` where it points to the rule, and the docs index. The guide's own path is fixed by D0031, so this pull request can link to it before it lands.
3. **The seeds** (`docs/add-installer-seeds`, `release:patch`). Adds `seed/docs/` with every seeded file, and the two entry-point templates, `seed/claude-entry-point.md` and `seed/agents-entry-point.md`. The templates follow D0034, and no seed imports an `AGENTS.md`. Touches no existing file.
4. **The installer** (`feat/war-table-installer`, `release:minor`). Adds `bin/war-table` with install, re-run, `--dry-run` and `--check`, the record and the safety limits. It implements D0034 for the entry points and D0035 for the re-runs and the record, writes the version as D0037 decides, and adds no uninstall, as D0038 decides. It installs `.claude/rules/documentation.md` as the only rule file and never installs or touches a file whose name matches `documentation-*.md`, as [D0040](../decisions/2026-12-19.md#d0040-a-projects-own-documentation-rule) decides. Adds a new design document, `docs/design/0022-installer.md`, with its row in the design index, describing how the War Table is installed and updated. Adds to the guide, written from that document, what the guide says about the installer: what it put in the project, how to update, how a lost record behaves and how to remove the installed files by hand. Updates the documents it makes untrue: [0001-architecture.md](../design/0001-architecture.md) under What is not defined here, [0019-models-effort-and-cache.md](../design/0019-models-effort-and-cache.md), [0020-documentation-system.md](../design/0020-documentation-system.md) at the end of What carries over, and [0021-agent-files.md](../design/0021-agent-files.md) under What is still open. In `README.md`, it replaces the two sentences of Getting started that say there is no installer with a section on installing the War Table: cloning this repository, putting `bin/` on the PATH, running `war-table` in any repository, re-running it after `git pull` to update, what it writes and never touches, and starting the Quartermaster. Node.js moves to the Development section, as the prerequisite for linting only. `CLAUDE.md` gets the `war-table --check` command under Commands. It also adds the workflow job that [D0042](../decisions/2026-12-19.md#d0042-checks-for-the-installer-and-the-shell-scripts) sets, which runs the `--check` mode and a test install and re-run in a temporary repository, and the `shellcheck` job in the Lint workflow, and neither is a required check. The test install covers an empty repository and one whose only entry point is a nested `AGENTS.md`. The comparison of `agents/` with `.claude/agents/` in `--check` runs only once this repository's install record exists, which pull request 5 adds, so the job passes before the copies exist. If the script grows large, it can be split into a first pull request for a fresh install with its README section, and a second for re-runs, removed files and the record's validation, which adds the updating text to the README.
5. **This repository loads its agents** (`chore/install-war-table-here`, `release:patch`). Runs the installer on this repository and commits `.claude/agents/` and the record, as D0036 decides. Updates [0021-agent-files.md](../design/0021-agent-files.md), which says the agent files are not loaded here, and the sentences in `CLAUDE.md` that say Claude Code does not load the files in `agents/` and that the installer is not built yet. As the last pull request of the series, it removes this study and its index row and the installer item in `docs/PROGRESS.md`, once what is worth keeping is in the design documents and the decisions.

## Questions

Every question below is settled. Each points to the decision that settled it, recorded in the ledger. The options and suggestions are kept as the study first put them, and where a decision changed a suggestion, the question says so.

### 1. The installer's language

- **Settled:** [D0030](../decisions/2026-12-19.md#d0030-installer-language).
- **Suggested rank and priority:** R3, P2. It shapes the whole installer and blocks pull request 4. It becomes R1 if a runtime is chosen, because that is a new dependency.
- **Why it is needed:** the Commander settled that the installer is a command on the PATH, but not what it is written in.
- **Options:** A, POSIX `sh` using only standard tools and `git`. B, Bash written to run on the Bash 3.2 that macOS ships. C, Node.js, which this repository already uses through `npx` for linting, but which every person installing the War Table would then need. D, Python.
- **Suggested:** A. It runs on macOS and Linux with nothing to install, adds no dependency, and keeps to this repository's rule against placeholder tooling. Its weakness is that it is harder to test, which `--check` and an end-to-end run partly answer.

### 2. The command's name, its arguments and how it reaches the PATH

- **Settled:** [D0027](../decisions/2026-12-19.md#d0027-the-installer-command).
- **Suggested rank and priority:** R1, P2. The name is what the Commander types in every project, so it is taste, and the PATH set-up is on the Commander's own machine. It blocks pull request 4.
- **Why it is needed:** the README must tell a person exactly what to type.
- **Options for the name:** A, `war-table`. B, `claude-war-table`, matching the repository. C, `war-table-install`.
- **Options for the target:** A, an optional path that defaults to the current directory, which must be the top level of a git work tree. B, a required path, which is harder to misuse but longer to type.
- **Options for the PATH:** A, add the clone's `bin/` folder to `PATH` in the shell profile. B, link `bin/war-table` into a folder already on the PATH, such as `~/.local/bin`. The README can give both.
- **Suggested:** the name `war-table` in `bin/`, the target defaulting to the current directory with the checks described under [The form of the installer](#the-form-of-the-installer), and the README giving both PATH methods, with A first.

### 3. How a person updates, and what the installer records

- **Settled:** [D0037](../decisions/2026-12-19.md#d0037-updating-and-the-version-an-install-records).
- **Suggested rank and priority:** R5, P3. It is easy to change later and is needed before pull request 4.
- **Why it is needed:** the Commander settled that re-running updates a project to "its latest", which must be defined.
- **Options:** A, the installer installs whatever the clone holds, the README says to `git pull` on `master` first, and the record holds the tag, commit and dirty mark. B, as A, but the installer warns when the clone is not on a release tag. C, the installer fetches the latest release itself, which means a network request and running downloaded code.
- **Suggested:** A. Every labeled merge to `master` is a release, so the tip of `master` is the latest, and C breaks the rule that the installer runs nothing downloaded.

### 4. The layout in a target, and the rule's file name

- **Settled:** [D0031](../decisions/2026-12-19.md#d0031-installed-layout).
- **Suggested rank and priority:** R3, P2. Every installed project carries this layout from then on, and pull requests 1 to 3 need it.
- **Why it is needed:** the paths are written into the guide, the rule, the seeds and the installer.
- **Options:** A, agents in `.claude/agents/<role>.md`, the portable rule kept at `.claude/rules/documentation.md` with this repository's additions in `.claude/rules/documentation-this-repo.md`, the guide and the record in `.claude/war-table/`, and seeds in `seed/` here. B, everything namespaced in subfolders, such as `.claude/agents/war-table/` and `.claude/rules/war-table/documentation.md`, which avoids clashes in targets but breaks the ledger links to the rule here, or leaves this repository with two copies of the rule.
- **Suggested:** A. It keeps the append-only ledgers' links working and keeps one copy of the rule, and a clash in a target is handled by asking. The attack showed that B could keep the ledger links working by leaving this repository's additions at the old path, so the decision keeps A as the simpler layout, and not because B must break the links.

### 5. The form of the war party's information

- **Settled:** [D0032](../decisions/2026-12-19.md#d0032-the-war-partys-guide).
- **Suggested rank and priority:** R3, P2. It decides what every project learns about the War Table, and blocks pull request 1.
- **Why it is needed:** D0023 copies the war party's information but not the design documents it comes from.
- **Options:** A, a self-contained guide in `.claude/war-table/`, written from the design documents and kept in step like the agent files, not loaded into context. B, the same guide as a rule with no `paths`, loaded into every session. C, the same guide as a skill. D, copying the design documents themselves, which D0023 rules out unless the Commander reopens it.
- **Suggested:** A, for the reasons under [The war party's information](#the-war-partys-information).

### 6. What the portable rule assumes about a project

- **Settled:** [D0041](../decisions/2026-12-19.md#d0041-what-the-portable-rule-assumes-and-how-the-entry-points-refer-to-each-other), which replaced [D0033](../decisions/2026-12-19.md#d0033-what-the-portable-rule-assumes).
- **Suggested rank and priority:** R3, P2. It sets the conventions of every installed project, and blocks pull request 2.
- **Why it is needed:** the current rule names `master`, squash merges, GitHub issues and logins, and markdownlint.
- **Options:** A, host-neutral wording throughout, with "the default branch" and "the project's repository host", and no merge method or linter named. B, keep GitHub as a stated assumption, since the War Table's process already relies on pull requests and checks, and say "the default branch" only for the branch name. C, as A, and also remove the system text from this repository's own `docs/QUESTIONS.md` and `docs/BACKLOG.md` in favor of links to the guide, so that this repository looks exactly like an installed project.
- **Suggested:** B for the rule. The process already assumes a host with pull requests and required checks, and pretending otherwise makes the rule vaguer for no project that exists. C's change to this repository's own records is optional, and the study suggests leaving them as they are for now.

### 7. The target's entry points

- **Settled:** [D0034](../decisions/2026-12-19.md#d0034-entry-points-in-a-target).
- **Suggested rank and priority:** R3, P3. It decides how far the installer reaches into a project's own files, and is needed before pull requests 3 and 4.
- **Why it is needed:** a project's agents and people need a way to find the War Table, but its `CLAUDE.md` and `README.md` are its own.
- **Options:** A, seed `CLAUDE.md` and `AGENTS.md` only when missing, importing an existing `AGENTS.md` from the seeded `CLAUDE.md`, never edit an existing `CLAUDE.md` or `README.md`, print suggested lines instead, and never write `.claude/settings.json`. B, as A, but append a marked block to an existing `CLAUDE.md` after asking, and update that block on re-runs. C, touch no entry point at all, and leave them to the Quartermaster's first session. D, also set `"agent": "quartermaster"` in `.claude/settings.json`.
- **Suggested:** A. It never edits a file the project owns, and it does not hide an existing `AGENTS.md`. The decision changed it: the installer seeds an entry point only in a project that has none at all and generates no import, because a seeded `CLAUDE.md` would stop Claude Code from reading every nested `AGENTS.md`. D makes every session a Quartermaster, which the Commander may not want in every project, and adds the settings file the design says the agents do without.

### 8. How re-runs treat files

- **Settled:** [D0035](../decisions/2026-12-19.md#d0035-how-re-runs-treat-files).
- **Suggested rank and priority:** R3, P3. It is the core of the update path and of the installer's safety, and is needed before pull request 4.
- **Why it is needed:** the Commander settled that re-running updates a project, so the installer must know which files it may overwrite or delete.
- **Options:** A, as described under [Existing files and re-runs](#existing-files-and-re-runs): a record of owned files with hashes, owned files overwritten only when as installed, edited or foreign files kept unless the person says otherwise, files no longer shipped deleted only when as installed, and seeds written only when missing. B, overwrite owned files always, keeping a backup copy of an edited one beside it. C, never overwrite anything that exists, which makes re-running useless for updates.
- **Suggested:** A. B leaves backup files for the person to clean up and still replaces their edit. A sub-question was whether a seed the project deleted on purpose should come back on the next run. The study suggested that it should, but the decision is that it does not, because a retired seed would return with a duplicate ID and a removed `.gitkeep` would dirty `git status` on every run. A seed that is new in a later version still arrives.

### 9. Whether uninstall is in this series

- **Settled:** [D0038](../decisions/2026-12-19.md#d0038-uninstall-is-left-out-of-the-installer-series).
- **Suggested rank and priority:** R5, P4. Nothing waits on it.
- **Why it is needed:** the brief asks for uninstall to be covered, and the record makes it straightforward, but deleting is where an installer can do the most harm.
- **Options:** A, add `war-table --uninstall` in pull request 4. B, leave it out of this series, log it as a gap, and describe in the guide how to remove the owned files by hand using the record.
- **Suggested:** B. The series stays smaller, and the riskiest operation gets its own review later.

### 10. How this repository loads its own agents

- **Settled:** [D0036](../decisions/2026-12-19.md#d0036-this-repo-installs-the-war-table-on-itself).
- **Suggested rank and priority:** R3, P3. It decides how this repository is worked on from now on, and is needed before pull request 5.
- **Why it is needed:** the Commander will launch the Quartermaster here once the installer lands, so `.claude/agents/` must hold the agents without a second copy that drifts.
- **Options:** A, run the installer on this repository and commit the copies, with `war-table --check` failing when they differ from `agents/`. B, make `.claude/agents` a symlink to `../agents`, which relies on behavior Claude Code does not document. C, move the source to `.claude/agents/`, which changes the location the Commander set in D0022.
- **Suggested:** A. It relies only on documented behavior and tests the installer on a real project at every change.

### 11. A check for the installer

- **Settled:** [D0028](../decisions/2026-12-19.md#d0028-a-check-for-the-installer), replaced by [D0042](../decisions/2026-12-19.md#d0042-checks-for-the-installer-and-the-shell-scripts), which moved `shellcheck` into the Lint workflow.
- **Suggested rank and priority:** R1, P3. Adding a check, choosing whether it is required and adding a tool such as `shellcheck` are the Commander's. It is needed before pull request 4 if a check is wanted.
- **Why it is needed:** the installer writes into other projects, and this repository has no test tooling.
- **Options:** A, no new check: `war-table --check` and an end-to-end run by hand, both listed in `CLAUDE.md` and done in every pull request that touches the installer or its files. B, a new workflow job that runs `war-table --check` and an end-to-end install and re-run in a temporary repository, not required at first. C, as B, and required. D, as B or C, with `shellcheck` added.
- **Suggested:** B. It catches drift between `agents/` and `.claude/agents/` and a broken installer on every pull request, without changing which checks gate a merge until it has proved stable.

## Risks and out of scope

### Risks

- **Agents in other projects.** Once installed, the war party works in projects whose owners and stakes differ from this one, bounded only by instructions. That is the choice D0022 made, and it is the reason the installer itself adds no restriction, but each new project is a new place for an instruction to be broken.
- **Drift between the design documents and the derived files.** The agent files and the guide are hand-written from the design documents. The same-pull-request rule and the Proofmaster's review are the guard, and `--check` covers only self-containment and the copies, not meaning.
- **Hiding a project's `AGENTS.md`.** A careless `CLAUDE.md` would silently stop Claude Code from reading it. [D0034](../decisions/2026-12-19.md#d0034-entry-points-in-a-target) avoids this by seeding a `CLAUDE.md` only when the project has no entry point at all, and the end-to-end run covers a project with an `AGENTS.md`.
- **A protected path.** Claude Code treats `.claude/` as a protected path, so an agent's write there is prompted in the default and accept-edits permission modes, and an allow rule cannot pre-approve it. In this repository that covers the rule, the guide and the committed agent copies, as [D0031](../decisions/2026-12-19.md#d0031-installed-layout) records.
- **A lost record.** If a project's install record is lost, the seeds it deleted come back once. The guide says so.
- **Agent name clashes.** A project's own agent with a War Table name means only one loads. The installer warns, but cannot decide which the project wants.
- **Lint settings in a target.** The owned files are written for this repository's markdownlint settings, which turn off line length. A project that lints `.claude/**` with the defaults will see failures in files it does not own. The installer cannot fix that without editing the project's configuration.
- **Undocumented behavior.** The study could not verify that Claude Code ignores unknown folders such as `.claude/war-table/`, or how it treats symlinks in `.claude/agents/`. The suggested approach depends on the first, which the end-to-end run in pull request 4 should confirm.
- **A changing Claude Code.** The layout rests on documented behavior of Claude Code today, as [0021-agent-files.md](../design/0021-agent-files.md#what-this-rests-on) already records for the agents. A change upstream would need a new installer release, which every project then gets by re-running.
- **Platforms.** The command targets macOS and Linux. On Windows it would need Git Bash or WSL, which is not tested.

### Out of scope

- Installing anywhere outside a project: the home directory, `~/.claude/`, or system-wide, beyond the person's own one-time PATH set-up.
- Distributing the War Table as a plugin, through a marketplace or a package manager.
- Updating projects automatically, or the installer fetching anything itself.
- Copying any of this repository's records, scripts or workflows, including `scripts/wait-for-pr.sh` and the CodeRabbit process.
- Settings, hooks, permission rules or guards of any kind.
- Migrating a project's existing records into the War Table's form. That is the Quartermaster's work in the project, with the Commander.
- Uninstall, as [D0038](../decisions/2026-12-19.md#d0038-uninstall-is-left-out-of-the-installer-series) decides. It is logged as gap [G0004](../backlog/G0004-installer-has-no-uninstall.md).
- Settling the mechanisms in [G0003](../backlog/G0003-undefined-mechanisms-for-running-agents.md), and the audit of `README.md` and `CLAUDE.md` and the full repository review that `docs/PROGRESS.md` lists after the installer.
