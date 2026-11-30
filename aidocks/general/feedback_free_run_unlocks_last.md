---
name: feedback_free_run_unlocks_last
description: free run must always be the last mode to unlock; any new mode opens before it
metadata:
  type: feedback
---

Free run is always the last mode a player unlocks. A new mode must open before it.

**Why:** the dev (2026-11-29, planning Rhythm run): "When would it be unlocked? I always want free run to unlock last." Free run is the sandbox reward for getting through the rest of the game.

On hold (dev, 2026-11-29): "Make the mode menu full open, just for now." Every mode is open from the start, so the rule applies again whenever mode unlocks come back.

**How to apply:** free run opens with insane, after 5 hard endless runs (free_mode_unlocked(), freerun.nvgt). Place any new mode's unlock earlier in the chain (easy opens medium and timed runs, medium opens hard), and keep free run last in the mode menu too. Related: [[project_manual_step_mode_plan]], [[project_unlock_announcements_plan]].
