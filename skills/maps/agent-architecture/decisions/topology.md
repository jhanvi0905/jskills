# Topology: how agents divide the work (two-way)
Only open if autonomy is single agent or multi-agent.

| Option | Gains | Costs | Fits when | ADK | LangGraph / LangChain |
|---|---|---|---|---|---|
| Single agent with tools | One context, simplest; often the right enterprise default (Microsoft) | Context fills; many instructions compete | Default | LlmAgent | create_agent |
| Supervisor + subagents | Parallel domains and research; lead stays clean | One extra call per request | Several domains (Q4), parallel reading (Q8) | AgentTool | Subagents, Deep Agents task tool |
| Handoffs | Capabilities unlock in stages; user talks throughout | Bouncing loops | User converses throughout and preconditions are staged (Q5) | transfer_to_agent, sub_agents | Handoffs, Command; often one agent with middleware |
| Hierarchical | Goal bigger than one context window | Deep nesting; start shallow | Very large goals | Nested sub_agents | Subgraphs |
| Group chat | Auditable debate or consensus | Keep to three agents or fewer; needs a completion test | Need a recorded debate | Custom | Custom |
| Magentic (task ledger) | Open-ended work with a plan a human reviews | Slow, stalls, cost hard to predict | Path unknown and a human must review the plan | Custom | Custom |

Sub-rules:
- **One writer.** If more than one agent would change the same artefact, keep one writer; others research or review. Parallel-writer swarms still lack adoption (Cognition 2026).
- **ADK sub-agent vs AgentTool:** needs conversation history and back-and-forth → sub-agent (transfer); discrete and reusable → AgentTool.
- **Skills before more agents:** if the problem is too many instructions or tools rather than parallel work, load skills on demand before splitting into agents.
- **Subagent briefs** carry objective, output format, tool and source guidance, boundaries.

**Decided by:** Q3, Q4, Q5, Q8, Q10. **Flips if:** research no longer fits one window or parallel latency is required (to supervisor); tool-selection errors rise (to skills first, then split).

## Encode as
- One writer: the tool registry gives write tools to one agent only; a test over the registry fails if two agents hold the same write tool.
- Subagent briefs are a typed template with required fields (objective, output format, sources, boundaries).
