---
name: project_quick_swerve_plan
description: COMPLETE (2026-12-09, 4.7's 8th entry): build Quick Swerve, the barriers minigame, last of those built (after Leak Patcher), with side-by-side pairs from level 4 rising to 90 percent; and rename Stampede to Wild Stampede; one go; Q&A log
metadata:
  type: project
---

# Quick Swerve plan

The last of 4.7's six easier games ([[project_mini_run_games_plan]] roadmap), built in one go; renamed from Swerve before building (the dev: too short), and Stampede renamed Wild Stampede in the same build.

## As designed

Only barriers (boulders, firewalls, poles, power lines), each in one lane; be in another lane when it reaches you; a hit takes 48 at level 1 (easy's 60 percent of 80), 10 percent more a level; one at a time for levels 1 to 3, then side-by-side pairs (one lane always open) from level 4 at 20 percent, 5 more a level (mini_double_level and mini_double_step), up to 90; win at level 20, "You've dodged them all, winning ... gold coins in all."; no weapons, no items, no back-to-back doubling (its pairs are side by side). Barriers come after pipes in practice order, so among those built it's last, after Leak Patcher, and opens from it.

## How

Its spawn is "barriers_multiple", practice's (a random lane, and a second beside it barrier_pair_percent of the time; spawner.nvgt's choose_debug_spawn() gives every spawn a barrier). spawn_barriers() (barrier.nvgt) reads barrier_pair_chance(): in Quick Swerve 0 below mini_double_level, then [quick_swerve] pair_percent plus mini_double_step a level, up to pair_max; elsewhere barrier_pair_percent as now.

## Wild Stampede

The menu name; stampede_minigame.txt renamed wild_stampede_minigame.txt with its text; mini_runs.txt, bug_hunt_minigame.txt and game_values.txt; its 4.7 entry reworded "Added wild stampede, ...". The id stays stampede (records, kept-open flags, [stampede]).

## One go

Code: minirun.nvgt's lists gain quick_swerve last (spawn barriers_multiple, no weapons, items or doubles, its win line), mini_win_level(), barrier_pair_chance(); the Wild Stampede name; barrier.nvgt's pair roll; tuning, modes.nvgt and modes.ini [quick_swerve] pair_max=90, pair_percent=20, win_level=20. Docks: the entry, quick_swerve_minigame.txt, the Wild Stampede rename, mini_runs.txt's list, game_values.txt.

## Q&A log

Q1 (Claude): the description "Switch lanes to dodge barriers for as long as you can, as they hit harder and start coming side by side.", and the entry: "Added quick swerve, a minigame where you switch lanes to dodge barriers, which start coming side by side from level 4."
The dev asked what makes it harder (Claude: hits rising to about 294 by level 20, pairs to 90 percent leaving one safe lane, shrinking spacing, speed, two barriers blending to sound straight ahead, hardcore). A1 (dev): "yes". PLAN SETTLED (2026-12-09): one go, 4.7's 8th entry.

BUILT in one go (2026-12-09): minirun.nvgt's lists gain quick_swerve last (barriers_multiple, no weapons, items or doubles), the name Wild Stampede, mini_win_level(), barrier_pair_chance(); barrier.nvgt's pair roll uses it; tuning, modes.nvgt and modes.ini [quick_swerve] pair_max=90, pair_percent=20, win_level=20 (pair values capped at 99, one lane always open anyway); the entry, and the Stampede entry reworded to wild stampede; new quick_swerve_minigame.txt; stampede_minigame.txt renamed wild_stampede_minigame.txt (git mv) with its name; mini_runs.txt, bug_hunt_minigame.txt and game_values.txt.
Test (Wild Stampede in the menu; Quick Swerve's barriers in random lanes, no weapon, dodged by switching): PASSED. PLAN COMPLETE (4.7 at 8 of 10; the six easier games done).
