---
id: "B0005"
area: Installer
summary: "The comment that lists the installer's plan actions omits `overwrite` and `kept`."
priority: C4
foundBy: Assayer
createdAt: 2026-12-19T09:22:50Z
---

# The comment listing the plan actions omits overwrite and kept

## Impact

A person who reads the installer to learn what a plan line can be misses two actions. Nothing runs differently. It is a gap in a comment, and the workaround is to read `ask_files`.

## Details

The final Gauntlet of the installer series found this.

The comment above `add_plan` in `bin/war-table` lists the actions a plan line can start with, from `write` to `suggest`. The function `ask_files` turns each `ask` into `overwrite`, when the person agrees, or `kept`, when they do not or there is no terminal to ask on. The rest of the script handles both: `apply_plan` writes on `overwrite`, and the record and the final report handle `kept`. The comment lists neither.

## Proposed fix

Add two lines to the comment, in the style of the others: `overwrite`, an `ask` the person agreed to overwrite, and `kept`, an `ask` that is kept. No decision is needed. The file is the installer, so the change belongs with a change to the installer.
