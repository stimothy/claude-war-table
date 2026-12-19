---
id: "B0002"
area: Installer
summary: "On macOS's `/bin/sh`, the installer compares paths in the case they were typed or linked, so a `docs` link spelled with other case into `.claude` is not refused, a `HOME` in other case skips the home-directory refusal, and a project reached through a mis-cased path is refused or recorded with version `unknown`."
priority: C3
foundBy: Raider
createdAt: 2026-12-19T09:22:50Z
---

# The installer compares paths by their typed case on macOS's shell

## Impact

Anyone who runs the installer with macOS's default `/bin/sh` on a file system that ignores case, which is the macOS default, is affected in three ways. Each needs a path spelled in other case than the one on disk, so it is unlikely by accident, and none writes outside the project.

- A `docs` link that leads into the project's `.claude` folder, but is spelled with other case, such as `docs -> .CLAUDE/war-table`, is not refused. The seeds are then written into the War Table's own folder, and a seed can overwrite a file the War Table owns, such as the guide.
- A `HOME` spelled in other case than the folder's real name makes the refusal to install into the home directory not fire.
- A project or a clone reached through a path in other case is refused with a confusing message, or is installed from with the record's `version` and `commit` lines set to `unknown`.

The workaround is to reach the project and the clone by their real spelling, with `HOME` spelled as it is on disk, and to write a `docs` link's target in the case the folders have on disk, or to run the installer with `dash`, which is not affected.

## Details

The final Gauntlet of the installer series found this.

The `physical` function in `bin/war-table` runs the shell's builtin `pwd -P` after `cd -P`. In the shell that macOS ships as `/bin/sh`, which is bash in POSIX mode, the builtin works the physical path out from the text of the path and of each link. On a file system that ignores case, it therefore keeps whatever case was typed or written in a link. `dash`'s builtin, and the external `pwd` utility, return the path as it is stored on disk. The installer then compares these paths as text, in `check_folders`, `check_target`, `clone_version` and `locate_clone`.

To see the first effect, make a git repository, run `mkdir -p .claude/war-table`, then `ln -s .CLAUDE/war-table docs`, and run `sh bin/war-table .` from a clone. Expected: the run stops with "refusing to touch docs/BACKLOG.md: docs leads into the project's .claude folder", as `dash` does. Actual under `sh`: it exits 0, and the seed `docs/README.md` overwrites `.claude/war-table/README.md`, which the same run had just written. The record then still holds the guide's hash, so a later run plans an `ask` for the guide and keeps the wrong file when there is no terminal. A chain of two links that ends in a mis-cased `.Claude/Rules` does the same.

To see the second, run `HOME=<the project's path spelled in other case> sh bin/war-table` from inside a git repository. Expected: "refusing to install into the home directory". Actual under `sh`: the install goes ahead and writes `.claude`, `AGENTS.md`, `CLAUDE.md` and `docs` into the project.

To see the third, `cd` into the project through a mis-cased path and run `sh bin/war-table --dry-run`, or `cd` into the clone through a mis-cased path and run `sh bin/war-table --check`. Actual: "is not the top level of its git work tree", naming the same folder twice. Running the clone's `bin/war-table` on a project through a mis-cased path installs, but records `version unknown` and `commit unknown`.

The validating Assayer ran every case under both shells and found that `dash` gives the expected result in all of them.

## Proposed fix

In `physical`, take the path from the external utility instead of the builtin: `REPLY=$(cd -P -- "$1" 2>/dev/null && env pwd -P && echo .) || return 1`. POSIX requires every regular built-in utility, `pwd` included, to exist as an executable that `env` finds through `PATH`, so this is portable, and it does not rely on the utility's location, as `/bin/pwd` would. The validating Assayer applied this line and re-ran every case above under both shells, and the three effects were gone. The installer's test passed with 216 of 216 cases under `sh` and under `dash`, and `shellcheck` was clean. On a case-sensitive file system, where `.claude` and `.Claude` are different folders, the result is also correct: a separate `.Claude/notes` folder is still allowed as a `docs` target.

Two other fixes are worse. Lower-casing both sides of the `.claude` comparison fixes only the first effect, would refuse the separate `.Claude/notes` folder on a case-sensitive file system, which [D0043](../decisions/2026-12-19.md#d0043-the-installer-refuses-a-link-at-the-war-tables-own-folders) does not ask for, and ignores Unicode normalization, which APFS also folds. Comparing folder identity with `test -ef` is right for the two equality checks, but cannot do the prefix test in `check_folders`, so the first effect stays open.

Add a test case that runs only where the test folder ignores case, which it can detect by making a folder and checking that its name in other case exists. It checks a mis-cased `docs` link into `.claude` and a mis-cased `HOME`. The workflow runs on Linux and skips it, and a run on macOS catches a regression.

The fix needs no decision, because it makes the installer do what D0043, the installer's design doc and the Commander's words on never installing into the home directory already say.
