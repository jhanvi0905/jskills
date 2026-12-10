---
name: plan-slices
description: "Cuts an agreed direction into thin end-to-end slices, each verifiable on its own and small enough for one fresh session, starting with the thinnest slice that touches real behaviour. Use after /propose."
disable-model-invocation: true
---

# Plan slices

Plan the next few slices, not the whole system. Each slice teaches you something the next one uses.

## Steps

1. **Skip it if it's small.** One or two files with an obvious approach: say so and go straight to `/build-slice`.
2. **First slice: thinnest real path.** One end-to-end path that does something the user can see or measure (for the cash-flow agent: read real payables, forecast, show the shortfall). Guardrails it needs come with it; guardrails it doesn't touch wait. It also settles the foundations every later slice will copy: how money, IDs, time and errors are represented.
3. **Write two or three slices, no more,** to `docs/work/<slug>/slices.md`. For each: what it builds, the decision record IDs it relies on, what it depends on, and acceptance criteria as `WHEN <situation> THE SYSTEM SHALL <observable result>`. Each criterion must fail before the slice is built: read only the code a criterion touches to check that.
4. **Name the boundary each slice may hit** (a default whose trigger it could fire). That is where `/decide-at-boundary` runs.
5. **Stop.** Show the slices; building starts on the user's go, one slice at a time with `/build-slice`. After each slice, re-plan the next ones from its report and `docs/work/<slug>/status.md`.

**Done when** the first slice has criteria that fail today.
