# Design docs

Design docs describe what the system in this repo is and how it works.
Both humans and AI agents read them. For the other docs, see the [docs index](../README.md).

Naming, front matter, splitting and writing conventions are defined in [.claude/rules/documentation.md](../../.claude/rules/documentation.md).

## Index

| ID | Title | Description | Created At | Updated At |
| --- | --- | --- | --- | --- |
| [0001](0001-architecture.md) | Architecture | What the War Table is, the parts it is made of and how they fit together, with the master diagram of the whole process. Start here. | 2026-12-17T06:21:02Z | 2026-12-19T07:03:10Z |
| [0002](0002-process.md) | Process | An overview of the process the war party follows, from the Commander's request to the end of a series, with the rules that span every stage. | 2026-12-18T06:27:47Z | 2026-12-19T05:08:27Z |
| [0003](0003-studies-and-decisions.md) | Studies and decisions | How work starts, how a request is split and, when its work spans more than one pull request, written up as a design study, and how each decision it needs is ranked, settled, attacked and recorded through the chain of command. | 2026-12-18T06:27:47Z | 2026-12-19T05:23:32Z |
| [0004](0004-build-and-review.md) | Build and review | How a change is built, handed back and reviewed, how findings are rated F1 to F4 and validated, and how review rounds end. | 2026-12-18T06:27:47Z | 2026-12-18T06:40:36Z |
| [0005](0005-pull-request-and-merge.md) | Pull request and merge | How a reviewed change becomes a pull request, which checks it runs, what the proof mark is, why only one pull request is ready at a time, and what happens when a check fails. | 2026-12-18T06:27:47Z | 2026-12-18T06:40:36Z |
| [0006](0006-end-of-a-series.md) | End of a series | What happens when the last change of a series has merged, with the final Gauntlet and the Recruit's trial in parallel, and how what they find reaches the backlog. | 2026-12-18T06:27:47Z | 2026-12-18T06:40:36Z |
| [0007](0007-records.md) | Records | The records a project keeps for the War Table, who writes each and when it changes, how IDs stay unique across branches, how design documents stay true, and how the state is rebuilt after a restart. | 2026-12-18T06:27:47Z | 2026-12-19T05:29:27Z |
| [0008](0008-commander.md) | Commander | The human the War Table works for, what they do and decide, what comes back to them, and what they never have to do. | 2026-12-18T06:27:12Z | 2026-12-18T06:56:22Z |
| [0009](0009-war-party.md) | War party | The team of Claude agents that does the work, who starts whom, and the rules every agent shares. | 2026-12-18T06:27:12Z | 2026-12-18T06:56:22Z |
| [0010](0010-quartermaster.md) | Quartermaster | The one long-running session that talks to the Commander, plans and hands off the work, handles git and pull requests, and keeps the records. | 2026-12-18T06:27:12Z | 2026-12-19T05:08:27Z |
| [0011](0011-scout.md) | Scout | The agent that reads the project and researches a large topic, then writes its design study, so that the Quartermaster does not have to. | 2026-12-18T06:27:12Z | 2026-12-19T05:08:27Z |
| [0012](0012-forgemaster.md) | Forgemaster | The agent that builds one change in its own worktree: code, tests and documentation together, with helpers for routine jobs. | 2026-12-18T06:26:38Z | 2026-12-18T06:56:22Z |
| [0013](0013-journeyman.md) | Journeyman | The helper that makes routine edits for a Forgemaster, such as the same clear change in many places. | 2026-12-18T06:26:38Z | 2026-12-18T06:56:22Z |
| [0014](0014-apprentice.md) | Apprentice | The helper that searches the project and runs commands for a Forgemaster, and returns the answer instead of the raw material. | 2026-12-18T06:26:38Z | 2026-12-18T06:56:22Z |
| [0015](0015-proofmaster.md) | Proofmaster | The main reviewer: is this what was asked for, does it work, and has the documentation kept up. It also reviews docs-only changes alone, re-reviews fixes and attacks decisions. | 2026-12-18T06:26:38Z | 2026-12-18T06:40:36Z |
| [0016](0016-raider.md) | Raider | The reviewer who asks how a change can be broken, or broken into, covering security and unusual cases. | 2026-12-18T06:26:38Z | 2026-12-18T06:40:36Z |
| [0017](0017-assayer.md) | Assayer | The agent with two distinct jobs: reviewing a change for soundness, tests and simplicity, and, as a fresh instance, validating other reviewers' findings. | 2026-12-18T06:26:38Z | 2026-12-18T06:40:36Z |
| [0018](0018-recruit.md) | Recruit | The agent that tries what a finished series added, as a first-time user would, and reports the snags it meets. | 2026-12-18T06:26:38Z | 2026-12-18T06:40:36Z |
| [0019](0019-models-effort-and-cache.md) | Models, effort and cache | How the model, the effort level and the cache duration of each agent in the war party are chosen, and who chooses them. | 2026-12-18T06:56:22Z | 2026-12-19T06:14:25Z |
| [0020](0020-documentation-system.md) | Documentation system | How a project's documents are organized for the War Table, from the entry points to the decision ledgers, why each is shaped the way it is, and what carries over to every project. | 2026-12-19T04:24:59Z | 2026-12-19T06:14:25Z |
| [0021](0021-agent-files.md) | Agent files | The file that turns each role of the war party into an agent Claude Code can run, how it is written from the design docs, what its front matter holds, and why agents are bounded by instruction alone. It also covers the war party's guide, which is derived in the same way. | 2026-12-19T04:27:38Z | 2026-12-19T06:14:25Z |
| [0022](0022-installer.md) | Installer | How the war-table command installs the War Table into a project and updates it there, what it writes and never touches, how a re-run decides for each file, the install record, the safety limits, and how the installer is checked. | 2026-12-19T06:14:25Z | 2026-12-19T07:40:03Z |
