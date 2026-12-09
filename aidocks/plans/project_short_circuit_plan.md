---
name: project_short_circuit_plan
description: COMPLETE (2026-12-09, 4.7's 1st entry, one go): build Short Circuit, the force fields minigame, fourth in practice order between Steel Barrage and Breakthrough; Q&A log
metadata:
  type: project
---

# Short Circuit plan

The first of 4.7's six easier games ([[project_mini_run_games_plan]] roadmap). The dev: "ready for the game review."

## As designed

Only force fields; switch each off with either hand during its countdown (still in the last half second at top speed); one reaching you while on takes 18 at level 1 (easy's 60 percent of 30), 10 percent more a level, and throws you 5 steps forward; back-to-back fields through the shared doubling from level 4 (combo.nvgt's gap after a force field already adds its throw), 10 percent rising 5 a level to 60; win at level 25, "You've powered down every field, winning ... gold coins in all."; no weapons, no items. Fourth in practice order (spikes, mines, projectiles, force fields), so Breakthrough now opens from it; a save that already opened Breakthrough keeps it.

## Sections

1. Code: minirun.nvgt's lists gain short_circuit after steel_barrage (spawn force_fields, no weapons, no items, its win line), mini_win_level(); tuning short_circuit_win_level 25, modes.nvgt and modes.ini [short_circuit] win_level=25; build/version.txt 4.7.
2. Docks: the entry opening "New in 4.7.", short_circuit_minigame.txt, mini_runs.txt's list, breakthrough_minigame.txt (opens as you play short circuit), game_values.txt's line of game sections.

## Q&A log

Q1 (Claude): the sections, the description "Switch off force fields for as long as you can, as they hit harder and start coming back to back.", and the entry: "Added short circuit, a minigame where you switch off force fields, which start coming back to back from level 4."
The dev: both sections in one go for each of these six games, one game at a time. So Sections 1 and 2 are built together.
A1 (dev): "yes. that works." PLAN SETTLED (2026-12-09): built in one go, 4.7's 1st entry.

BUILT in one go (2026-12-09): build/version.txt 4.7; minirun.nvgt's lists gain short_circuit fourth (force_fields, no weapons or items, its win line), mini_win_level(); tuning, modes.nvgt and modes.ini [short_circuit] win_level=25; the entry opening "New in 4.7."; new short_circuit_minigame.txt; mini_runs.txt's list; breakthrough_minigame.txt opens from short circuit; game_values.txt's line of sections.
Test (force fields only, no weapon, switched off by hand, a missed one hurting and throwing): PASSED. PLAN COMPLETE (4.7 at 1 of 10).
