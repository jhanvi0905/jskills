# jskills

My skills for Claude Code and Cursor, to set up repositories and ship code with precision.

They follow how I like to work with an agent: a proposal before any code, one decision at a time with the fact behind it, evidence instead of claims, and the simplest version first. Structure for trust and bookkeeping (types, gates, hooks, tests) goes into the code. Judgement about meaning stays with the model and gets measured with evals.

The part I care most about is traceability. A decision gets one record with an ID like `D-0004`. The design doc, the test that enforces it, the commit and the PR all cite that ID, so you can follow any line of the PR back to why it exists.

## Install

```bash
git clone https://github.com/jhanvi0905/jskills.git ~/jskills
~/jskills/scripts/link-skills.sh           # dry run: prints what it would link
~/jskills/scripts/link-skills.sh --apply   # links each skill into ~/.claude/skills and ~/.cursor/skills
```

The skills are symlinks, so `git pull` updates them. The script never replaces a folder or link it didn't make: if a name is taken, it says so and leaves it alone. To remove only what it added:

```bash
~/jskills/scripts/link-skills.sh --uninstall --apply
```

## How it's organized

Four groups. The folder is flat, one folder per skill, because that is what Claude Code and Cursor load.

**1. One entry point.** A router you type at the start of a session. It picks a playbook for the task (feature, small change, bug, agent design) and runs the other skills in order, stopping where you need to decide. *Not built yet.* Until then you type each step yourself.

**2. The work, in order.** Each skill does one step and leaves something you can check.

| Skill | Status | Use it when | Leaves behind |
|---|---|---|---|
| [`/propose`](skills/propose/SKILL.md) | built | Starting any change bigger than a small fix. Agrees the direction and settles only what the first slice can't start without. Everything else gets a default and the trigger that would reopen it. | `docs/design/<slug>.md` |
| [`/plan-stages`](skills/plan-stages/SKILL.md) | built | The direction is agreed. Cuts the next two or three thin slices, each with acceptance criteria that fail today. | Slices with `WHEN ... THE SYSTEM SHALL ...` criteria |
| [`/build-stage`](skills/build-stage/SKILL.md) | built | Building one slice inside a brief you approve: its criteria, the decisions it must respect, the files it may touch and a size budget. Tests first, and it stops at anything outside the brief. | Code and tests, a slice report (what passed, size, what needs your eyes), an updated one-page `docs/shape.md`, and `status.md` for the next session |
| [`/decide-at-boundary`](skills/decide-at-boundary/SKILL.md) | built | The build reaches something new: a default's trigger fired, a second agent, a new store, or a number that says an earlier choice was wrong. Won't reopen anything without evidence. | A new or superseding record |
| [`/prove-it`](skills/prove-it/SKILL.md) | built | Showing the slice works on the real path, not by the agent's say-so. `/build-stage` runs it before you review; you can also run it on any claim. Each claim is VERIFIED, NOT VERIFIED or INCONCLUSIVE, and inconclusive is not a pass. | An evidence file per claim, a Proof table in the slice report, and `docs/verify/<feature>.md` so the next run knows how to drive it |
| `/fresh-review` | planned | Reviewing the change in a new session against its spec, the repo's standards and its decision records. | Review findings |
| `/open-pr` | planned | Opening the PR: why, what changed, the decision IDs it carries, the evidence, the blast radius. Never merges. | The PR |

**3. Decisions.** These make the traceability work.

| Skill | Status | Use it when |
|---|---|---|
| [`/record-decision`](skills/record-decision/SKILL.md) | built | A choice is hard to reverse, surprising, or a real trade-off. Writes it once to `docs/decisions/D-NNNN-<slug>.md`; everything else cites the ID. A record is never edited, only superseded. |
| [`/encode-decisions`](skills/encode-decisions/SKILL.md) | built | A recorded decision should be enforced in code: a seam, a type, a guard or a test, each seen failing for the right reason before it passes, and named with the record ID. |

**4. Knowledge.** [`maps`](skills/maps/SKILL.md) holds what an expert knows about one kind of system: the questions worth asking, one card per decision (options, cost to change later, the fact that would flip it), what to start with at each stage, and dated sources. No steps; the skills above load one card at a time when that decision is being worked. An ordinary feature uses no map.

| Map | Status | For |
|---|---|---|
| [agent-architecture](skills/maps/agent-architecture/index.md) | built | AI agents and agentic workflows: approvals, guardrails, orchestration, tools, topology, memory, models |
| knowledge-retrieval | planned | RAG, chunking, stores, knowledge layers |
| agent-eval | planned | Proving an agent or RAG system works |
| agent-diagnosis | planned | A built agent that is failing or degrading |

## A change, start to finish

```
/propose an agent that watches our payables and warns the finance lead a week
before we run short of cash. it can draft emails to suppliers but never send
them on its own.
```

`/propose` restates the change and waits for you to confirm. It sorts the decisions into the few it needs now (anything that sends or pays is hard to undo, so approvals are one), the defaults it takes with their triggers ("single agent until one context can't hold the work"), and the fixed constraints. It asks about the first list one question at a time, each with a recommended answer. Each settled decision becomes a record, and `/encode-decisions` turns it into a test named after it.

`/plan-stages` then picks the thinnest real path: read the payables, forecast, show the shortfall. You build that, and the next decision gets made when the build reaches it.

## Where it stands

The first five skills were tested once, on a cash-flow agent. That run produced a design doc, four decision records and 15 guardrail tests, each seen failing then passing, and no forecasting code, because nothing built the slice. `/build-stage` and `/prove-it` were written for that gap and haven't been run yet. Next is `/open-pr`, then the router.

All skills run only when you type them. One typed skill can't call another, so for now, where a skill hands off, you type the next one.

## Credits

Built after studying Matt Pocock's [skills](https://github.com/mattpocock/skills), Lauren Tan's [pstack](https://github.com/cursor/plugins/tree/main/pstack) and Garry Tan's [gstack](https://github.com/garrytan/gstack). From Pocock: decisions made at seams, one at a time, and the split between skills you type and knowledge they draw on. From Lauren: a router with playbooks, a "done" you can check before starting, and rules pushed into code before prose. From gstack: one step per skill across the whole path to shipping, and measuring a skill against no skill at all.

## License

MIT
