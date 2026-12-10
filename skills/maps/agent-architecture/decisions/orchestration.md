# Orchestration layer (one-way)

| Option | Gains | Costs |
|---|---|---|
| Plain code with direct LLM API calls | You own prompts and control flow; no lock-in; easiest to read and debug | You build durable state, retries, approvals and step tracing yourself |
| Orchestration framework (LangGraph Graph API, ADK Workflow, Microsoft Agent Framework workflows) | Durable state, approvals that pause and resume, retries, step-level tracing and rerun, mixed fixed and agentic steps | A dependency; its abstractions to learn and to debug through |

Choose a framework if any of these is yes: durable state, approvals that pause and resume, retries on failing tools, step-level tracing or rerun, a mix of fixed and agentic steps, maintained as a product across clients or a team, agent steps or approvals on the committed roadmap. A fixed path still may need a framework: edges chosen by code, logic in the framework-free core (foundations). If a coding agent will write and maintain most of the code, lean framework: its fixed structure narrows the ways agent-written code can go wrong, and agents copy its conventions instead of inventing their own. Either way, own your prompts and control flow and understand the code under the framework.

**Decided by:** Q1, Q6, Q9, Q11, Q15, Q10, and who writes the code. **Flips if:** approvals or long runs land on the roadmap (to framework); the team would rather build and own those features (to plain code).

## Keep it changeable
Confine every framework import to one orchestration module, with the business logic in the framework-free core (foundations). Then swapping framework, or dropping it, touches one module: a two-way door.

## Encode as
- Framework: pin its version; only the orchestration module may import it (import rule), so business logic stays testable without it.
- Plain code: one run-loop module owns state, retries and resume; nothing else calls the model directly (import rule).
