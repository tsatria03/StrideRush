---
name: project_bug_hunt_plan
description: COMPLETE (2026-12-09, 4.7's 5th entry): build Bug Hunt, the insects minigame, sixth in practice order between Stampede and Breakthrough, with the hover before the dive shrinking each level; one go; Q&A log
metadata:
  type: project
---

# Bug Hunt plan

The third of 4.7's six easier games ([[project_mini_run_games_plan]] roadmap), built in one go.

## As designed

Only insects (bees for now); crouch and hit each with your weapons as it comes or while it hovers at your head, before it dives and stings; a sting takes 12 at level 1 (easy's 60 percent of 20), 10 percent more a level; toughness as today's at your speed times the level's strength; the hover before the dive 1 second at level 1, 5 percent less a level, never under 0.4; two insects back to back through the shared doubling from level 4 (combo.nvgt's crouch gap); win at level 25, "You've swatted the last one, winning ... gold coins in all."; all ten weapons, unlimited reserves; no items. Sixth in practice order (after animals), so Breakthrough now opens from it; a save that already opened Breakthrough keeps it.

## The new part: the shrinking hover

insect_hover_time() returns insect_dive_time, or in Bug Hunt insect_dive_time times (1 - [bug_hunt] hover_percent / 100) per level past 1, never under hover_floor; insect.nvgt's dive check and the autopilot's two reads use it.

## One go

Code: minirun.nvgt's lists gain bug_hunt after stampede (spawn insects, weapons, no items, its win line), mini_win_level(); insect_hover_time() (insect.nvgt, autopilot.nvgt); tuning, modes.nvgt and modes.ini [bug_hunt] hover_floor=400, hover_percent=5, win_level=25. Docks: the entry, bug_hunt_minigame.txt, mini_runs.txt (its list; weapons in bug hunt too), breakthrough_minigame.txt (opens as you play bug hunt), game_values.txt.

## Q&A log

Q1 (Claude): the description "Swat insects for as long as you can, as they get tougher and give you less time before they sting.", and the entry: "Added bug hunt, a minigame where you crouch and swat insects, which give you less time before they sting with every level."
A1 (dev): "that works." PLAN SETTLED (2026-12-09): one go, 4.7's 5th entry.

BUILT in one go (2026-12-09): minirun.nvgt's lists gain bug_hunt sixth (insects, weapons, no items), mini_win_level(), insect_hover_time(); insect.nvgt's dive check and autopilot.nvgt's two reads use it; tuning, modes.nvgt and modes.ini [bug_hunt] hover_floor=400, hover_percent=5, win_level=25; the entry; new bug_hunt_minigame.txt; mini_runs.txt (list, weapons); breakthrough_minigame.txt opens from bug hunt; game_values.txt.
Test (insects only, fist drawn, killed crouched, a hover of about a second before the dive): PASSED. PLAN COMPLETE (4.7 at 5 of 10).
