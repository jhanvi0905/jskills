---
name: maps
description: "Decision maps for /propose and /diagnose: expert knowledge for specific kinds of systems, as decisions, questions, staging and sources. Knowledge only, no steps."
disable-model-invocation: true
---

# Maps

A map holds what an expert knows about one kind of system. It has no steps: `/propose`, `/decide-at-boundary` and `/diagnose` run it. They open a map's `index.md` directly, and the index links each card directly, so a card is always one step from the file that names it. Cards load one at a time, when their decision is being worked.

This file is for writing and maintaining maps. When a map is ready, add it to the table in `../propose/SKILL.md`.

## Maps

| Map | Use when | Kind |
|---|---|---|
| [agent-architecture](agent-architecture/index.md) | Designing an AI agent or agentic workflow, or a major change to one | decisions |
| knowledge-retrieval (to convert) | Choosing RAG, chunking, stores, or a knowledge layer for agents | decisions |
| agent-eval (to convert) | Deciding how to prove an agent or RAG system works | decisions |
| agent-diagnosis (to convert) | A built agent is failing or degrading | tree, run by /diagnose |

A change can use several maps. An ordinary feature often uses none.

## Format

```
<map>/
  index.md            one line per card: name, door, needed at (stage), decided by
  questions.md        question → answer → decides / rules out / flags
  decisions/<name>.md   one card per decision, named not numbered
  staging.md          start with → trigger → add
  sources.md          figures and product facts with the date checked
```

Every card has the same sections:

- **Options**: a table of option, gains, costs, fits when. The first option is the simplest baseline.
- **Decided by**: the question ids.
- **Door**: one-way or two-way.
- **Flips if**: the observable fact that reopens it.
- **Keep it changeable** (optional): the seam that turns a one-way door into a two-way one.
- **Encode as**: how each likely choice becomes structure in the code (type, config, guard, test, lint), so the next agent can't undo it by accident. Leave judgement about meaning to the model and to evals; encode only trust and bookkeeping.
