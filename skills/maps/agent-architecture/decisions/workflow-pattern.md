# Workflow pattern (two-way)
Only open if autonomy includes workflow steps.

| Option | Use when | Pitfall | ADK | LangGraph |
|---|---|---|---|---|
| Sequential pipeline | Clear linear stages | Errors propagate; validate between stages | ADK 2.0 `Workflow` edges (SequentialAgent is deprecated from adk-python 2.1) | Ordered edges |
| Router | Each request goes to one specialist | Routing depends on precise descriptions | LlmAgent with sub_agents | Router |
| Fan-out / gather | Independent tasks, latency, several views | Needs a merge rule; quota spikes | ParallelAgent, unique output_key | Send / Router |
| Generator-critic | Criteria are pass/fail | Needs exit condition, cap and fallback | LoopAgent | Loop edge |
| Iterative refinement | Qualitative polish | Always set max_iterations | LoopAgent, escalate | Loop with limit |

**Decided by:** Q2, Q8. Pass/fail criteria → generator-critic with an exit key; qualitative → refinement with max_iterations.

## Encode as
- Every loop takes a required `max_iterations` and an exit condition; a test drives it to the cap and checks the fallback.
- Fan-out needs a declared merge function; a test feeds conflicting branch results.
