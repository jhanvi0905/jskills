---
name: decide-at-boundary
description: "Makes a design decision at the moment the build reaches it, from what the code and runs now show: a default's trigger fired, a slice crosses a new boundary, or an earlier decision looks wrong. Use instead of planning ahead."
disable-model-invocation: true
---

# Decide at boundary

The best time to decide is when you can see what you're dealing with. This is where decisions get made, and remade.

## When it runs

- A default's trigger fired (from `docs/design/<slug>.md`).
- The current slice needs something new: a second agent, memory, a new store, a new external action.
- Evidence says an earlier decision is wrong: a failing eval, a trace pattern, a cost or latency number, the user changed their mind.

## Steps

1. **Name the decision and why now,** in one line, with the evidence: the trigger, the trace, the number, the failing check. No evidence, no reopening.
2. **Load only that card:** open the map's `index.md` (for example [../maps/agent-architecture/index.md](../maps/agent-architecture/index.md)), then that one card, each in full. With no map, write the card here.
3. **Show what we know now that we didn't before:** what the built slices, runs and evals showed. Prefer measured facts over the original assumptions.
4. **Options:** keep the current choice, and at least one real alternative. For each: gains, costs, and **cost to change** (what code, data and records it touches). If a spike would settle it, propose it with its cost.
5. **Prefer a seam.** If the change can go behind an interface so the next change is cheap too, do that.
6. **Decide with the user** (one question, with a recommendation).
7. **Record it.** Read [../record-decision/SKILL.md](../record-decision/SKILL.md) and follow it for a new record; if it replaces one, the old record is marked superseded, never edited. Update the design doc's line and trigger.
8. **Re-encode.** Read [../encode-decisions/SKILL.md](../encode-decisions/SKILL.md) and follow it for what changed: new checks seen failing for the right reason, old checks for the replaced decision deleted.

**Done when** the slice can continue and the record, design doc and checks agree.
