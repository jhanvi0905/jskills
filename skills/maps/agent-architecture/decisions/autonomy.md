# Autonomy rung (two-way, once orchestration is set)
Pick the lowest rung that works: direct model call → workflow → single agent with tools → multi-agent. This sets autonomy only, not the framework (that is orchestration).

| Option | Gains | Costs | Fits when |
|---|---|---|---|
| Direct model call | Cheapest, fastest, easy to test | No tools, no steps | Single step: classify, summarise, translate (Q2) |
| Workflow (code decides the path) | Predictable, testable, cheap; no edges to unauthorised actions, which limits prompt injection | Branches multiply when inputs vary | Steps can be written down and stay the same across inputs (Q2) |
| Single agent with tools | Handles inputs that vary; one context, one writer | Less predictable; needs evals and stop conditions | Steps depend on what the agent finds (Q2) |
| Multi-agent | Parallel reading, work bigger than one context, separate security boundaries | About 15x chat tokens (Anthropic); coordination failures | Q4 several domains or boundaries, Q8 independent subtasks, or too big for one window |

Decide per step, not per system: model decides → agent step; code decides → deterministic step; a person decides → human gate. Agent steps suit unstructured input (emails) and subjective work (drafting).

**Decided by:** Q2, Q4, Q8, Q7. **Flips if:** inputs vary so much the branches keep multiplying (move up); traces show the agent following the same path every time (move down).

## Encode as
- Code-decided steps pick the next edge from a structured output (an enum), never from free text; a test covers every enum value.
- Each step is labelled agent, code or human in one place, so a reviewer can see where the model has freedom.
