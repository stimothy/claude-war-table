---
id: "G0006"
area: Installer
summary: "The installer does not handle a project whose git converts line endings when it checks files out: it refuses the install record there, and would see every owned file as edited."
priority: C3
foundBy: Quartermaster
createdAt: 2026-12-19T07:02:47Z
---

# The installer and line-ending conversion

## Impact

A project whose git converts line endings when it checks files out cannot be updated by re-running the installer until the person changes the project's settings. This happens when a project sets an attribute such as `eol=crlf`, or when a person sets `core.autocrlf`, which is uncommon on macOS and Linux, the platforms the installer targets.
Nothing is lost: the installer stops before it writes or deletes anything, and its message names the cause and the remedy.

## Details

The installer compares files by the git hash of their bytes on disk, with `git hash-object --no-filters`, so that no filter of the project's ever runs. In a project whose git converts line endings on checkout, the install record and the owned files arrive with carriage returns. The installer then refuses the record, and, if the record were read, would see every owned file as edited and keep it.
The [installer's design doc](../design/0022-installer.md#the-record) describes this behavior and the remedy.

What is missing is an installer that handles such a project without a change to its settings.

## Proposed fix

The workaround is to stop git converting the files under `.claude/`, usually with the line `.claude/** -text` in the project's `.gitattributes`, check the files under `.claude/` out again, and run the installer again. A `.gitattributes` file in a deeper folder takes precedence over that line, so a rule there must be changed where it is. `git check-attr text eol -- .claude/war-table/installed.txt` shows the values in effect, not which file set them.
A fix in the installer would compare files while ignoring carriage returns. That changes how files are hashed and what "as installed" means, which earlier decisions on the installer's language and on how re-runs treat files set, so it needs a decision of rank R3 before it can be built.
