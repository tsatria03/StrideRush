---
name: feedback_one_line_for_grouped_events
description: when one action starts or ends several things at once, speak one short summary line, never a buffer line for each
metadata:
  type: feedback
---

When one action starts or ends several things together, say it in one short sentence, not a line per thing.

**Why:** the dev (2026-11-28), testing the power crystal bundle, which spoke all seven powerup names: "I do not like it announceing every powerup. It should be replaced with a short centince instead." and, for the matching wore-off lines, "I do not want seprat buffer lines."

**How to apply:** count or summarize ("Your power crystal started 6 powerups.", "Your power crystal wore off."), the same way opening several gold packs says one total ("You got 482 gold coins."). Plan the summary line up front for any new grouped effect. Related: [[feedback_one_sentence_game_messages]], [[project_powerup_tab_plan]].
