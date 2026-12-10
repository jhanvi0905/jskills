# Tools and integration (two-way)

| Option | Use when |
|---|---|
| Few tools loaded directly | Default |
| Curated, namespaced tools; skills loaded on demand | Tool-selection errors rise, or the prompt holds too many specialist instructions |
| Code mode: scripts call tools through a gateway | Dozens of tool definitions load into every session (Uber: 100+ descriptions cost 50,000-70,000 tokens before the user spoke) |
| MCP | The other side is a tool or data source |
| A2A (Agent Card) | The other side is another team's or vendor's agent |

Per step: deterministic → script; missing knowledge → skill; heavy with big results → cheaper subagent with a bounded summary.

Tool design: consolidate endpoints, namespace them, return names not UUIDs, paginate and truncate, actionable errors, poka-yoke arguments.

**Decided by:** Q4, Q7, Q15.

## Encode as
- One tool registry is the single source of tools; a check enforces namespacing and a budget on tool count or definition tokens.
- Tool errors are typed and each carries the action to take next; a test samples them.
