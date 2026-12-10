---
name: project_road_rage_plan
description: COMPLETE (2026-12-09, 4.8's 3rd entry): build Road Rage, the vehicles minigame, 14th in practice order after Fierce Gust, two vehicles back to back from level 4; one go; Q&A log
metadata:
  type: project
---

# Road Rage plan

Status: COMPLETE (2026-12-09), 4.8 at 3 of 10. The second of 4.8's three chasing games ([[project_mini_run_games_plan]], Takedown's design Q13/A13 for vehicles; named in [[project_minigame_split_plan]] A2c; side by side dropped for back to back in [[project_two_at_once_plan]]), built in one go, code and docks together, tested, then committed by the dev.

## As designed

Only vehicles (cars); each drives down a lane at you, moving a lane toward yours every second, fires bursts of 5 shots once lined up with you for half a second, and rams you if it reaches you in your lane; switch lanes to dodge, or shoot it down while it's in your lane. At level 1 a ram takes 24 and a shot 3 (easy's 60 percent of 40 and 5), and its toughness is easy's 60 percent of today's at your speed (25 to 250 by speed), all 10 percent more a level; bursts, aim delay and chase pace as today. Two vehicles back to back through the shared doubling from level 4 (combo.nvgt's quick gap, half a second), 10 percent rising 5 a level to 60. Win at level 20, "You've stopped every last driver, winning ... gold coins in all.". All ten weapons, the fist drawn, unlimited reserves, as Bug Hunt and Brutal Breakthrough; no items. 14th in practice order (vehicles after winds), so it opens from Fierce Gust's level 5 or its win. Hardcore as every game.

## Nothing new in the code

Every value above already scales through mini_percent() (damage and toughness) and the shared doubling, so Road Rage is its lists' entries and its win level: no new function.

## One go

Code: minirun.nvgt's lists gain road_rage after fierce_gust (spawn vehicles, weapons, no items, doubles, its win line), mini_win_level(); tuning, modes.nvgt and modes.ini [road_rage] win_level=20. Docks: the entry; new road_rage_minigame.txt; mini_runs.txt (its list, and road rage among the minigames with weapons); fierce_gust_minigame.txt untouched (a game's document names the one before it, not after); game_values.txt; vehicles.txt if it says vehicles never come in combinations; the language template refreshed.

## Q&A log

Q1 (Claude): the description "Shoot down or dodge vehicles for as long as you can, as they get tougher, hit harder and start coming back to back.", and the entry: "Added road rage, a minigame where you shoot down or dodge vehicles chasing you across the lanes, which start coming back to back from level 4."
A1 (dev): "I agree." PLAN SETTLED (2026-12-09): one go, 4.8's 3rd entry.
BUILT in one go (2026-12-09): minirun.nvgt's lists gain road_rage 14th (vehicles, weapons, no items, doubles), mini_win_level(); tuning, modes.nvgt and modes.ini [road_rage] win_level=20; the entry, 4.8's 3rd; new road_rage_minigame.txt; mini_runs.txt (list, weapons); game_values.txt; vehicles.txt (back to back in road rage); language files refreshed.
Tests (test values level_obstacles 1, unlock_level 2, double_percent 60, restored after): 1 opens from Fierce Gust, last with its description; 2 vehicles only, weapons with endless reserves, no inventory, kills and dodges counted, bursts and rams; 3 back to back from level 4 only, each counted; 4 the win at 20. All PASSED. PLAN COMPLETE (4.8 at 3 of 10). Takedown next.
