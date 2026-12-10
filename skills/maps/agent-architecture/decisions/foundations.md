# Foundations (one-way)
A checklist, not a choice between options (the one card exempt from two options), decided up front for the committed roadmap.

| Foundation | Needed when | Cost if added late |
|---|---|---|
| Canonical schemas for the data agents pass and store | Always beyond prototype | Migrating every stored record and prompt |
| Tracing (OpenTelemetry GenAI spans, one agent name per agent) | MVP onward | No baseline to compare against; failures can't be attributed |
| Idempotency key on every side effect | Any write (Q3) with retries or resumes | Duplicate charges, messages or records on retry |
| Tenant isolation | More than one customer or team (Q1, Q15) | Data leaks between tenants; a rewrite of every query |
| Framework-free core: schemas, rules, gates, templates, tool functions as plain tested modules; framework nodes stay thin | Always | Business logic locked inside framework nodes, untestable |

**Decided by:** Q1, Q3, Q15.

## Encode as
- Schemas: typed models (Pydantic or Zod) at every boundary; parse external data on entry, trust internal types after.
- Tracing: a test that every tool call emits a span carrying the agent name.
- Idempotency: every outbound tool takes a required `idempotency_key`; a test sends the same key twice and checks one effect.
- Tenant isolation: every query function requires `tenant_id`; a test calls one without it and expects failure.
- Framework-free core: an import rule (lint or dependency check) stops the core package importing the framework.
