---
name: project_powerup_rhythm_fix_after_3_3
description: A known rhythmic steps bug (Slow Motion and Rush Hour shift the beat by 50 ms at once, tripping or scuffing you near top speed); the dev said not to fix it until 3.3 is tagged, then it takes a 3.4 entry
metadata:
  type: project
---

Found 2026-12-01 during the autopilot plan's section 5 tests ([[project_autopilot_plan]]). On rhythmic steps, Slow Motion and Rush Hour shift current_step_time() by powerup_speed_ms (50) the moment either starts or ends. rhythm_pace() (steps.nvgt) judges the last 4 step gaps against the current beat with a 25 percent window, so near top speed the jump reads old gaps as rushing (a trip, such as Slow Motion starting at 100 ms) or dragging (a scuff, such as Rush Hour starting at 100 ms). At slower speeds 50 ms fits the window.

The fix proposed: when either powerup starts or ends on rhythmic steps, clear_rhythm_pace() (a fresh pace with the start grace), as debug_speed_changed() (game.nvgt) already does for the debug speed keys.

**Why:** 3.3's last two changelog entries are reserved for the autopilot, so this player-facing fix has no room there. The dev: "Do not fix it untill I tag 3.3."

**How to apply:** don't touch it before V3.30 is tagged. Once it is, raise it again; it opens 3.4 with a "Fixed a bug where..." entry. Related: [[project_publish_3_2_after_3_3]], [[feedback_changelog_rules]].
