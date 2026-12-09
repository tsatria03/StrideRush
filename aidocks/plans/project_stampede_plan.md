---
name: project_stampede_plan
description: SETTLED (2026-12-09, 4.7's 2nd entry): build Stampede, the animals minigame, fifth in practice order between Short Circuit and Breakthrough, with herds of three from level 10; one go; Q&A log
metadata:
  type: project
---

# Stampede plan

The second of 4.7's six easier games ([[project_mini_run_games_plan]] roadmap), built in one go.

## As designed

Only animals; clap (both hands together) during the countdown to scare each one; one reaching you takes 6 at level 1 (easy's 60 percent of 10), 10 percent more a level; herds through the shared doubling from level 4 (two animals close together, one clap each, combo.nvgt's quick gap), 10 percent rising 5 a level to 60; from level 10, some herds of three; win at level 30, "You've scattered the herd, winning ... gold coins in all."; no weapons, no items. Fifth in practice order (after force fields), so Breakthrough now opens from it; a save that already opened Breakthrough keeps it.

## The new part: herds of three

place_pair() (combo.nvgt) places two parts; a new next_combo_extra adds more parts of the second's kind, each a further gap along, counted in the pair's parts so a hit still spoils it; set by choose_mini_double() for Stampede from [stampede] triple_level (10) at triple_percent (50) of its herds; back to 0 after each placement. combo.nvgt's "Pairs only, never three" comment changes.

## One go

Code: minirun.nvgt's lists gain stampede after short_circuit (spawn animals, no weapons or items, its win line), mini_win_level(), the threes; combo.nvgt's extra parts; tuning, modes.nvgt and modes.ini [stampede] triple_level=10, triple_percent=50, win_level=30. Docks: the entry, stampede_minigame.txt, mini_runs.txt's list, breakthrough_minigame.txt (opens as you play stampede), game_values.txt (Stampede's triple values).

## Q&A log

Q1 (Claude): the threes at half of the herds from level 10, the description "Scare off animals for as long as you can, as they hit harder and start coming in herds.", and the entry: "Added stampede, a minigame where you clap to scare off animals, which start coming in herds from level 4, and in threes from level 10."
A1 (dev): "yes." PLAN SETTLED (2026-12-09): one go, 4.7's 2nd entry.
