# Guardrails (one-way once the agent acts on untrusted content)

| Option | Gains | Costs | Fits when |
|---|---|---|---|
| Least agency + approvals | Simple | Doesn't catch an authorised action steered by untrusted content | Agent doesn't read untrusted content, or a human reviews every action |
| Registered persona, permitted intents and constraints, prompt provenance on privileged actions | The most effective mitigation (Uber) | Less flexibility; intents to write and maintain | Agent reads untrusted content (web, PDFs, email, tool results) and acts without review (Q13) |
| + runtime intent guards (shadow mode, then enforced; per-agent calibration; red teaming) | Catches manipulation at scale | Latency budget; small specialised guard models in parallel | Autonomy grows; more agents and teams |

Guardrails live in hooks (LangChain middleware; ADK callbacks as plugins). On fixed routes, code picks the edge from structured outputs so untrusted content can't steer which tool runs. Guardrails reduce risk; they don't remove it.

**Decided by:** Q13, Q14, Q3, Q10. **Flips if:** the agent starts reading untrusted content and acting without review.

## Encode as
- Permitted intents and constraints live in a config file; a guard function checks every proposed tool call against them before it runs.
- Privileged actions carry a provenance field pointing to the user request that caused them.
- A red-team regression test feeds a manipulative input (for example a counter-offer that tries to change the payee) and expects the guard to block.
