# agent-architecture

One card per decision, loaded only when that decision is being worked. **Needed at** says the earliest stage where /propose settles it; before that it is a default with a trigger.

| Card | Door | Needed at | Decided by |
|---|---|---|---|
| [approvals-state](decisions/approvals-state.md) | one-way | prototype, if any action is irreversible | Q3, Q16, Q6, Q10, Q1 |
| [guardrails](decisions/guardrails.md) | one-way once it acts on untrusted content | prototype, if it reads untrusted content and acts | Q13, Q14, Q3, Q10 |
| [orchestration](decisions/orchestration.md) | one-way, two-way behind a seam | MVP | Q1, Q6, Q9, Q11, Q15, Q10, who writes the code |
| [foundations](decisions/foundations.md) | one-way | MVP | Q1, Q3, Q15 |
| [autonomy](decisions/autonomy.md) | two-way | first slice (lowest rung by default) | Q2, Q4, Q8, Q7 |
| [tools](decisions/tools.md) | two-way | first slice | Q16, Q4, Q7, Q15 |
| [topology](decisions/topology.md) | two-way | boundary: default single agent | Q3, Q4, Q5, Q8, Q10 |
| [workflow-pattern](decisions/workflow-pattern.md) | two-way | boundary | Q2, Q8 |
| [context](decisions/context.md) | two-way | boundary: default none | Q6, Q4, Q7 |
| [memory](decisions/memory.md) | two-way | boundary: default none | Q6, Q5, Q13 |
| [models](decisions/models.md) | two-way | boundary: default one model | Q7, Q10 |
