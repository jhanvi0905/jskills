---
name: build-stage
description: "Build one slice inside a brief the user approved: its criteria, the decisions it must respect, the files it may touch and a size budget. Tests first, stop at anything new, then update the shape map and the status file. Use after /plan-stages, once per slice."
disable-model-invocation: true
---

# Build stage

Build one slice, no more, in a way the user can still explain afterwards. The brief is the fence. Anything outside it is a decision, not a step.

## Files it uses

- `docs/work/<slug>/S<n>.md`: the brief for slice n, then its report.
- `docs/work/<slug>/status.md`: where the change stands. At most ten lines.
- `docs/shape.md`: one page for the whole repo: the modules, which one owns which state, how the main flow runs, and the decision IDs each part serves.

## Steps

1. **Read where we are.** Read `status.md` and `docs/shape.md` if they exist, and say in two lines which slice this is and what the last one left open.
2. **Write the brief** in `S<n>.md`, about 15 lines:
   - What the slice does, in one sentence a user would recognise.
   - Acceptance criteria as `WHEN <situation> THE SYSTEM SHALL <observable result>`, copied from `/plan-stages`.
   - The decision IDs it must respect.
   - **Foundations it introduces:** money, IDs, time, units, errors. Name the type for each now. Every later slice copies what this one does.
   - **May touch** and **may create:** files and modules. Every new module gives the reason an existing one can't hold it.
   - **Budget:** about 300 lines of non-test code and at most 2 new modules unless the brief says otherwise.
   - **Out of scope:** what this slice leaves alone.

   Show it and stop. Building starts on the user's go.
3. **Red.** Write a test for each criterion. Add only the empty functions or types the tests need to import, so each test fails on its own assertion, not on an import error. Save the failing output.
4. **Green, one criterion at a time.** Write the smallest code that passes it, then move to the next. Reuse what exists before adding anything.
5. **Stop and report instead of pushing through when:**
   - the work needs a file, module or dependency outside the brief;
   - it would go over budget;
   - a default's trigger from the design doc fires;
   - a test could only pass by weakening it;
   - the same fix has failed twice.

   Say which one, with the evidence. Either the user amends the brief, or they run `/decide-at-boundary`.
6. **Tidy while green.** Remove dead code, duplication and stubs nothing calls. Run all the tests.
7. **Update `docs/shape.md`.** Add or change only what this slice changed, and keep it to one page. If the slice changed where state lives or how the main flow runs, say so first in the report.
8. **Prove it.** Read [../prove-it/SKILL.md](../prove-it/SKILL.md) and follow it for this slice's criteria. Anything NOT VERIFIED is fixed now, inside this slice, and proven again.
9. **Report** at the end of `S<n>.md`:
   - Each criterion: its test result and its proof verdict, with the evidence file.
   - Size: lines added and removed in code and in tests (`git diff --stat`), and modules added with their reason.
   - Shape change: the `docs/shape.md` diff, or "none".
   - Decisions touched, by ID.
   - **Needs your eyes:** what the tests don't prove, and any assumption made, each with what would show it wrong.
10. **Write `status.md`:** the current slice and its state, the next slice, defaults close to their trigger, and open questions.
11. **Stage, don't commit.** The user reviews the report and the diff and commits.

**Done when** every criterion passes its test and is VERIFIED on the real path, the report and `status.md` are written, and `docs/shape.md` matches the code.

## Hand-off

The user reviews the report. The next slice starts again from step 1. A mistake found in review that could happen again goes into code with `/encode-decisions`, at the highest rung that works.
