---
name: project_leak_patcher_plan
description: COMPLETE (2026-12-09, 4.7's 7th entry): build Leak Patcher, the pipes minigame, last of those built in practice order (after Crash Course), with wrench turns past the level tables and no doubling; one go; Q&A log
metadata:
  type: project
---

# Leak Patcher plan

The fifth of 4.7's six easier games ([[project_mini_run_games_plan]] roadmap), built in one go.

## As designed

Only pipes; grab the wrench in the countdown, then turn it a quarter a press in the right direction at a steady pace (counterclockwise in hardcore, as hardcore endless); wrench turns 1 or 2 at level 1 (easy's), one more at both ends every 2 levels, no cap; a burst 30 and a slip 15 at level 1 (easy's 60 percent of 50 and 25), 10 percent more a level; the pace timing as today; win at level 15, "You've stopped the flood, winning ... gold coins in all."; no weapons, no items, no doubling (as Sky Climber, mini_game_doubles false; a second pipe would sit inside the first's hold). In practice order pipes come after real doors (Doorway Dash, not built), so among those built it's last, after Crash Course, and opens from it.

## The new part: turns past the table

pipe.nvgt reads wrench_turns_min and wrench_turns_max by level, easy's with no level. In Leak Patcher: easy's plus (level - 1) / 2 at both ends ([leak_patcher] turns_every 2, the levels per extra turn).

## One go

Code: minirun.nvgt's lists gain leak_patcher last (spawn pipes, no weapons, no items, no doubles, its win line), mini_win_level(), leak_patcher_turns(); pipe.nvgt's turn count; tuning, modes.nvgt and modes.ini [leak_patcher] turns_every=2, win_level=15. Docks: the entry, leak_patcher_minigame.txt, mini_runs.txt's list, game_values.txt.

## Q&A log

Q1 (Claude): the description "Screw leaking pipes back in for as long as you can, as they take more turns of the wrench.", and the entry: "Added leak patcher, a minigame where you screw leaking pipes back in, which take more turns of the wrench every other level."
A1 (dev): "that works." PLAN SETTLED (2026-12-09): one go, 4.7's 7th entry.

BUILT in one go (2026-12-09): minirun.nvgt's lists gain leak_patcher last (pipes, no weapons, items or doubles), mini_win_level(), leak_patcher_turns(); pipe.nvgt's turn count uses it; tuning, modes.nvgt and modes.ini [leak_patcher] turns_every=2, win_level=15; the entry; new leak_patcher_minigame.txt; mini_runs.txt's list; game_values.txt.
Test (pipes only, one at a time, no weapon, tightened by steady turns, a late grab bursting and a wrong or rushed turn slipping): PASSED. PLAN COMPLETE (4.7 at 7 of 10).
