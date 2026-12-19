#!/bin/sh
# test-war-table.sh: end-to-end test of bin/war-table.
#
# Usage: scripts/test-war-table.sh
#
# It runs the installer of this clone against throwaway git repositories, all
# made under one folder from mktemp -d, with HOME set to a folder under it for
# the whole run, and removes that folder at the end. It never touches a real
# project or the real home directory. The installer runs with no terminal.
#
# The installer runs under the shell named by WAR_TABLE_TEST_SHELL (default
# sh), so `WAR_TABLE_TEST_SHELL=dash dash scripts/test-war-table.sh` runs both
# the test and the installer under dash.
#
# Exit status: 0 when every case passes, 1 otherwise.

set -u

LC_ALL=C
export LC_ALL
unset CDPATH GIT_DIR GIT_WORK_TREE GIT_INDEX_FILE GIT_COMMON_DIR \
  GIT_OBJECT_DIRECTORY GIT_ALTERNATE_OBJECT_DIRECTORIES GIT_NAMESPACE GIT_PREFIX

SH=${WAR_TABLE_TEST_SHELL:-sh}
CLONE=$(cd -P -- "$(dirname -- "$0")/.." && pwd -P) || exit 1
INSTALLER=$CLONE/bin/war-table
REC=.claude/war-table/installed.txt

TMP=$(mktemp -d "${TMPDIR:-/tmp}/war-table-test.XXXXXX") || exit 1
TMP=$(cd -P -- "$TMP" && pwd -P) || exit 1
trap 'rm -rf "$TMP"' EXIT
trap 'exit 1' INT TERM

mkdir "$TMP/home" "$TMP/xdg"
HOME=$TMP/home
XDG_CONFIG_HOME=$TMP/xdg
GIT_CONFIG_NOSYSTEM=1
GIT_AUTHOR_NAME="test"
GIT_AUTHOR_EMAIL=
GIT_COMMITTER_NAME="test"
GIT_COMMITTER_EMAIL=
export HOME XDG_CONFIG_HOME GIT_CONFIG_NOSYSTEM GIT_AUTHOR_NAME GIT_AUTHOR_EMAIL \
  GIT_COMMITTER_NAME GIT_COMMITTER_EMAIL

PASSED=0
FAILED=0
OUT=$TMP/out
RC=0

# What this clone ships, read from the clone itself.
OWNED=
for f in "$CLONE"/agents/*.md; do OWNED="$OWNED .claude/agents/${f##*/}"; done
OWNED="$OWNED .claude/rules/documentation.md"
for f in "$CLONE"/.claude/war-table/*.md; do OWNED="$OWNED .claude/war-table/${f##*/}"; done
SEEDS=$(cd "$CLONE/seed" && find docs -type f | sort)

src_of() {
  case $1 in
    .claude/agents/*) echo "$CLONE/agents/${1#.claude/agents/}" ;;
    *) echo "$CLONE/$1" ;;
  esac
}

pass() {
  PASSED=$((PASSED + 1))
  echo "PASS: $*"
}

fail() {
  FAILED=$((FAILED + 1))
  echo "FAIL: $*"
  if [ -f "$OUT" ]; then
    echo "  installer exit status $RC; its output was:"
    sed 's/^/  | /' "$OUT"
  fi
}

# check DESCRIPTION COMMAND...: pass when COMMAND succeeds.
check() {
  _desc=$1
  shift
  if "$@"; then pass "$_desc"; else fail "$_desc"; fi
}

newrepo() {
  git -c init.defaultBranch=main init -q "$1" && commit_all "$1"
}

commit_all() {
  git -C "$1" add -A && git -C "$1" -c commit.gpgsign=false commit -q --allow-empty -m test
}

is_clean() { [ -z "$(git -C "$1" status --porcelain)" ]; }
out_has() { grep -F -q -- "$1" "$OUT"; }
out_lacks() { ! grep -F -q -- "$1" "$OUT"; }
rc_is() { [ "$RC" -eq "$1" ]; }
rc_fails() { [ "$RC" -ne 0 ]; }

# run DIR ARGS...: run the installer in DIR with no terminal.
run() {
  _dir=$1
  shift
  (cd "$_dir" && "$SH" "$INSTALLER" "$@") </dev/null >"$OUT" 2>&1
  RC=$?
}

# run_input INPUT DIR ARGS...: run the installer in DIR with INPUT on its
# standard input, which is still not a terminal.
run_input() {
  _in=$1
  _dir=$2
  shift 2
  (cd "$_dir" && printf '%s' "$_in" | "$SH" "$INSTALLER" "$@") >"$OUT" 2>&1
  RC=$?
}

# run_with INSTALLER DIR ARGS...: run another copy of the installer.
run_with() {
  _inst=$1
  _dir=$2
  shift 2
  (cd "$_dir" && "$SH" "$_inst" "$@") </dev/null >"$OUT" 2>&1
  RC=$?
}

all_owned_installed() {
  for _p in $OWNED; do
    cmp -s "$(src_of "$_p")" "$1/$_p" || return 1
    grep -q "^owned [0-9a-f]* $_p\$" "$1/$REC" || return 1
  done
}

all_seeds_installed() {
  for _p in $SEEDS; do
    [ -f "$1/$_p" ] || return 1
    grep -q "^seed $_p\$" "$1/$REC" || return 1
  done
}

entry_points_installed() {
  cmp -s "$CLONE/seed/claude-entry-point.md" "$1/CLAUDE.md" &&
    cmp -s "$CLONE/seed/agents-entry-point.md" "$1/AGENTS.md" &&
    grep -q '^seed CLAUDE.md$' "$1/$REC" && grep -q '^seed AGENTS.md$' "$1/$REC"
}

no_placeholder_left() {
  [ -z "$(find "$1" -path "$1/.git" -prune -o -type f -exec grep -l WAR_TABLE_INSTALLED_AT {} +)" ]
}

timestamps_filled() {
  grep -q '^createdAt: [0-9][0-9][0-9][0-9]-[0-9][0-9]-[0-9][0-9]T[0-9][0-9]:[0-9][0-9]:[0-9][0-9]Z$' \
    "$1/docs/design/0001-architecture.md"
}

recorded_hash() { sed -n "s|^owned \([0-9a-f]*\) $2\$|\1|p" "$1/$REC"; }
not_recorded() { ! grep -q " $2\$" "$1/$REC"; }
no_root_entry_points() { [ ! -e "$1/CLAUDE.md" ]; }
# tree_sum DIR: print a checksum of every file in DIR outside .git.
tree_sum() {
  (cd "$1" && find . -path ./.git -prune -o \( -type f -o -type l \) -print | LC_ALL=C sort | while IFS= read -r _f; do
    if [ -L "$_f" ]; then echo "$_f -> $(readlink "$_f")"; else cksum <"$_f" | sed "s|^|$_f |"; fi
  done)
}
# is_clean_but_installed DIR: git status shows only the folders the install adds.
is_clean_but_installed() {
  ! git -C "$1" status --porcelain | grep -q -v -e '^?? \.claude/$' -e '^?? docs/$'
}

# 1. A fresh install.
R=$TMP/r1
newrepo "$R"
run "$R" "$R"
check "1. a fresh install exits 0" rc_is 0
check "1. a fresh install writes every owned file and records it" all_owned_installed "$R"
check "1. a fresh install writes every seed and records it" all_seeds_installed "$R"
check "1. a fresh install writes both entry points" entry_points_installed "$R"
check "1. a fresh install leaves no WAR_TABLE_INSTALLED_AT behind" no_placeholder_left "$R"
check "1. a fresh install fills in the install time" timestamps_filled "$R"
check "1. a fresh install records the clone's commit" grep -q "^commit $(git -C "$CLONE" rev-parse HEAD)" "$R/$REC"

# 2. A second run changes nothing.
commit_all "$R"
run "$R" "$R"
check "2. a second run exits 0" rc_is 0
check "2. a second run leaves git status clean" is_clean "$R"
check "2. a second run says there is nothing to do" out_has "nothing to do"
check "2. a second run does not rewrite the record" out_lacks "record   $REC"
check "2. a second run says that nothing changed" out_has "Done. Nothing changed."

# 3. A project that already has an entry point gets none written.
R=$TMP/r3a
newrepo "$R"
mkdir -p "$R/sub/dir"
echo "# Nested instructions" >"$R/sub/dir/AGENTS.md"
commit_all "$R"
run "$R" "$R"
check "3. a nested AGENTS.md: exits 0" rc_is 0
check "3. a nested AGENTS.md: no root CLAUDE.md is written" no_root_entry_points "$R"
check "3. a nested AGENTS.md: no root AGENTS.md is written" test ! -e "$R/AGENTS.md"
check "3. a nested AGENTS.md: the lines to add are suggested" out_has "claude --agent quartermaster"
check "3. a nested AGENTS.md: the AGENTS.md import is explained" out_has "@AGENTS.md"
check "3. a nested AGENTS.md: both entry points are on the handled list" grep -q '^seed CLAUDE.md$' "$R/$REC"
commit_all "$R"
git -C "$R" rm -q -r sub
commit_all "$R"
run "$R" "$R"
check "3. once decided, a removed entry point brings no seeded one" no_root_entry_points "$R"

R=$TMP/r3b
newrepo "$R"
mkdir -p "$R/.claude"
echo "# Instructions" >"$R/.claude/CLAUDE.md"
commit_all "$R"
run "$R" "$R"
check "3. only .claude/CLAUDE.md: no root CLAUDE.md is written" no_root_entry_points "$R"
check "3. only .claude/CLAUDE.md: no root AGENTS.md is written" test ! -e "$R/AGENTS.md"
check "3. only .claude/CLAUDE.md: the lines to add are suggested" out_has "claude --agent quartermaster"

R=$TMP/r3c
newrepo "$R"
echo "# Untracked instructions" >"$R/AGENTS.md"
run "$R" "$R"
check "3. only an untracked AGENTS.md: no root CLAUDE.md is written" no_root_entry_points "$R"
check "3. only an untracked AGENTS.md: it is left as it was" grep -q '^# Untracked instructions$' "$R/AGENTS.md"
check "3. only an untracked AGENTS.md: the lines to add are suggested" out_has "claude --agent quartermaster"

R=$TMP/r3d
newrepo "$R"
mkdir -p "$R/ignored"
echo "ignored/" >"$R/.gitignore"
echo "# Ignored" >"$R/ignored/AGENTS.md"
commit_all "$R"
run "$R" "$R"
check "3. an ignored AGENTS.md does not count: both entry points are written" entry_points_installed "$R"

R=$TMP/r3e
newrepo "$R"
echo "# Instructions" >"$R/AGENTS.md"
ln -s AGENTS.md "$R/CLAUDE.md"
commit_all "$R"
run "$R" "$R"
check "3. a CLAUDE.md linked to AGENTS.md: the install goes ahead" rc_is 0
check "3. a CLAUDE.md linked to AGENTS.md: both are left as they were" is_clean_but_installed "$R"
check "3. a CLAUDE.md linked to AGENTS.md: the lines to add are suggested" out_has "claude --agent quartermaster"

# 4. An edited owned file is kept and reported, now and on the next run.
R=$TMP/r4
newrepo "$R"
run "$R" "$R"
commit_all "$R"
before=$(recorded_hash "$R" .claude/agents/scout.md)
echo "A local edit." >>"$R/.claude/agents/scout.md"
run "$R" "$R"
check "4. an edited owned file: exits 0" rc_is 0
check "4. an edited owned file is kept" grep -q '^A local edit.$' "$R/.claude/agents/scout.md"
check "4. an edited owned file is reported" out_has "edited since it was installed"
check "4. an edited owned file keeps its old hash in the record" test "$(recorded_hash "$R" .claude/agents/scout.md)" = "$before"
run "$R" "$R"
check "4. an edited owned file is still kept on the next run" grep -q '^A local edit.$' "$R/.claude/agents/scout.md"
check "4. an edited owned file is still reported on the next run" out_has "  .claude/agents/scout.md"
check "4. the report names the file to compare with" out_has ".claude/agents/scout.md (this version: $CLONE/agents/scout.md)"
run_input 'y
y
y
' "$R" "$R"
check "4. with no terminal, a y on the input does not overwrite an edited file" grep -q '^A local edit.$' "$R/.claude/agents/scout.md"

# 5. A file the installer never wrote is kept, and a kept rule means an
# incomplete install.
R=$TMP/r5
newrepo "$R"
mkdir -p "$R/.claude/agents" "$R/.claude/rules"
echo "The project's own raider." >"$R/.claude/agents/raider.md"
echo "The project's own rule." >"$R/.claude/rules/documentation.md"
printf -- '---\nname: scout\ndescription: The project'"'"'s own scout.\n---\n\nBody.\n' >"$R/.claude/agents/my-scout.md"
commit_all "$R"
run "$R" "$R"
check "5. a file never installed: exits 0" rc_is 0
check "5. a file never installed is kept" grep -q "^The project's own raider.\$" "$R/.claude/agents/raider.md"
check "5. a file never installed is reported" out_has "war-table did not install it"
check "5. a file never installed is not recorded" not_recorded "$R" .claude/agents/raider.md
check "5. a kept documentation rule is kept" grep -q "^The project's own rule.\$" "$R/.claude/rules/documentation.md"
check "5. a kept documentation rule makes the install incomplete" out_has "THE INSTALL IS INCOMPLETE"
check "5. an agent of the project with a War Table name is warned about" out_has 'my-scout.md declares the name "scout"'

# 6. An identical file missing from the record is adopted, not kept.
R=$TMP/r6
newrepo "$R"
mkdir -p "$R/.claude/agents"
cp "$CLONE/agents/scout.md" "$R/.claude/agents/scout.md"
commit_all "$R"
run "$R" "$R"
check "6. an identical file is adopted" out_has "adopt    .claude/agents/scout.md"
check "6. an identical file is not reported as kept" out_lacks "Kept, not overwritten"
check "6. an identical file is recorded" grep -q '^owned [0-9a-f]* .claude/agents/scout.md$' "$R/$REC"

# 7. A seed the project deleted does not come back, unless the record is lost.
R=$TMP/r7
newrepo "$R"
run "$R" "$R"
commit_all "$R"
git -C "$R" rm -q docs/PROGRESS.md docs/questions/.gitkeep
commit_all "$R"
run "$R" "$R"
check "7. a deleted seed does not come back" test ! -e "$R/docs/PROGRESS.md"
check "7. a deleted .gitkeep does not come back, and git status stays clean" is_clean "$R"
git -C "$R" rm -q "$REC"
commit_all "$R"
run "$R" "$R"
check "7. with the record lost, a deleted seed comes back" test -f "$R/docs/PROGRESS.md"
commit_all "$R"
git -C "$R" rm -q docs/PROGRESS.md
commit_all "$R"
run "$R" "$R"
check "7. with the record lost, a deleted seed comes back only once" test ! -e "$R/docs/PROGRESS.md"

# 8. A newer version that drops an owned file.
C2=$TMP/clone2
mkdir -p "$C2/.claude/rules" "$C2/.claude/war-table"
cp -R "$CLONE/bin" "$CLONE/agents" "$CLONE/seed" "$C2/"
cp "$CLONE/.claude/rules/documentation.md" "$C2/.claude/rules/"
cp "$CLONE"/.claude/war-table/*.md "$C2/.claude/war-table/"
R=$TMP/r8a
R2=$TMP/r8b
newrepo "$R"
newrepo "$R2"
run_with "$C2/bin/war-table" "$R" "$R"
check "8. a clone that is not a git checkout records the version unknown" grep -q '^version unknown$' "$R/$REC"
run_with "$C2/bin/war-table" "$R2" "$R2"
commit_all "$R"
echo "A local edit." >>"$R2/.claude/agents/recruit.md"
commit_all "$R2"
rm "$C2/agents/recruit.md"
before=$(recorded_hash "$R" .claude/agents/scout.md)
echo "A change in the newer version." >>"$C2/agents/scout.md"
echo "A change in the newer version." >>"$C2/agents/raider.md"
cp "$C2/agents/raider.md" "$R/.claude/agents/raider.md"
run_with "$C2/bin/war-table" "$R" "$R"
check "8. a dropped file that is unchanged: exits 0" rc_is 0
check "8. an owned file as installed is updated to the newer version" cmp -s "$C2/agents/scout.md" "$R/.claude/agents/scout.md"
check "8. ... and its recorded hash changes" test "$(recorded_hash "$R" .claude/agents/scout.md)" != "$before"
check "8. a file identical to the newer version but recorded with an older hash is adopted" out_has "adopt    .claude/agents/raider.md"
check "8. ... and nothing is reported as kept" out_lacks "Kept, not overwritten"
check "8. a dropped file that is unchanged is deleted" test ! -e "$R/.claude/agents/recruit.md"
check "8. a dropped file that is unchanged leaves the record" not_recorded "$R" .claude/agents/recruit.md
run_with "$C2/bin/war-table" "$R2" "$R2"
check "8. a dropped file that was edited is kept" grep -q '^A local edit.$' "$R2/.claude/agents/recruit.md"
check "8. a dropped file that was edited is reported" out_has "no longer shipped, but edited"

# 9. Refusals.
mkdir "$TMP/plain"
run "$TMP/plain" "$TMP/plain"
check "9. a folder that is not a git repository is refused" rc_fails
check "9. nothing is written into a folder that is not a git repository" test ! -e "$TMP/plain/.claude"
R=$TMP/r9
newrepo "$R"
mkdir "$R/sub"
run "$R/sub"
check "9. a subfolder of a git repository is refused" rc_fails
check "9. nothing is written into the subfolder or the repository" test ! -e "$R/sub/.claude" -a ! -e "$R/.claude"
git -c init.defaultBranch=main init -q "$HOME"
run "$HOME"
check "9. the home directory is refused" rc_fails
check "9. nothing is written into the home directory" test ! -e "$HOME/.claude"
ln -s "$HOME" "$TMP/home-link"
run "$TMP" "$TMP/home-link"
check "9. a symbolic link to the home directory is refused" rc_fails
run "$TMP" --dry-run /
check "9. / is refused" rc_fails
check "9. / is refused by name" out_has "refusing to install into /"
R=$TMP/r9b
newrepo "$R"
(unset HOME && cd "$R" && "$SH" "$INSTALLER" "$R") </dev/null >"$OUT" 2>&1
RC=$?
check "9. with HOME unset, the run stops" rc_fails
check "9. ... and says why" out_has "HOME is not set"
(cd "$R" && HOME='' "$SH" "$INSTALLER" "$R") </dev/null >"$OUT" 2>&1
RC=$?
check "9. with HOME empty, the run stops" rc_fails
(cd "$R" && HOME=home "$SH" "$INSTALLER" "$R") </dev/null >"$OUT" 2>&1
RC=$?
check "9. with HOME relative, the run stops" rc_fails
check "9. ... and nothing is written" test ! -e "$R/.claude"

# 10. An invalid record stops the run before anything is written or deleted.
R=$TMP/r10
newrepo "$R"
echo "A file of the project." >"$R/README.md"
echo "Outside." >"$TMP/sentinel.md"
mkdir -p "$R/.claude/rules"
echo "The project's own rule." >"$R/.claude/rules/documentation-project.md"
echo '{}' >"$R/.claude/settings.json"
run "$R" "$R"
commit_all "$R"
cp "$R/$REC" "$TMP/good-record"
h_settings=$(git -C "$R" hash-object --no-filters "$R/.claude/settings.json")
h_readme=$(git -C "$R" hash-object --no-filters "$R/README.md")
h_sentinel=$(git -C "$R" hash-object --no-filters "$TMP/sentinel.md")
h_rule=$(git -C "$R" hash-object --no-filters "$R/.claude/rules/documentation-project.md")
# bad_record LABEL LINE: add LINE to the good record and check the run stops.
bad_record() {
  { cat "$TMP/good-record" && echo "$2"; } >"$R/$REC"
  rm "$R/.claude/agents/scout.md"
  run "$R" "$R"
  check "10. a record holding $1 stops the run" rc_fails
  check "10. ... and says the record is not valid" out_has "is not valid"
  check "10. ... and nothing is written: a missing owned file stays missing" test ! -e "$R/.claude/agents/scout.md"
  check "10. ... and nothing is deleted" test -f "$TMP/sentinel.md" -a -f "$R/README.md" -a -f "$R/.claude/rules/documentation-project.md" -a -f "$R/.claude/settings.json"
  git -C "$R" checkout -q -- .
}
bad_record "an absolute owned path" "owned $h_sentinel $TMP/sentinel.md"
bad_record "an owned path with .." "owned $h_sentinel .claude/../../sentinel.md"
bad_record "an owned path outside .claude/" "owned $h_readme README.md"
bad_record "a project's own documentation rule" "owned $h_rule .claude/rules/documentation-project.md"
bad_record "an absolute seed path" "seed /etc/passwd"
bad_record "an unknown line" "delete README.md"
bad_record "a path listed twice" "$(grep '^owned .* .claude/agents/scout.md$' "$TMP/good-record")"
bad_record "a .claude/ file war-table never ships" "owned $h_settings .claude/settings.json"
bad_record "a file in a subfolder of .claude/agents/" "owned $h_settings .claude/agents/sub/x.md"
bad_record "a path that differs from a shipped one only by case" "owned $h_settings .claude/agents/Scout.md"
sed 's/$/'"$(printf '\r')"'/' "$TMP/good-record" >"$R/$REC"
run "$R" "$R"
check "10. a record with Windows line endings stops the run" rc_fails
check "10. ... and names the cause and the remedy" out_has ".claude/** -text"
check "10. ... and does not suggest removing the record" out_lacks "remove it"
git -C "$R" checkout -q -- .

# 11. A .claude or docs folder that is a symbolic link out of the project.
R=$TMP/r11a
newrepo "$R"
mkdir "$TMP/outside1"
ln -s "$TMP/outside1" "$R/.claude"
run "$R" "$R"
check "11. a .claude link out of the project is refused" rc_fails
check "11. nothing is written through the .claude link" test -z "$(ls -A "$TMP/outside1")"
check "11. nothing else is written in the project" test ! -e "$R/docs" -a ! -e "$R/CLAUDE.md"
R=$TMP/r11b
newrepo "$R"
mkdir "$TMP/outside2"
ln -s "$TMP/outside2" "$R/docs"
run "$R" "$R"
check "11. a docs link out of the project is refused" rc_fails
check "11. nothing is written through the docs link" test -z "$(ls -A "$TMP/outside2")"
check "11. nothing else is written in the project" test ! -e "$R/.claude" -a ! -e "$R/CLAUDE.md"

R=$TMP/r11c
newrepo "$R"
echo "Outside." >"$TMP/outside3.md"
mkdir -p "$R/.claude/agents"
ln -s "$TMP/outside3.md" "$R/.claude/agents/scout.md"
cp "$CLONE/agents/raider.md" "$R/raider-copy.md"
ln -s ../../raider-copy.md "$R/.claude/agents/raider.md"
mkdir -p "$R/docs"
ln -s "$TMP/outside4.md" "$R/docs/PROGRESS.md"
commit_all "$R"
run "$R" "$R"
check "11. a link at an owned path or a seed path: the install goes ahead" rc_is 0
check "11. a link at an owned path is kept and reported" out_has "keep     .claude/agents/scout.md (not a regular file"
check "11. nothing is written through a link at an owned path" grep -q '^Outside.$' "$TMP/outside3.md"
check "11. a link at an owned path is not recorded" not_recorded "$R" .claude/agents/scout.md
check "11. a link at an owned path is never adopted, even to an identical file" not_recorded "$R" .claude/agents/raider.md
check "11. nothing is written through a dangling link at a seed path" test ! -e "$TMP/outside4.md" -a -L "$R/docs/PROGRESS.md"

# 12. --dry-run writes nothing.
R=$TMP/r12
newrepo "$R"
run "$R" --dry-run "$R"
check "12. --dry-run exits 0" rc_is 0
check "12. --dry-run prints the plan" out_has "write    .claude/agents/scout.md"
check "12. --dry-run writes nothing" is_clean "$R"
run "$R" "$R"
commit_all "$R"
echo "A local edit." >>"$R/.claude/agents/scout.md"
rm "$R/docs/README.md"
git -C "$R" add -A
run "$R" --dry-run "$R"
check "12. --dry-run on an installed project changes nothing" test -z "$(git -C "$R" status --porcelain | grep -v '^[MD]  ')"

# 13. A project path with a space, reached through a link to the installer
# and with the project defaulting to the current directory.
R="$TMP/my project"
newrepo "$R"
mkdir "$TMP/bin"
ln -s "$INSTALLER" "$TMP/bin/war-table"
run_with "$TMP/bin/war-table" "$R"
check "13. a path with a space: exits 0" rc_is 0
check "13. a path with a space: every owned file is installed" all_owned_installed "$R"
commit_all "$R"
run_with "$TMP/bin/war-table" "$R"
check "13. a path with a space: a second run leaves git status clean" is_clean "$R"

# 14. A project's own documentation rule is never touched or recorded.
R=$TMP/r14
newrepo "$R"
mkdir -p "$R/.claude/rules"
echo "The project's own rule." >"$R/.claude/rules/documentation-project.md"
commit_all "$R"
run "$R" "$R"
check "14. a project's own documentation rule is left untouched" grep -q "^The project's own rule.\$" "$R/.claude/rules/documentation-project.md"
check "14. a project's own documentation rule is not in the record" not_recorded "$R" .claude/rules/documentation-project.md
check "14. the install writes only one rule file" test "$(ls "$R/.claude/rules")" = "documentation-project.md
documentation.md"

# 15. A root AGENTS.md that git ignores is an entry point all the same.
R=$TMP/r15
newrepo "$R"
echo "AGENTS.md" >"$R/.gitignore"
echo "My own agent instructions." >"$R/AGENTS.md"
cp "$R/AGENTS.md" "$TMP/agents-before"
commit_all "$R"
run "$R" "$R"
check "15. an ignored root AGENTS.md: exits 0" rc_is 0
check "15. an ignored root AGENTS.md is left as it was" cmp -s "$TMP/agents-before" "$R/AGENTS.md"
check "15. an ignored root AGENTS.md: no CLAUDE.md is written" no_root_entry_points "$R"
check "15. an ignored root AGENTS.md: the lines to add are suggested" out_has "claude --agent quartermaster"

# 16. A record never makes the installer delete through a link at one of the
# War Table's own folders: the run stops first.
R=$TMP/r16
newrepo "$R"
echo "A file of the project." >"$R/README.md"
run "$R" "$R"
commit_all "$R"
rm -rf "$R/.claude/agents"
ln -s .. "$R/.claude/agents"
echo "owned $(git -C "$R" hash-object --no-filters "$R/README.md") .claude/agents/README.md" >>"$R/$REC"
commit_all "$R"
run "$R" "$R"
check "16. a .claude/agents link inside the project stops the run" rc_fails
check "16. ... and says why" out_has ".claude/agents is a symbolic link"
check "16. ... and the file it leads to is never deleted" grep -q '^A file of the project.$' "$R/README.md"

# 17. A folder or a record that is a link out of the project.
R=$TMP/r17a
newrepo "$R"
mkdir "$TMP/outside5"
mkdir -p "$R/.claude"
ln -s "$TMP/outside5" "$R/.claude/agents"
run "$R" "$R"
check "17. a .claude/agents link out of the project is refused" rc_fails
check "17. nothing is written through the .claude/agents link" test -z "$(ls -A "$TMP/outside5")"
R=$TMP/r17b
newrepo "$R"
# An empty file outside, which would pass as an empty record.
: >"$TMP/outside6.txt"
mkdir -p "$R/.claude/war-table"
ln -s "$TMP/outside6.txt" "$R/$REC"
run "$R" "$R"
check "17. a record that is a link out of the project is refused" rc_fails
check "17. nothing is written through the record link" test ! -s "$TMP/outside6.txt"
check "17. nothing else is written in the project" test ! -e "$R/docs" -a ! -e "$R/CLAUDE.md"

# 18. The install-time placeholder in an owned file is copied as it is.
C4=$TMP/clone4
mkdir -p "$C4/.claude/rules" "$C4/.claude/war-table"
cp -R "$CLONE/bin" "$CLONE/agents" "$CLONE/seed" "$C4/"
cp "$CLONE/.claude/rules/documentation.md" "$C4/.claude/rules/"
cp "$CLONE"/.claude/war-table/*.md "$C4/.claude/war-table/"
echo "The token WAR_TABLE_INSTALLED_AT is replaced only in seeds." >>"$C4/.claude/war-table/README.md"
R=$TMP/r18
newrepo "$R"
run_with "$C4/bin/war-table" "$R" "$R"
check "18. an owned file holding the placeholder is copied as it is" cmp -s "$C4/.claude/war-table/README.md" "$R/.claude/war-table/README.md"
commit_all "$R"
run_with "$C4/bin/war-table" "$R" "$R"
check "18. ... and a re-run does not report it as edited" out_has "nothing to do"

# 19. The version recorded from a tagged clone, and the mark for changes.
C3=$TMP/clone3
mkdir -p "$C3/.claude/rules" "$C3/.claude/war-table"
cp -R "$CLONE/bin" "$CLONE/agents" "$CLONE/seed" "$C3/"
cp "$CLONE/.claude/rules/documentation.md" "$C3/.claude/rules/"
cp "$CLONE"/.claude/war-table/*.md "$C3/.claude/war-table/"
newrepo "$C3"
git -C "$C3" tag v9.9.9
R=$TMP/r19
newrepo "$R"
run_with "$C3/bin/war-table" "$R" "$R"
check "19. a tagged clone records its tag" grep -q '^version v9.9.9$' "$R/$REC"
check "19. ... and its full commit" grep -q "^commit $(git -C "$C3" rev-parse HEAD)\$" "$R/$REC"
commit_all "$R"
echo "An untracked file." >"$C3/untracked.txt"
run_with "$C3/bin/war-table" "$R" "$R"
check "19. a clone with uncommitted changes records the -dirty mark" grep -q '^version v9.9.9-dirty$' "$R/$REC"
commit_all "$R"
git -C "$C3" config status.showUntrackedFiles no
run_with "$C3/bin/war-table" "$R" "$R"
check "19. ... even when the clone's git hides untracked files" grep -q '^version v9.9.9-dirty$' "$R/$REC"

# 20. The record is replaced whole, through a temporary file beside it.
R=$TMP/r20
newrepo "$R"
run "$R" "$R"
check "20. a run leaves no temporary record behind" test ! -e "$R/$REC.tmp" -a ! -L "$R/$REC.tmp"
commit_all "$R"
: >"$TMP/outside7.txt"
ln -s "$TMP/outside7.txt" "$R/$REC.tmp"
rm "$R/docs/README.md"
git -C "$R" rm -q --cached "$REC"
rm "$R/$REC"
run "$R" "$R"
check "20. a temporary record that is a link is refused" rc_fails
check "20. nothing is written through the temporary record link" test ! -s "$TMP/outside7.txt"
check "20. ... and nothing else is written" test ! -e "$R/docs/README.md" -a ! -e "$R/$REC"

# A leftover temporary record that is a hard link to the record.
R=$TMP/r20b
newrepo "$R"
run "$R" "$R"
commit_all "$R"
grep -v '^seed docs/README.md$' "$R/$REC" >"$TMP/record-r20b"
cat "$TMP/record-r20b" >"$R/$REC"
ln "$R/$REC" "$R/$REC.tmp"
run "$R" "$R"
check "20. a temporary record hard-linked to the record: the run goes ahead" rc_is 0
check "20. ... and leaves no temporary record behind" test ! -e "$R/$REC.tmp"
check "20. ... and saves the whole record" grep -q '^seed docs/README.md$' "$R/$REC"
commit_all "$R"
run "$R" "$R"
check "20. ... which the next run reads as up to date" out_has "nothing to do"

# 21. --check ignores what is inside a code block, however its fences nest.
C6=$TMP/clone6
mkdir -p "$C6/.claude/rules" "$C6/.claude/war-table"
cp -R "$CLONE/bin" "$CLONE/agents" "$CLONE/seed" "$C6/"
cp "$CLONE/.claude/rules/documentation.md" "$C6/.claude/rules/"
cp "$CLONE"/.claude/war-table/*.md "$C6/.claude/war-table/"
{
  echo
  echo '````text'
  echo 'Inside: Q0998'
  echo '```'
  echo 'Still inside: Q0997'
  echo '````'
  echo
  echo 'Outside: D0999'
} >>"$C6/.claude/war-table/README.md"
(cd "$C6" && "$SH" bin/war-table --check) </dev/null >"$OUT" 2>&1
RC=$?
check "21. --check finds an ID after a four-backtick block" out_has "D0999"
check "21. ... and stops with a problem" rc_fails
check "21. ... and ignores the IDs inside the block" out_lacks "Q099"

# 22. An unreadable record stops the run with its own message.
R=$TMP/r22
newrepo "$R"
run "$R" "$R"
commit_all "$R"
if [ "$(id -u)" -eq 0 ]; then
  echo "SKIP: 22. an unreadable record (running as root, which can read it anyway)"
else
  chmod 000 "$R/$REC"
  run "$R" "$R"
  chmod 644 "$R/$REC"
  check "22. an unreadable record stops the run" rc_fails
  check "22. ... and says it cannot read the record" out_has "cannot read the install record"
  check "22. ... with no raw hashing error" out_lacks "cannot hash"
  check "22. ... and no raw shell error" out_lacks "Permission denied"
  check "22. ... and nothing is written" is_clean "$R"
fi

# 23. A link at one of the War Table's own folders stops the run, even when it
# stays inside the project; a docs folder that is a link inside it does not.
for d in .claude .claude/agents .claude/rules .claude/war-table; do
  R=$TMP/r23-$(echo "$d" | tr ./ __)
  newrepo "$R"
  mkdir -p "$R/elsewhere" "$R/$(dirname "$d")"
  echo "A file of the project." >"$R/elsewhere/keep.txt"
  ln -s "$(echo "$d" | sed 's|[^/]*/|../|g; s|[^/]*$||')elsewhere" "$R/$d"
  commit_all "$R"
  before=$(tree_sum "$R")
  run "$R" "$R"
  check "23. a first install with $d linked inside the project stops" rc_fails
  check "23. ... and says why" out_has "$d is a symbolic link"
  check "23. ... and nothing is written" test "$(tree_sum "$R")" = "$before"
  run "$R" --dry-run "$R"
  check "23. ... and --dry-run stops too" rc_fails
done
R=$TMP/r23-rerun
newrepo "$R"
run "$R" "$R"
commit_all "$R"
mv "$R/.claude/war-table" "$R/war-table-copy"
ln -s ../war-table-copy "$R/.claude/war-table"
rm "$R/docs/README.md"
before=$(tree_sum "$R")
run "$R" "$R"
check "23. a re-run with .claude/war-table linked inside the project stops" rc_fails
check "23. ... and nothing is written" test "$(tree_sum "$R")" = "$before"
R=$TMP/r23-docs-in-claude
newrepo "$R"
mkdir -p "$R/.claude"
ln -s .claude "$R/docs"
commit_all "$R"
before=$(tree_sum "$R")
run "$R" "$R"
check "23. a docs link into .claude/ stops the run" rc_fails
check "23. ... and says why" out_has "leads into the project's .claude folder"
check "23. ... and nothing is written" test "$(tree_sum "$R")" = "$before"
R=$TMP/r23-docs-linked
newrepo "$R"
mkdir "$R/documentation"
ln -s documentation "$R/docs"
commit_all "$R"
run "$R" "$R"
check "23. a docs folder linked inside the project still installs" rc_is 0
check "23. ... and the seeds land where it leads" test -f "$R/documentation/README.md"
commit_all "$R"
run "$R" "$R"
check "23. ... and a re-run has nothing to do" out_has "nothing to do"

# 24. A file a version drops is deleted only when git tracks it.
C7=$TMP/clone7
mkdir -p "$C7/.claude/rules" "$C7/.claude/war-table"
cp -R "$CLONE/bin" "$CLONE/agents" "$CLONE/seed" "$C7/"
cp "$CLONE/.claude/rules/documentation.md" "$C7/.claude/rules/"
cp "$CLONE"/.claude/war-table/*.md "$C7/.claude/war-table/"
R=$TMP/r24a
R2=$TMP/r24b
newrepo "$R"
newrepo "$R2"
echo ".claude/" >"$R2/.gitignore"
commit_all "$R2"
run_with "$C7/bin/war-table" "$R" "$R"
run_with "$C7/bin/war-table" "$R2" "$R2"
rm "$C7/agents/recruit.md"
for r in "$R" "$R2"; do
  case $r in
    "$R") how="untracked" ;;
    *) how="ignored" ;;
  esac
  run_with "$C7/bin/war-table" "$r" "$r"
  check "24. a dropped file that git does not track ($how): exits 0" rc_is 0
  check "24. ... it is kept" test -f "$r/.claude/agents/recruit.md"
  check "24. ... the plan says why" out_has "kept because git does not track it"
  check "24. ... the report says what to do" out_has "add it to git and run war-table again"
  check "24. ... the record keeps its line" grep -q '^owned [0-9a-f]* .claude/agents/recruit.md$' "$r/$REC"
  before=$(tree_sum "$r")
  run_with "$C7/bin/war-table" "$r" "$r"
  check "24. ... a second run says the same" out_has "kept because git does not track it"
  check "24. ... and changes nothing" out_has "Done. Nothing changed."
  check "24. ... not even the record" test "$(tree_sum "$r")" = "$before"
done
git -C "$R" add .claude/agents/recruit.md
run_with "$C7/bin/war-table" "$R" "$R"
check "24. once git tracks it, the dropped file is deleted" test ! -e "$R/.claude/agents/recruit.md"
check "24. ... and its line leaves the record" not_recorded "$R" .claude/agents/recruit.md

echo
echo "$PASSED passed, $FAILED failed (installer run with $SH)."
[ "$FAILED" -eq 0 ]
