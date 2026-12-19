---
id: "0022"
title: Installer
description: How the war-table command installs the War Table into a project and updates it there, what it writes and never touches, how a re-run decides for each file, the install record, the safety limits, and how the installer is checked.
createdAt: 2026-12-19T06:14:25Z
updatedAt: 2026-12-19T09:45:01Z
---

# Installer

The War Table reaches a project through one command, `war-table`, kept in `bin/` of this repository.
A person clones this repository once, puts the command on their PATH, and runs it in a project. It copies the [agent files](0021-agent-files.md), the documentation rule and the war party's guide into the project's `.claude` folder, seeds whatever parts of the [documentation system](0020-documentation-system.md) are missing, and records what it installed and from which version.
Running it again is how a project is updated: a re-run brings the project up to the version of the clone it runs from, and leaves everything else alone.

The installer works at the project level only. It never writes to the home directory, to `~/.claude/` or anywhere else outside the project, and it copies none of this repository's records.

## The command

The command takes these forms, and no other flag:

- `war-table [--dry-run] [<project>]` installs or updates the War Table in `<project>`, which defaults to the current directory. With `--dry-run`, it prints the plan, asks nothing and writes nothing.
- `war-table --check` checks this repository's own shipped files, as [The check mode](#the-check-mode) describes. It takes no project and writes nothing.
- `war-table --help` prints the usage.

It exits with 0 on success, 1 when it refuses, fails or `--check` finds a problem, and 2 for a usage error. There is no uninstall: removing the War Table from a project is done by hand, as the war party's guide describes.

The command is a POSIX `sh` script that needs only git and standard tools, such as `cp`, `mkdir`, `cmp`, `sed`, `awk`, `find`, `sort` and `readlink`, which is not in POSIX but is on every macOS and Linux system. It runs on macOS and Linux with nothing to install, and it adds no runtime to this repository. Because macOS's `/bin/sh` is Bash in POSIX mode and accepts constructs that a stricter shell rejects, it is also tested under `dash`.

The command may be reached through a symbolic link on the PATH, so it follows the links to its own file, without `readlink -f`, which older macOS lacks, and takes the clone as the folder above `bin/`. It installs the version that clone holds. It fetches nothing and makes no network request.

The project is resolved to a physical path. The command refuses, with a message and exit status 1, a folder that is not the top level of a git work tree, the root folder `/`, and the home directory. Physical paths are compared, so a symbolic link to the home directory is refused too. Requiring git means that every change the installer makes to a file the project does not ignore shows up in `git status`, where it can be reviewed, committed or undone, and `git status --ignored` shows the rest.

## What it writes

The list of what is written, and where, comes only from the clone. Nothing in the project decides it. The table below gives each kind of file.

| Path in the project | Source in the clone | Kind |
| --- | --- | --- |
| `.claude/agents/<role>.md` | every `agents/*.md` | Owned |
| `.claude/rules/documentation.md` | `.claude/rules/documentation.md` | Owned |
| `.claude/war-table/README.md`, and every other Markdown file there | every Markdown file in `.claude/war-table/` | Owned |
| everything under `docs/` | every file under `seed/docs/`, at the same path | Seed |
| `CLAUDE.md` and `AGENTS.md` | `seed/claude-entry-point.md` and `seed/agents-entry-point.md` | Entry point, a seed with one more condition |
| `.claude/war-table/installed.txt` | generated | The record |

An owned file is copied as it is, and the installer updates it on every re-run. A seed is written once, when its path is missing, and from then on it is the project's own. In a seed, the token `WAR_TABLE_INSTALLED_AT` is replaced by one UTC timestamp, taken once per run, so the seeded design index and architecture document carry the time of the install.

Because a seed is never updated, any text describing the War Table would go stale in it. So the War Table's own text lives only in the owned files, and the seeds link to them.

The installer never writes these:

- `.claude/settings.json` or any other settings file, hook, permission rule or permission mode. The agents are bounded by their instructions alone, as [Agent files](0021-agent-files.md#bounded-by-instruction-alone) says, and making every session a Quartermaster with the `agent` setting is the Commander's choice.
- Any file whose name matches `.claude/rules/documentation-*.md`. That is the project's own documentation rule, which the installed rule tells the project to keep its own additions in, so the installer never installs, claims, overwrites or deletes such a file. `.claude/rules/documentation-this-repo.md` is this repository's own and is never shipped.
- An existing `CLAUDE.md`, `AGENTS.md` or `README.md`, which it never edits.
- Anything from this repository's `docs/`, `scripts/` or `.github/`, and the clone's own install record.

## The record

The record, `.claude/war-table/installed.txt`, is plain text that a person can read and a `sh` script can parse with standard tools. It is committed in the project with everything else, so anyone can see which version of the War Table the project runs, and a pull request that updates it shows the version change in its diff. The following is a shortened example.

```text
# The Claude War Table's install record, written by war-table. Do not edit it.
# version and commit name the War Table version installed. Each owned line is a
# file war-table owns, with the git hash of the content it installed. Each seed
# line is a path war-table has handled, and never seeds again.
version v0.3.0
commit 528beb9e7983ee5c3cbe6cee05fadef61bdae090
owned c217e2aa6ebc3a89f916abbb368b25738233478a .claude/agents/apprentice.md
owned d324ed8d30a7222ec9def0b74f3cccd4e2747ebc .claude/rules/documentation.md
seed AGENTS.md
seed CLAUDE.md
seed docs/README.md
```

- Lines starting with `#` are comments. Every other line is a keyword, a space and a value.
- `version` and `commit` come first. They are described under [Updating and the recorded version](#updating-and-the-recorded-version).
- Each `owned` line holds the hash of the content the installer wrote, a space and the path, in order of path. The hash comes from `git hash-object --no-filters`, computed in the project's repository, so no filter of the project's runs. Where both files are at hand, the installer compares their bytes with `cmp` instead.
- Each `seed` line holds a path on the handled list, in order of path.

The record holds no time of the run, and the installer rewrites it only when its content differs. So running the same version twice leaves `git status` clean. The installer saves the record whole, by writing the new one beside it as `installed.txt.tmp`, created anew for each save, and moving it over the old one, so a failed save leaves the old record. It checks the record's destination again right before it saves it.

The hash is of the bytes on disk. In a project whose git converts line endings when it checks files out, the record and the owned files arrive with carriage returns, so the installer refuses the record and would see every owned file as edited. Its message names the remedy: stop git converting the files under `.claude/`, usually with the line `.claude/** -text` in the project's `.gitattributes`, check the files under `.claude/` out again, and run the installer again. A `.gitattributes` file in a deeper folder takes precedence over that line, so a rule there must be changed where it is. `git check-attr text eol -- .claude/war-table/installed.txt` shows the values in effect, not which file set them.

The record is also the boundary for updates and deletions, so the installer validates it before using it for anything. Every line must have one of the forms above. Every path must be relative, must hold no `.` or `..` component, and must use only letters, digits, `.`, `_`, `-` and `/`. An owned path must be one of three forms, which are the only places the War Table installs: `.claude/rules/documentation.md`, or a Markdown file directly in `.claude/agents/` or in `.claude/war-table/`. So the record itself and a project's own documentation rule are never owned, and an older installer refuses a newer record that owns a file anywhere else. An owned path that differs from a file this version ships only by case is refused, because on a file system that ignores case it would name that file. So a later version must never rename a shipped file only by case, because the installer would then refuse every existing record. A path listed twice is refused. If the record fails, the run stops with an error before anything is written or deleted.

## How a re-run decides

On each run, the installer decides for each owned file and each seed as the following diagram shows. A file is "as installed" when its hash matches the one in the record.

```mermaid
flowchart TD
    start(["Installer: takes the next file this version ships"])
    kind{"Installer: is it an owned file or a seed?"}
    handled{"Installer: is the seed path on the handled list?"}
    seedexists{"Installer: does the project have the file?"}
    seedwrite["Installer: writes the seed and adds its path to the handled list"]
    seedfound["Installer: keeps the file and adds its path to the handled list"]
    skip["Installer: does nothing"]
    exists{"Installer: does the project have the file?"}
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

- **An owned file as installed** is overwritten with this version. One that is already identical is not rewritten.
- **An identical file** that is missing from the record, or recorded with an older hash, is adopted into the record without asking, because nothing is lost.
- **An owned file the project edited, or a file at an owned path that the installer never wrote**, is kept unless the person says to overwrite it. The installer asks only when both its input and its output are a terminal. With none, such as when an agent runs it, it keeps the file. It reports every kept file, so the person can compare it with the new version. The record keeps the old hash of a kept file, or no line for one it never installed, so the next run asks again.
- **A kept `.claude/rules/documentation.md`** makes the install incomplete, because the agents and the seeds point to that rule. The installer says so prominently, and tells the person to move the project's own rules into a file such as `.claude/rules/documentation-project.md` and run it again.
- **A file the record owns that this version no longer ships** is deleted only when it is as installed, is a regular file, and git tracks it, so that anything the installer deletes without asking can be restored from git. A file counts as tracked when its path is in the project's git index, so a file added but not yet committed counts. Otherwise the file is kept and reported, and the record keeps its line, so it is reported on every run until the person deletes it, or, for a file git does not track, until git tracks it and a run deletes it.
- **A seed** is written only when its path is missing and is not on the handled list. A path goes on the list when the installer writes the seed or finds a file already there, and the list is never used to delete. So a seed the project deleted, renamed or retired does not come back, while a seed that is new in a later version still arrives. The installer lists the `docs/` files it found already there, because reconciling them with the War Table's records is the Quartermaster's work in the project.
- **A lost record** means the installer cannot tell what it installed. Every owned file is then adopted when identical or kept when not, and the seeds the project deleted come back once.

The installer also reads the `name` front matter of every other Markdown file under `.claude/agents/`, as data, and warns when one declares the name of a War Table agent, because Claude Code would load only one of the two.

## The entry points

`CLAUDE.md` and `AGENTS.md` are seeds with one more condition, decided once and together, as the following diagram shows.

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

A project has an entry point when it has a root `CLAUDE.md`, a `.claude/CLAUDE.md` or a root `AGENTS.md`, whether or not git ignores it, or an `AGENTS.md` anywhere else in the repository that is tracked, or untracked and not ignored. A root `AGENTS.md` counts even when ignored, because the installer would otherwise overwrite it. Only a project with none of these gets the seeded `CLAUDE.md`, which points to the docs index, the guide and the rule and says how to start the Quartermaster, and the seeded `AGENTS.md`, a one-line pointer to it. The installer generates no `@AGENTS.md` import, because once a `CLAUDE.md` exists, Claude Code reads the `CLAUDE.md` files only, so every nested `AGENTS.md` would silently stop loading.

In every other case it writes neither and prints the lines it suggests adding to whichever file holds the project's instructions. It adds that when the project keeps its instructions in `AGENTS.md` beside a `CLAUDE.md`, that `CLAUDE.md` must import `AGENTS.md` with an `@` line, because a sentence or a link is not enough.

The two are written only to paths that are still missing when the installer writes them. If either appeared in the meantime, the run stops, so the pair is never split. Both paths go on the handled list either way. So an entry point is never seeded twice, and a project that later removes its own entry point does not get a lone pointer to a file that is gone. On the run that decides the entry points, the installer also prints a line the person could add to the project's `README.md`.

## Updating and the recorded version

To update a project, a person runs `git pull` in the clone and runs `war-table` again in the project. Every labeled merge to `master` publishes a release, so the tip of `master` is the latest. A person who wants a fixed version checks out a release tag in the clone instead.

The record's first lines name the version installed:

- `version` holds the clone's `git describe --tags --always`, which is the release tag, or the tag with the commits since it, followed by `-dirty` when `git status` in the clone shows any change, including untracked files.
- `commit` holds the full commit the clone is on.
- Both are `unknown` when the clone is not a git checkout of its own.

## Safety

The installer writes into other projects on the Commander's machine, so it holds to these limits.

- **It must know the home directory.** `HOME` must be set to the absolute path of an existing folder, or the run stops, so that the refusal of the home directory can never be skipped.
- **It writes only inside the project, and only into real folders of its own.** Before it writes or deletes anything, it stops when any of `.claude`, `.claude/agents`, `.claude/rules` or `.claude/war-table` is a symbolic link, wherever it leads. It also checks that every folder on the way to every path it ships, and to the record, resolves inside the project, so a folder that leads out of the project is refused. A `docs` folder, or a folder under it, that is a symbolic link inside the project is followed, unless it leads into the project's `.claude` folder, which stops the run. Each file it will write or delete must be a regular file or missing, never a symbolic link. One path that fails stops the whole run before anything is written. After any question it asks, and before it writes or deletes anything, it makes the plan again and stops, with nothing written or deleted, unless the project is still as it was when it printed the plan: the same plan, the same record, and the same content in each file it asked about. A file it means to create must still be missing then. A symbolic link at an owned path is kept and reported, and one at a seed path counts as a file already there, so the installer never writes through a link at a file's own path, and it never deletes a link.
- **It writes only the fixed list of files** that the clone defines, and the seeds.
- **It never overwrites a file it did not install, or that was edited since, without asking.** With no terminal to ask on, it keeps the file.
- **It never edits an entry point**, and seeds the two only in a project that has none.
- **It deletes only owned files that are as installed and that git tracks**, listed in a record it has validated, so that anything it deletes without asking can be restored from git.
- **It trusts the record.** The record is the boundary for updates and deletions: at the three places the War Table installs, which are real folders of the project, the installer overwrites or deletes what the record says it installed, when the file still matches. So a change to the record deserves the same review as a change to code.
- **It runs nothing downloaded and nothing from the project.** It makes no network request, sources nothing, and treats every file in the project as data. The git commands it runs in the project only read, turn off `core.fsmonitor` and hash with `--no-filters`, so the project's git configuration cannot make them start a file system monitor or a clean filter. Every expansion is quoted, except where a list is split into lines with globbing turned off, and every path it writes comes from the clone and uses only plain characters.
- **It prints what it will do before it writes**, and `--dry-run` stops there. The printed plan has a line for every file the run changes or keeps and for every file whose entry in the record alone changes, and a count of the files already up to date. In a project that has its own entry point, one note stands in for the two entry points, which the run only adds to the record. The plan does not show the rewrite of the record itself. A real run also rewrites the record whenever its contents differ, including when only the version lines do, so a dry run can say there is nothing to do where a real run still rewrites the record.
- **It contains no secrets and writes none**, and it adds no hook, permission rule, permission mode or settings file.

Running the installer on another project is work outside this repository, so this repository's Quartermaster never runs it on another project unless the Commander asks.

## The check mode

`war-table --check`, run from the clone, checks the files the installer ships, writes nothing, and lists every problem it finds:

- **An owned file that is not self-contained**: a link that resolves into `docs/design/`, a full URL into a `docs/design/` folder, a link that leaves the installed files when resolved from the path it is installed at, or a decision, question, study, defect or gap ID. IDs in code spans and code blocks are ignored, because the rule shows examples there.
- **A seed link that lands nowhere**: a link in a seed, resolved from the path the seed is installed at, that does not land on a file the installer puts in a project.
- **A drifted copy**: when this repository has its own install record, anything a run of the installer on this repository would change, apart from the record's version lines. This catches a copy in `.claude/agents/` that differs from `agents/`. This repository has its install record, so this part runs here, and the check skips it and says so only where no record exists. The record's version lines are left out of the comparison because the clone and the project are the same repository here, so the record names the branch commit the installer ran from, which a squash merge does not keep, and any later run would rewrite those two lines.

The check does not run the Markdown linter. The required `markdownlint` check already lints every Markdown file in this repository, including those under `seed/` and `.claude/`.

## How the installer is tested

`scripts/test-war-table.sh` runs the installer against throwaway git repositories and prints a pass or fail line for each case. It makes every repository under one temporary folder, sets `HOME` to a folder under it for the whole run, removes the folder at the end, and runs the installer with no terminal. It covers a fresh install, a second run that changes nothing, each kind of existing entry point, edited and foreign files, an adopted identical file, deleted seeds and a lost record, a version that drops a file, the refusals, an invalid record, a `.claude` or `docs` folder that leads out of the project, symbolic links at an owned or a seed path, `--dry-run`, a project path with a space reached through a link to the installer, and a project's own documentation rule. It also covers updating a file as installed and adopting one recorded with an older hash, the recorded version and its `-dirty` mark, a record that would reach outside the War Table's folders, a link at one of the War Table's own folders, on a first install and on a re-run, a `docs` folder linked into `.claude/` or to another folder inside the project, a dropped file that git does not track or ignores, an ignored root `AGENTS.md`, `HOME` unset, empty or relative, a placeholder in an owned file, input on a run that has no terminal, a temporary record that is a link, an unreadable record, and code blocks in `--check`. It does not cover asking on a terminal, or a change to the project while the installer waits for an answer, because it runs with no terminal, a file system that ignores case, because the workflow runs on Linux, or a project whose git converts line endings on checkout. The installer runs under the shell named by `WAR_TABLE_TEST_SHELL`, which defaults to `sh`.

The workflow job `installer`, in `.github/workflows/installer.yml`, runs on every pull request. It runs `bin/war-table --check`, then the test, on Ubuntu, where `sh` is `dash`. The `shellcheck` job of the Lint workflow, in `.github/workflows/lint.yml`, lints the installer, its test and every other shell script in `scripts/` on every pull request. Neither job is a required check.

## What this rests on

The layout depends on what Claude Code does with a project's files today, and it may change.

- Project agents are the Markdown files in `.claude/agents/`, identified by their `name` front matter, and only one of two files with the same name loads.
- Rules in `.claude/rules/` load by their `paths` front matter.
- When a `CLAUDE.md` exists, Claude Code reads an `AGENTS.md` only through an `@` import.
- The owned files are written for this repository's markdownlint settings, which turn off the line-length rule. A project that lints `.claude/` with the default settings sees failures in files it does not own, and the installer does not change a project's lint configuration. The project can leave `.claude/` out of its lint run.
- `.claude/war-table/` is not among the folders Claude Code reads, so the guide and the record load into no session. Claude Code's documentation lists the folders it reads under `.claude/` but does not say that it ignores others.
- Claude Code treats `.claude/` as a protected path, so an agent's write there is prompted in the default and accept-edits permission modes, and an allow rule cannot pre-approve it. That covers the installed rule, the guide, the agent copies and a project's own documentation rule.

The sources are [Claude Code: subagents](https://code.claude.com/docs/en/sub-agents), [Claude Code: memory](https://code.claude.com/docs/en/memory) and [the `.claude` directory](https://code.claude.com/docs/en/claude-directory).
