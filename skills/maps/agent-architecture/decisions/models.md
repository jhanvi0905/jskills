# Model per role (two-way)

| Role | Choice |
|---|---|
| Lead or planner | Strongest model |
| Parallel worker | Cheaper model, eval-checked |
| Triage or routing | Smallest model that passes the routing eval |
| Heavy work with large results | Cheaper subagent returning a bounded summary |

Baseline: one model everywhere. **Decided by:** Q7, Q10. **Flips if:** cost per successful task is too high, or difficulty is mixed.

## Encode as
- Model per role lives in one config file; a test fails if a role has no entry, so no model name is hard-coded elsewhere (lint).
