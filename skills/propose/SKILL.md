---
name: propose
description: "Agrees the direction of a change and settles only what blocks the first slice: restate it, read the repo, decide the frontier with the user, default everything else with a trigger. Use at the start of any change bigger than a small fix."
disable-model-invocation: true
---

# Propose

Decide as little as possible now. Settle what the first slice can't start without, keep everything else open behind a default, and let the build show what's true.

## Rules

1. **No verdict without a fact.** Every decision names the fact that settled it. If the user can't answer, state the assumption and the answer that would flip it.
2. **Settle the frontier only.** Decide now: one-way doors the first slice touches, and anything unsafe to get wrong even in a prototype. Everything else takes its baseline default, written as one line with the trigger that reopens it. No question, no card.
3. **Turn one-way doors into two-way doors where it's cheap.** Before deciding a one-way door, ask whether a seam (an interface, an adapter module, a config value) would let it change later. If yes, put it behind the seam and treat it as two-way.
4. **Depth follows the stage.** Prototype: only what's unsafe to get wrong. MVP: plus the foundations. Production: the full map.
5. **Widen before narrowing** on each decision you do settle: at least two real options, one the simplest baseline, with gains, costs, and what the winner gives up.
6. **Prototype before debating.** If a run can settle a question, propose the run with its cost instead of asking.
7. **Ask in rounds.** Questions that have a clear recommended answer go together in one numbered list; "yes" accepts them all, and the user can change any by number. A real trade-off, where you'd want the user's judgement, gets its own message. Never ask what the code answers. Under about 250 words a message.

## Steps

1. **Restate** the change in two or three sentences: who it's for, what it does, what changes when it succeeds, the smallest version that meets it, and the stage. Stop until the user confirms.
2. **Read the repo.** Query `graphify-out/` first if it exists. Note facts with file paths.
3. **Pick maps:** zero, one or several, and say which and why in one line. An ordinary feature usually needs none. With no map, the decisions are the choices this change forces that are hard to reverse, surprising, or a real trade-off.

   | Map | Use when |
   |---|---|
   | [agent-architecture](../maps/agent-architecture/index.md) | Designing an AI agent or agentic workflow, or a major change to one |

   Read the map's `index.md` in full. It links every card directly; open a card only when its decision is being worked, and read it in full.
4. **Sort the decisions** into three lists and show them:
   - **Frontier:** settle now (rules 2 and 4).
   - **Defaults:** baseline plus trigger, one line each.
   - **Fixed:** constraints that can't change in this setting (an environment, a contract, a user's standing choice). Record them; don't ask about them.
5. **Settle the frontier** one question at a time, using the map's `questions.md`. When two facts conflict, name them, show both options, and ask the one question that decides it; if the conflicting facts are fixed, record how the design honours both.
6. **Close each frontier decision:** read [../record-decision/SKILL.md](../record-decision/SKILL.md) and follow it, with the card filled in for this case. The record holds the full card; nothing else repeats it.
7. **Write the design** to `docs/design/<slug>.md`, at most about 400 words, because every later session reads it: the direction, the frontier decisions (one line each with their record ID, never the card), the defaults with triggers (one line each), the fixed constraints, and the first slice.

**Done when** the first slice can start without another decision.

## Hand-off

`/encode-decisions` for the recorded decisions, then `/plan-slices` with the first slice. Later decisions are made by `/decide-at-boundary` when the build reaches them or a trigger fires.

## Check before quoting

Figures and product facts come from the map's `sources.md` with dates; re-check anything older than three months. Mark each claim as read this session, from sources.md, or from memory.
