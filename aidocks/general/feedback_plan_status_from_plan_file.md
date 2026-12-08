---
name: feedback_plan_status_from_plan_file
description: Report a plan's status from the plan file itself, not its MEMORY.md index line, which can go stale; when a plan's status changes, update both (2026-12-07)
metadata:
  type: feedback
---

On 2026-12-07, during a rescan, Claude told the dev the controls plan was "partly built". That came from its stale MEMORY.md line. The plan file had said COMPLETE since 2026-11-16. The dev asked what it meant, then said: "Please fix your memmories". Four more index lines were stale the same way (end of run, obstacles, run and pause status, all said BUILT while their files said COMPLETE), and the pause status plan's own description still said BUILT. All were fixed.

**Why:** MEMORY.md holds one-line summaries, and they drift when only the plan file gets updated. Repeating a stale status makes the dev think work is unfinished.

**How to apply:** before telling the dev a plan is open, partly built or unfinished, read the Status line and description in that plan's file. Whenever a plan's status changes, update its description, its Status line and its MEMORY.md line together. See [[feedback_plans_record_qna]].
