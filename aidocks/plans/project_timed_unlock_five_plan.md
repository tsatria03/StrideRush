---
name: project_timed_unlock_five_plan
description: COMPLETE (2026-11-29, 3.2's 5th entry, both sections, tested): timed difficulties open after 5 timed runs on the level below instead of 3, like endless, levels already open kept open; Q&A log
metadata:
  type: project
---

# Timed unlock five plan

The dev (2026-11-29), while planning rhythmic steps' unlocks: "Before I answer, I want to make the current timed runs consistent with the current endless runs, as in you need to complete 5 per difficulty, not 3."

## Q&A log

Q1. Unlocks aren't saved as flags, so a player with 3 or 4 timed runs on a level would see the next relock. Keep anything already open, open, through a one-time note in the save (recommended), or just change the number?
A1 (dev): "I say the first recomendation. Also I highly suggest splitting this commit since the new plan is gonna conflict." Claude committed the pending manual stepping plan files first (82821a3).

## Built (2026-11-29)

- timed_unlock_runs 3 to 5 (tuning.nvgt). timed_kept_open[] (timerun.nvgt), saved per level as timed_kept_open_<level>; readgame() fills it once for a save without timed_unlock_rule_5, any level whose level below had 3 or more timed runs; writegame() then writes timed_unlock_rule_5. difficulty_unlocked() honours it, and count_timed_run() never announces a level already kept open.
- Docks: timed_runs.txt; changelog (3.2's 5th): "Made it so each timed run difficulty now opens after 5 timed runs on the level below instead of 3, the same as endless runs, while any level you'd already opened stays open."
