# Context technique (two-way)

| Symptom or need | Technique | Cost |
|---|---|---|
| Loses the plan on long tasks | Write: plan or todo file re-read each step | A file to maintain |
| Window fills with old tool output | Compress: context editing or summarisation | Lost detail |
| Subtasks pollute the lead's reasoning | Isolate: subagents returning condensed summaries | Extra calls |
| Many tools or documents, task needs a slice | Select: retrieval, tool selection, skills | Selection can miss |
| Cost or latency jumped after a prompt change | Stable prefix, append-only, deterministic serialisation (KV-cache) | Discipline in prompt changes |
| Large files or logs needed | Reference by handle, load on demand (ADK artifacts) | A handle store |

Baseline: none of these until a symptom appears, except a plan file for any run over a few minutes.

**Decided by:** Q6, Q4, Q7.

## Encode as
- Plan or todo state lives in a run-state field, written each step.
- One function builds the prompt prefix; a snapshot test catches accidental changes that would break caching.
