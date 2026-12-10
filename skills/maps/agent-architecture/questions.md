# Question map

Each question lists its likely answers and what each answer does to the board: **decides** (moves a decision to decided or leaning), **rules out** (removes an option), **flags** (adds a foundation, a risk or a hand-off). Questions marked *(code)* can often be answered by reading the repo.

Ask order when nothing is known: Q1, Q16, Q3, Q2, Q6, Q13, Q15, Q10, Q4, Q5, Q8, Q7, Q9, Q11, Q12, Q14. Skip any question already answered by the restatement or the code. Each answer is recorded on the board in the user's words.

| # | Question | Answer | Decides | Rules out | Flags |
|---|---|---|---|---|---|
| Q1 | **Stage and scope.** Prototype, MVP, pilot, production or scaling? First use case, and scope in 6-12 months? | Prototype | autonomy lowest rung; orchestration plain code leaning | Pre-built memory, extra agents | Tracing only if cheap |
| | | MVP or pilot | orchestration per its rules; foundations schemas and tracing | | Evals hand-off |
| | | Production or scaling | foundations all foundations; approvals-state durable state | In-memory state | Rainbow deploys if mid-task runs |
| | | Roadmap item already sold or signed | Treat it as a requirement now | "Later" for that item | |
| Q2 | **Task shape.** Can the steps be written down today, or do they depend on what the agent finds? Single step? | Single step | autonomy direct call | Agents, frameworks | |
| | | Steps known and stable | autonomy workflow; workflow-pattern open | Multi-agent | |
| | | Depends on findings | autonomy single agent | Pure workflow | Stop conditions |
| | | Mixed | autonomy per step; orchestration framework leaning | | |
| Q3 | **Reads or writes.** Mostly read, research, review, or does it write: records, messages, money, code? Are writes reversible? | Mostly reads | topology parallel readers allowed | | |
| | | Writes, reversible | topology one writer | Parallel writers | foundations idempotency keys |
| | | Writes, irreversible | approvals-state approval + durable checkpointer | In-memory state | guardrails open; foundations idempotency |
| Q4 | **Breadth.** One domain or several? How many tools? Separate security boundaries or owning teams? *(code)* | One domain, few tools | topology single agent; tools direct tools | | |
| | | Several domains or boundaries | topology supervisor + subagents | | |
| | | Another team's or vendor's agent | tools A2A | | |
| | | Dozens of tools | tools curate, skills, or code mode | Loading all tools | |
| Q5 | **User in the loop.** Does a person talk to it during the run? Preconditions (verify identity before billing)? | Converses throughout, staged unlocks | topology handoffs | | memory short-term memory |
| | | No conversation | topology supervisor if multi | Handoffs | |
| Q6 | **Duration.** Seconds, minutes, hours, or across sessions or days? | Seconds | approvals-state in-memory allowed | | |
| | | Minutes | approvals-state durable checkpointer; context plan file | In-memory in production | |
| | | Hours or across sessions | approvals-state long-running harness; memory long-term leaning | | orchestration framework leaning |
| Q7 | **Budget.** Latency target, daily volume, cost ceiling per task. | Tight latency | workflow-pattern fan-out only for latency; models small triage model | Multi-agent unless parallel | |
| | | Tight cost | models routing; tools code mode if many tools | Multi-agent by default | Cost per successful task metric |
| | | Generous | No constraint | | |
| Q8 | **Dependencies.** Do subtasks need each other's results? | Independent | workflow-pattern fan-out; topology supervisor possible | | Merge rule |
| | | Dependent | workflow-pattern sequential; topology single | Fan-out | |
| Q9 | **Stack.** ADK / Vertex, LangGraph / LangChain, Azure Foundry, or framework-agnostic? Existing state store? *(code)* | ADK | orchestration ADK Workflow; topology sub_agents vs AgentTool | | Check ADK version (sources.md) |
| | | LangGraph | orchestration Graph API; approvals-state interrupt + checkpointer | | |
| | | Agnostic | orchestration plain code leaning, unless orchestration's yes-list applies | | |
| | | Existing store (Postgres etc.) | approvals-state checkpointer in that store | New infrastructure | |
| Q10 | **Stakes.** What does a wrong action cost? Who must approve what? | Low | guardrails least agency | | |
| | | Money, data, trust | approvals-state approval gate; models strongest lead | | pass^k evals hand-off |
| Q11 | **Team.** What can the team build and maintain: languages, frameworks, on-call? *(code)* | Small, no framework experience | orchestration plain code leaning unless Q1/Q6 need durability | | Managed services |
| | | Knows a framework | orchestration that framework if orchestration needs one | | |
| Q12 | **Data maturity.** Is there a clean source of truth for what the agent needs? | Yes | | | |
| | | No, or scattered definitions | | | Hand off to knowledge-retrieval-design before closing topology |
| Q13 | **Actions and manipulation risk.** What actions can it take? What untrusted content does it read (web, PDFs, email, tool results)? What would an authorised but steered action cost? | Reads no untrusted content | guardrails least agency | | |
| | | Reads untrusted, a human reviews actions | guardrails least agency + approvals | | |
| | | Reads untrusted and acts without review | guardrails persona, intents, constraints; autonomy/orchestration code-chosen edges | Free-form tool choice on privileged actions | Prompt provenance; memory validate memory writes |
| Q14 | **Intents.** Can its purpose be written as permitted intents and constraints ("never send documents outside the company")? | Yes | guardrails registered intents | | |
| | | No | | | Narrow the scope or add approvals until it can |
| Q15 | **Lifespan and dependencies.** One-off script or a product run for months across clients, tiers or a team? What's committed? Which APIs, databases or MCP servers does it call, and how do they fail? *(code)* | One-off | orchestration plain code | Framework, foundations tenant isolation | |
| | | Product across clients or team | orchestration framework leaning; foundations all foundations | | |
| | | Flaky external APIs | approvals-state retries, timeouts, error handlers | | foundations idempotency |
| Q16 | **Actions, tools and approvals.** For each action the agent may take, which tool performs it, and does it need approval? | Every action has a tool, and each tool does one kind of thing | tools: registry as listed | | |
| | | An action has no tool | | Building without it | Add the tool before the slice that needs it |
| | | A tool both reads and commits (e.g. processes and accepts an offer) | approvals-state: split it into a read tool and an approval-gated commit tool | One tool for both | |
