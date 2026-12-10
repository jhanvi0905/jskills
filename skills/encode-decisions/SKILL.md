---
name: encode-decisions
description: "Turns recorded decisions into structure the next agent can't undo by accident: seams, types, config, guards, lint and tests, each seen failing for the right reason and citing its record ID. Use after /record-decision."
disable-model-invocation: true
---

# Encode decisions

A decision written only in a document is followed until an agent misses it. Put it in the code, and keep it easy to change on purpose.

## Steps

1. **List what to encode:** each new or superseded record in `docs/decisions/`, with its card's **Encode as**. Encode only what the current slice touches; the rest waits for the slice that needs it.
2. **Check the assumptions the card makes** (one choke point for tool calls, an installed framework, a database). If the code doesn't have them yet, build the smallest version or say what is missing.
3. **Pick the highest rung that works:** a seam that keeps the decision changeable, then structure (one owner per state, one way per task), then types, then config plus a guard, then a lint or check whose error names the fix, then a test. Prose in AGENTS.md last, only for judgement. Encode trust and bookkeeping; never hard-code rules about meaning.
4. **See it fail for the right reason.** Break the rule with a one-line change and run the check: it must fail on its own assertion, not on an import error, a missing module or a side effect. A check that passes with nothing to check is not done. Save the failing output.
5. **Make it pass** with the smallest change. Save the passing output.
6. **Cite the record:** test names and check messages carry its ID (`test_outbound_tools_need_approval_D0002`).
7. **Superseded records:** delete or rewrite the checks that enforced the old decision in the same change.
8. **Rule table** in AGENTS.md: one line per rule: rule, record ID, enforcer.
9. **Stage, don't commit.** One concern per change; commit on the user's go.

**Done when** every record the current slice touches has an enforcer seen failing for the right reason, then passing.

## Reply

A table: record ID, rule, rung, enforcer, fail line, pass line. Then what couldn't be encoded and why.
