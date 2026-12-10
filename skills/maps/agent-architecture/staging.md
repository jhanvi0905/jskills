# Staging

Give the MVP, then the triggers. Each trigger must be observable: an eval result, a trace pattern, a volume, a requirement change. A feature with neither evidence nor a committed roadmap item is listed as a trigger, never built.

| Start with | Trigger to move on | Add | Decision |
|---|---|---|---|
| Direct call or workflow | Inputs vary so much the branches keep multiplying | Single agent with tools | autonomy |
| Single agent, few tools | Tool-selection errors rise, or the prompt holds too many specialist instructions | Curate tools; skills loaded on demand | tools |
| Single agent | Research no longer fits one context window, or parallel latency is required | Supervisor + subagents (readers only) | topology |
| No approval step | Actions become irreversible or touch money or sensitive data | interrupt or approval + durable checkpointer | approvals-state |
| In-memory state | Runs exceed minutes or must survive deploys | Database checkpointer, durable execution | approvals-state |
| No long-term memory | Returning users repeat themselves across sessions | Long-term store, scoped namespace | memory |
| Simple profile memory | Contradictions or stale facts appear | Consolidation, collection, revisions | memory |
| One model everywhere | Cost per successful task too high, or difficulty is mixed | Routing: small model for triage, strong for lead | models |
| Single session | Work spans hours or sessions | Long-running harness: progress file, feature list | approvals-state |
| Own agents only | Need another team's or vendor's agent | A2A | tools |
| Few tools loaded directly | Tool definitions crowd the context before the user speaks | Code mode through a tool gateway | tools |
| Prompt instructions inline | The same procedure recurs across agents or teams | Skill with an owner, spec, tests and telemetry | tools |
| Least agency + approvals | Agent reads untrusted content and acts without review | Registered persona, intents, constraints; prompt provenance on privileged actions | guardrails |
| Registered intents | Autonomy grows; more agents and teams | Runtime intent guards in shadow mode, then enforced; per-agent calibration; red teaming | guardrails |
