---
name: project_waiting_for_3_4
description: What waits for 3.4 once V3.30 is tagged (3.3 is a private draft release, not public) - the Slow Motion and Rush Hour rhythm fix, and a changelog entry for the free run console's all choices moving first (already built in 3.3's code)
metadata:
  type: project
---

3.3's changelog holds 10 entries, the last two reserved for the autopilot ([[project_autopilot_plan]]), so anything else player-facing found meanwhile waits for 3.4, which opens once V3.30 is tagged.

3.3 itself is not a public release: the dev (2026-12-01): "Remember this is not a public release." Once tagged, it becomes a private draft through the build tools' draft option ([[project_build_pipeline]]); don't publish it or treat it as public.

Waiting for 3.4:
1. The Slow Motion and Rush Hour fix on rhythmic steps: NOT built, [[project_powerup_rhythm_fix_after_3_3]].
2. A changelog entry only, the code already in 3.3 (built 2026-12-01 during the autopilot's section 6 tests): the free run console lists its "all" choice first in add obstacles, add items and add specials, the clear lists, modify player inventory's give, set and take items, and the key colors (all keys); free_runs.txt already says so. The dev: "save the entry for 3.4." Suggested wording: "Made it so the free run console now lists all obstacles, all items, all specials and all keys first in its menus, before each kind."

**Why:** no room in 3.3, and the dev wants 3.3 closed by the autopilot.

**How to apply:** after V3.30 is tagged, raise both; the entry and the fix go in 3.4's block, newest on top ([[feedback_changelog_rules]]). Delete this memory once both are in.
