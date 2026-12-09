---
name: project_blast_radius_plan
description: COMPLETE (2026-12-09, 4.6's 10th entry, 2 sections): build Blast Radius, the mines minigame, second in practice order between Razor's Edge and Steel Barrage; Q&A log
metadata:
  type: project
---

# Blast Radius plan

The dev (2026-12-09, 4.6 at 9 of 10): "Let's do the last minigame for this version." Designed in [[project_mini_run_games_plan]] (game 10 then, now second by practice order, [[project_minigame_split_plan]]).

## As designed

Only mines; jump on the last countdown cue; a hit takes 36 at level 1 (easy's 60 percent of 60), 10 percent more a level; mine pairs through the shared doubling (a second mine just past where you land, combo.nvgt's jump gap) from level 4, 10 percent rising 5 a level to 60; win at level 20, "You've made it across the minefield, winning ... gold coins in all."; no weapons, no items. Practice order puts it second (spikes, mines, projectiles), so Steel Barrage now opens from it; a save that already opened Steel Barrage keeps it.

## Sections

1. Code: minirun.nvgt's lists gain blast_radius after razors_edge (name, description, spawn "mines", win line, no weapons, no items), mini_win_level(); tuning blast_radius_win_level 20, modes.nvgt and modes.ini [blast_radius] win_level=20.
2. Docks: the entry, blast_radius_minigame.txt, mini_runs.txt's list, steel_barrage_minigame.txt (opens as you play blast radius), game_values.txt's line of game sections.

## Q&A log

Q1 (Claude): the sections, the description "Jump over mines for as long as you can, as they hit harder and start coming in pairs.", and the entry, 4.6's 10th: "Added blast radius, a minigame where you jump over mines, which start coming in pairs from level 4."
A1 (dev): "yes". PLAN SETTLED (2026-12-09): 2 sections, 4.6's 10th entry (4.6 full); the dev commits each section.

Section 1 BUILT (2026-12-09): minirun.nvgt's lists gain blast_radius second (spawn mines, no weapons, no items, its win line), mini_win_level(); tuning blast_radius_win_level 20, modes.nvgt and modes.ini [blast_radius] win_level=20. The shared doubling gives its mine pairs; nothing else new.
Test step 1 (the menu order with Blast Radius second; mines only, no weapon): PASSED.
Test values (to undo): [mini_runs] double_level=1 (4), double_percent=60 (10); [blast_radius] win_level=2 (20).
Step 2 (mine pairs; the win at level 2 with "You've made it across the minefield, winning 300 gold coins in all."): PASSED. SECTION 1 COMPLETE (2026-12-09). Test values undone.

Section 2 BUILT (2026-12-09): the entry on top of "New in 4.6." (4.6 FULL, 10 of 10); new blast_radius_minigame.txt; mini_runs.txt's list; steel_barrage_minigame.txt opens from blast radius; game_values.txt's line of game sections. PLAN COMPLETE. The version history's 4.6 section waits for the dev's commit of this entry.
