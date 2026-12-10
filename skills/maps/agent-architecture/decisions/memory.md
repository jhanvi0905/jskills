# Memory (two-way)

| Need | Technique |
|---|---|
| Resume a workflow after a crash | Short-term: thread state via checkpointer (approvals-state) |
| Facts must carry across sessions | Long-term store, namespaced per user or customer |
| What kind | Semantic (facts), episodic (past actions), procedural (instructions, skills) |
| Writing during the turn adds latency | Background generation (e.g. Vertex Memory Bank) |
| Profile contradicts itself | Consolidation step (add, update, delete) or split profile into a collection |
| Must explain where a memory came from | Memory revisions |
| Untrusted input reaches memory | Validate writes, scope by identity, keep revisions (OWASP ASI06) |

Baseline: no long-term memory. **Decided by:** Q6, Q5, Q13. **Flips if:** returning users repeat themselves across sessions.

## Encode as
- Memory writes require a namespace key (type-level); a validator runs before every write.
- A cross-user test reads with one identity and checks no other identity's memory appears.
