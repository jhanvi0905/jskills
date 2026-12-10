# Sources

Figures and product facts used by this skill, with the date they were last checked. Re-check anything older than three months before stating it as current. "Checked" dates below are when they entered the original skill; replace each with the date you re-verify it.

## Figures

| Claim | Source | Checked |
|---|---|---|
| Multi-agent research beat single-agent by 90.2% on an internal eval and used about 15x chat tokens; token usage explained 80% of BrowseComp variance | Anthropic, multi-agent research system | before 2026-12-10 |
| Generator-verifier, smart-friend escalation and manager-child delegation work; parallel-writer swarms don't yet | Cognition, Apr 2026 | before 2026-12-10 |
| Keep group chat to three or fewer agents | Microsoft | before 2026-12-10 |
| Stateful patterns save 40-50% of calls on repeat requests | LangChain | before 2026-12-10 |
| 5,000+ skills, 1M+ invocations a month; MCP tool definitions 50,000-70,000 tokens before code mode; explicit intents and constraints the most effective agent-security mitigation | Uber, Nov 2026 | before 2026-12-10 |

## Product facts

| Fact | Source | Checked |
|---|---|---|
| ADK 2.0 added the graph `Workflow`; adk-python 2.1 tells SequentialAgent users to move to it | Google ADK release notes | before 2026-12-10 |
| LangGraph `retry_policy` and `timeout` on `add_node`; graph-wide `set_node_defaults` from 1.2 | LangGraph docs | before 2026-12-10 |
| Start with direct LLM API calls (Anthropic); you may not need a framework without these features (LangChain); try simpler patterns first (Microsoft); own your prompts and control flow (HumanLayer 12-factor) | Vendor guidance | before 2026-12-10 |

## Skills as software (Uber, Nov 2026)

Use when D9 or a staging trigger points at skills.

- A folder with SKILL.md plus optional scripts and references, loaded in three stages: name and description always (~100 tokens), body on run (under 500 lines), scripts and references on demand.
- Governance tiers: domain (one peer approval + CI), core (owning team, platform review), always-on (~100 skills for everyone). One Git repo gives owner, review, history.
- Write the spec first (goal, outputs, required and forbidden tool actions, target agents and models); compile SKILL.md and test prompts from it; recompile when models change. Lint: numbered single-objective steps, concrete commands with result checks, an error-recovery table.
- Remove words as models improve; retire skills a better model makes unnecessary.
- Biggest wins come from skills that supply knowledge the agent can't find (warehouse-query skill: without it, 13% more tool calls, 6x tool errors, 31% longer).
- Cost levers: deterministic steps as code; cheaper subagent workers returning bounded summaries (one skill -46% per call); inject small always-needed results at load time (-32%, one turn removed); move polling to a cheap background agent (notification turns were about a third of spend in the costliest sessions); code mode instead of loading every MCP tool. Measure each skill after each change.
- Feedback: an always-on papercut skill lets agents report friction (tried, expected, happened, suggested fix); human rejections such as blocked PRs join the eval set; OpenTelemetry usage events per skill and version, no prompt text.

## Security by design (Uber, Nov 2026)

Use with D10.

- Core threat: an agent manipulated into an unintended action while user, agent, tool and every API call are legitimately authorised. Authorisation alone doesn't catch it.
- Three layers: before deployment (behavioural contract, supply-chain vetting, registry of identity, owner, persona, intents, constraints, risk tier); runtime (check prompts and proposed actions against persona, intents, constraints, user context, session history); continuous (unified traces, replay, threat modelling, red teaming feeding back into guardrails).
- Guards run in the execution path under a latency budget: small specialised local models in parallel; calibrate per agent by risk tier.
- Prompt provenance or evidence chaining ties privileged actions back to what the user asked.
- Shadow mode and traffic replay measure false blocks and allows before enforcing. Automate onboarding: friction creates bypass pressure.
