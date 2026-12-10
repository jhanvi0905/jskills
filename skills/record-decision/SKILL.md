---
name: record-decision
description: "Writes the one full record of a decision, with an ID that the design doc, tests, commits and PRs cite. Use when /propose or /decide-at-boundary settles a choice that is hard to reverse, surprising, or a real trade-off."
disable-model-invocation: true
---

# Record decision

The record is the only place a decision is written in full. The design doc, AGENTS.md, tests and commits cite its ID and never repeat it.

## When a record is worth writing

Only if the decision is hard to reverse, surprising to a newcomer, or a real trade-off. Defaults with triggers stay as one line in the design doc until they're decided.

## Steps

1. Number it: the next free `D-NNNN` in `docs/decisions/`. Map cards have names (`approvals-state`), records have numbers, so the two never look alike.
2. Fill [template.md](template.md) from the card: decision, the facts that settled it in the user's words, options with gains and costs, what we give up, cost to change later, flips if, how it is enforced, proven by.
3. Show it and write it to `docs/decisions/D-NNNN-<slug>.md` on the user's go.
4. Put one line in the design doc: the decision in a few words and its ID.

**Done when** the record names its flip condition and the design doc cites its ID.

A record is never edited to change the decision. A new record supersedes it, and the old one gets `Status: superseded by D-NNNN`.
