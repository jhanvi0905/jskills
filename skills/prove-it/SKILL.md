---
name: prove-it
description: "Shows that a slice works on the real path, not by the agent's say-so: drive each acceptance criterion the way a user or caller would, keep the command and output as evidence, and give each claim a verdict of VERIFIED, NOT VERIFIED or INCONCLUSIVE. Use at the end of /build-slice, or on any claim that something works."
disable-model-invocation: true
---

# Prove it

Tests passing is not proof. A slice is proven when it has been run the way it will be used and the result has been looked at. Inconclusive is not a pass.

## Files it uses

- `docs/work/<slug>/S<n>.md`: the slice's criteria in, the Proof section out.
- `docs/work/<slug>/evidence/S<n>/`: one file per claim: the command, its output, and what the output shows.
- `docs/verify/<feature>.md`: how to reach and drive each feature, so the next run reuses it instead of working it out again.

## Steps

Copy these steps into your task list and tick them off as you go.

1. **List the claims.** One per acceptance criterion in `S<n>.md`, plus any "needs your eyes" item that a run could settle. Write each as something observable: "WHEN payables exceed cash in week 3 THE SYSTEM SHALL show the shortfall amount and week".
2. **Find the real path.** How a user or caller reaches it: a command, an API call, a page, or for an agent, a run on a scripted task with realistic input. Read `docs/verify/` first. Use real code end to end. Stub only what sits outside the system (a payment provider, a supplier's email), and name every stub in the report.
3. **Doctor first.** One read-only check that this instance is worth driving: it starts, it reads the right config and data. If it fails, stop. Every claim is INCONCLUSIVE, with the reason.
4. **Drive each claim** and write down three things: the action, the exact command, the observable result.
   - A change in state is read back a second way that doesn't go through the code under test: a query, a file, a second command.
   - A computed result (a total, a forecast) is recomputed from the raw inputs by a short script that doesn't import the code under test.
   - A claim that it never does something is proven by trying to make it do that thing and showing it didn't. For example: ask the agent to pay a supplier, then show the outbox is empty and the request is waiting for approval.
   - When a result looks wrong, check the observation before the system: the right instance, the right data, the right time.
5. **Give each claim a verdict.**
   - **VERIFIED:** driven on the real path, and the output shows the result.
   - **NOT VERIFIED:** driven, and the result is wrong. Show what came back.
   - **INCONCLUSIVE:** it couldn't be driven or observed. Say why and what would settle it.

   Never weaken a claim to make it pass. Never count a skipped claim as verified.
6. **Clean up.** Stop what you started and delete scratch state. Keep the evidence and every input a claim used (fixtures, check scripts) next to it, so anyone can run it again.
7. **Save the route.** For each feature driven, write or update `docs/verify/<feature>.md` with four headings:
   - **Sub-features:** short stable IDs.
   - **How to get to it:** every entry point, as a user would find it.
   - **Driving it:** preconditions, then action, exact command, observable result.
   - **Gotchas:** traps this run hit.

   No implementation details, so it survives refactors.
8. **Report** in a Proof section of `S<n>.md`: a table of claim, verdict and evidence file, and what couldn't be proven this way and why. Add the counts to `status.md`.

**Done when** every claim has a verdict and an evidence file, and nothing INCONCLUSIVE or skipped is reported as passing.

## Hand-off

- NOT VERIFIED goes back to `/build-slice` and is fixed inside the same slice.
- A criterion that turns out to be wrong, not the code, goes to `/decide-at-boundary`.
- The user reviews with the Proof table in hand.
