---
name: project_sky_climber_plan
description: COMPLETE (2026-12-09, 4.7's 6th entry): build Sky Climber, the real walls minigame, eighth in practice order between Breakthrough and Crash Course, with rungs and the rung window past the level tables, and no doubling; one go; Q&A log
metadata:
  type: project
---

# Sky Climber plan

The fourth of 4.7's six easier games ([[project_mini_run_games_plan]] roadmap), built in one go.

## As designed

Only real walls, climbed by their ladders: grab with a hand in the countdown, then each rung with the other hand inside the window; 6 to 8 rungs at level 1 (easy's), one more at both ends each level, no cap; the too-slow limit 2 seconds at level 1 (easy's ladder_rung_max_times), 5 percent less a level, never under 0.6; the too-quick limit held at easy's 0.2; a broken rung 36 and a fall 24 at level 1 (60 percent of 60 and 40, through take_damage()), 10 percent more a level; win at level 10, "You've reached the top, winning ... gold coins in all."; no weapons (real walls only ricochet), no items. Eighth in practice order (fake walls, then real walls), so Crash Course now opens from it; a save that already opened Crash Course keeps it.

## Found while planning: no doubling here

The design gave Sky Climber no doubled-up ladders, and the shared doubling would place a second ladder one quick gap (half a second) after the first, inside the first's ladder and wall (ladder_wall_gap 5 steps). So games get a doubles flag (mini_game_doubles), off for Sky Climber, and mini_double_chance() returns 0 for a game without it. Leak Patcher's design has none either.

## The new part: past the tables

ladder.nvgt reads ladder_rungs_min, ladder_rungs_max and ladder_rung_max_times by scaling_level(), easy's with no level. In Sky Climber: rungs easy's plus (level - 1) at both ends; the rung time easy's times (1 - [sky_climber] window_percent / 100) per level past 1, never under window_floor; the too-quick limit unchanged. Floor breakers' use of the rung time is untouched.

## One go

Code: minirun.nvgt's lists gain sky_climber after breakthrough (spawn ladders, no weapons, no items, no doubles, its win line), mini_win_level(), mini_game_doubles; ladder.nvgt's rung count and rung time; tuning, modes.nvgt and modes.ini [sky_climber] window_floor=600, window_percent=5, win_level=10. Docks: the entry, sky_climber_minigame.txt, mini_runs.txt (its list; not every game doubles up), crash_course_minigame.txt (opens as you play sky climber), game_values.txt.

## Q&A log

Q1 (Claude): no doubling in Sky Climber, the description "Climb real walls by their ladders for as long as you can, as the ladders grow taller and give you less time on each rung.", and the entry: "Added sky climber, a minigame where you climb the ladders up real walls, which grow taller and give you less time on each rung with every level."
A1 (dev): "that works." PLAN SETTLED (2026-12-09): one go, 4.7's 6th entry.

BUILT in one go (2026-12-09): minirun.nvgt's lists gain sky_climber eighth (ladders, no weapons, no items), mini_game_doubles (false only for it), mini_double_chance() checks it, mini_win_level(), sky_climbing(), sky_climber_rungs(), sky_climber_rung_time(); ladder.nvgt's ladder_rung_time() and rung count use them in Sky Climber; tuning, modes.nvgt and modes.ini [sky_climber] window_floor=600, window_percent=5, win_level=10; the entry; new sky_climber_minigame.txt; mini_runs.txt (list; doubling in most minigames); crash_course_minigame.txt opens from sky climber; game_values.txt.
The dev, during the test: the results' "current level, 16" should read "last level" once a game is over ("if you died, that would make sence. If you paused, it would keep the other one."). DONE in mini_result_lines(): "current level" live (the pause menu), "last level" at the end.
Test (real walls and ladders only, no weapon, one at a time, 6 to 8 rungs at about 2 seconds a rung, a late or same-hand rung breaking or dropping you): PASSED. PLAN COMPLETE (4.7 at 6 of 10). The "last level" wording has no entry (a small wording change).
The dev: "aren't these the same thing? gold coins earned, 4,360 most gold coins, 4,360, a new record". Claude: this game's and the best, equal only on a record game. The dev: "yes." to tidying both pairs. DONE in mini_result_lines(): a new record is marked on "last level" and "gold coins earned", and the "best level" or "most gold coins" line it would repeat is left out; no entry.
