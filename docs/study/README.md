# Design studies

Design studies are written before the work they study begins, and each one is merged to `master` before that work starts.
Work that spans more than one pull request needs a study, and work that fits in one pull request needs none.
Both humans and AI agents read them. For the other docs, see the [docs index](../README.md).

Naming, front matter and writing conventions are defined in [.claude/rules/documentation.md](../../.claude/rules/documentation.md).
A study sets out a request, what exists today, the approach, the split into small changes and the decisions the work needs. A [Scout](../design/0011-scout.md) writes it for a large topic, or the Quartermaster for a small one. It leaves when its series lands, in the last pull request of that series.

## Index

| ID | Title | Description | Created At | Updated At |
| --- | --- | --- | --- | --- |
| [S0001](S0001-war-table-installer.md) | War Table installer | How a command on the Commander's PATH installs and updates the War Table in any project, what it writes there, what must become portable in this repo first, and how the work splits into pull requests. | 2026-12-19T04:45:40Z | 2026-12-19T06:23:14Z |
