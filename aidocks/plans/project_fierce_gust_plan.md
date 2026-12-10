---
name: project_fierce_gust_plan
description: COMPLETE (2026-12-09, 4.8's 1st entry): build Fierce Gust, the winds minigame, 13th in practice order after Quick Swerve, the wind's lane moves quickening each level and two winds back to back from level 4; one go; Q&A log
metadata:
  type: project
---

# Fierce Gust plan

Status: COMPLETE (2026-12-09), 4.8 at 1 of 10. The first of 4.8's three chasing games ([[project_mini_run_games_plan]]: Wild Gust's design, Q25/A25, renamed Fierce Gust; side by side dropped in [[project_two_at_once_plan]]), built in one go, code and docks together, tested, then committed by the dev.

## As designed

Only winds; switch lanes after a wind's last move to leave it behind; one that reaches you takes 3 at level 1 (easy's 60 percent of wind_damage 5), 10 percent more a level, and shoves you a lane (crouching braces: no shove, still the hit); the wind's lane move every 0.75 seconds at level 1, 5 percent quicker a level, never under 0.4 seconds; two winds back to back through the shared doubling from level 4 (combo.nvgt's quick gap, half a second; winds already carry the pair hooks); win at level 30, "You've weathered the storm, winning ... gold coins in all."; no weapons (winds can't be hit) and no items, so the inventory keys are off. 13th in practice order (winds after barriers), so it opens from Quick Swerve's level 5 or its win, and is last until Road Rage and Takedown are built. Hardcore as every game: double damage, three quarters spacing, no warning notes, double gold.

## The new part: the quickening lane move

wind_beat_ms() (minirun.nvgt) returns wind_beat_time, or in Fierce Gust wind_beat_time times (1 - [fierce_gust] beat_percent / 100) per level past 1, never under beat_floor; wind.nvgt's spawn and beat use it, as insect_hover_time() serves Bug Hunt.

## One go

Code: minirun.nvgt's lists gain fierce_gust after quick_swerve (spawn winds, no weapons, no items, doubles, its win line), mini_win_level(); wind_beat_ms() in wind.nvgt; tuning, modes.nvgt and modes.ini [fierce_gust] beat_floor=400, beat_percent=5, win_level=30. Docks: the entry, opening "New in 4.8." with build/version.txt to 4.8; new fierce_gust_minigame.txt; mini_runs.txt (its list); game_values.txt; the language template refreshed.

## Q&A log

Q1 (Claude): the description "Dodge winds for as long as you can, as they hit harder, change lanes faster and start coming back to back.", and the entry: "Added fierce gust, a minigame where you switch lanes to dodge winds, which change lanes faster with every level and start coming back to back from level 4."
The dev asked whether winds still shove you in the minigame: yes, as in every run, a hit shoves you a lane (an edge lane toward the middle, the middle the way it drifted) unless you're crouched, which braces you (no shove, still the hit). Back to back, a shove from the first can put you in the second's path, half a second behind; crouching on the first avoids that. Kept as is unless the dev says otherwise; Q1 stands.
A1 (dev): "I like that." The shove stays as in every run, and Q1's description and entry stand. PLAN SETTLED (2026-12-09): one go, 4.8's 1st entry.
BUILT in one go (2026-12-09): minirun.nvgt's lists gain fierce_gust 13th (winds, no weapons, no items, doubles), mini_win_level(), wind_beat_ms(); wind.nvgt's spawn and beat use it; tuning, modes.nvgt and modes.ini [fierce_gust] beat_floor=400, beat_percent=5, win_level=30; the entry opening New in 4.8 and build/version.txt 4.8; new fierce_gust_minigame.txt; mini_runs.txt (list); game_values.txt; winds.txt (back to back in fierce gust); language files refreshed. Found while building: three achievements share names with minigames, Quick Swerve and Blast Radius exactly and Locksmith inside Swift Locksmith (achievements.ini); Fierce Gust clashes with none. Flagged to the dev, not changed.
The dev (2026-12-09): "I think we'll need todo this after this plan." The name clashes are the next plan after Fierce Gust is tested and committed.
Tests (test values level_obstacles 1, unlock_level 2, double_percent 60, restored after): 1 opens from Quick Swerve, last in the list with its description; 2 winds only, no weapons or inventory, the shove and the brace, dodges counted; 3 back to back from level 4 only; 4 quicker lane moves and the win at 30. All PASSED. PLAN COMPLETE (4.8 at 1 of 10).
