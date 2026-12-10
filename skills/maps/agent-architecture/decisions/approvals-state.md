# Approvals and state (one-way)

| Option | Gains | Costs | Fits when |
|---|---|---|---|
| No approval, in-memory state | Simplest | Lost on crash or deploy; no human gate | Reads only, runs of seconds |
| Approval gate + durable checkpointer (database-backed) | Irreversible actions wait for a person; runs survive deploys and crashes; replay and fork from any step | A store to run; approval UX to build | Irreversible writes, money or sensitive data (Q3, Q10), runs over minutes (Q6) |
| + long-running harness: initializer session, progress file, JSON feature list, one feature per session, end-to-end test before marking done | Work spanning hours or sessions stays on track | More machinery | The agent's own work spans hours or sessions (Q6). Waiting days on a counterparty is not this: that is a pending approval or pending reply row in the durable store |

Where approvals go: LangChain `after_model` middleware or `interrupt`; ADK callbacks packaged as plugins. Never an in-memory checkpointer in production. Approvals must survive deploys; rainbow deployments once agents run mid-task in production.

Fault tolerance with approvals-state: per-step retry policy, timeout and error handler (LangGraph `retry_policy` and `timeout` on `add_node`, graph-wide `set_node_defaults` from 1.2), and foundations's idempotency keys because retries and resumes re-run nodes. Stop conditions everywhere.

**Decided by:** Q3, Q6, Q10, Q1. **Flips if:** actions become irreversible or touch money or sensitive data; runs exceed minutes or must survive deploys.

## Encode as
- Tool registry tags each tool `auto` or `needs_approval`; a test fails if any tool that sends, pays or deletes is `auto`.
- Production config refuses an in-memory checkpointer at startup.
- Every node declares a retry policy and timeout; a check fails on a node without them.
- A test kills a run mid-approval, restarts, and checks the approval is still pending.
