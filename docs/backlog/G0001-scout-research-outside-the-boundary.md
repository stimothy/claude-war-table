---
id: "G0001"
area: Design
summary: The Scout doc lets the Scout read outside sources on its topic, but the shared boundary rule in the war party doc does not list research outside the project among what is allowed.
priority: C3
foundBy: Quartermaster
createdAt: 2026-12-19T04:33:35Z
---

# Scout research is not in the boundary rule

## Impact

A Scout that follows both documents cannot tell whether it may look beyond the project, for example on the web, to research how a problem is usually solved.
It may skip research its study needs, or do research the boundary seems to forbid.
The impact is limited: the Scout can say in its reply what it would have needed from outside the project, and the Quartermaster can ask the Commander.
The Scout's agent file, `agents/scout.md`, carries both instructions as the design docs give them.

## Details

[Scout](../design/0011-scout.md#what-it-is-given-and-what-it-reads) lists "outside sources on the topic" among what the Scout reads, and says it researches "beyond" the project when the topic needs it.
The [boundary](../design/0009-war-party.md#the-boundary) in the war party doc says that no agent reads or searches anything outside the project unless the Commander said so, and lists what is allowed at the edge. Research outside the project is not on that list.
The boundary's stated reason is to keep agents out of the Commander's other projects and to keep unapproved programs off their computer, which suggests it is about the computer and not about reading public sources, but neither document says so.

What is wanted is one rule that both documents agree on.

## Proposed fix

- Add research of public sources on a study's topic to the allowed edge cases in the boundary, and say in the Scout doc that this is what "outside sources" means. Update `agents/scout.md` and the shared rules in the other agent files in the same change.
- Or drop outside sources from the Scout doc, so that a need for them goes to the Commander as work outside the project. This is simpler but would make studies of unfamiliar topics weaker.
