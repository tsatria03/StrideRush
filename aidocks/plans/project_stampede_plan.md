---
name: project_stampede_plan
description: COMPLETE (2026-12-09, 4.7's 2nd to 4th entries): build Stampede, the animals minigame, fifth in practice order between Short Circuit and Breakthrough, with herds of three from level 10; one go; Q&A log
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

BUILT in one go (2026-12-09): combo.nvgt next_combo_extra (parts counted, placed a further gap along each, reset after placing, in choose_combo() and reset_pairs()); minirun.nvgt's lists gain stampede fifth (animals), mini_win_level(), choose_mini_double()'s threes; tuning, modes.nvgt and modes.ini [stampede] triple_level=10, triple_percent=50, win_level=30; the entry; new stampede_minigame.txt; mini_runs.txt's list; breakthrough_minigame.txt opens from stampede; game_values.txt.
Test values (to undo): [mini_runs] double_level=1 (4), double_percent=60 (10); [stampede] triple_level=1 (10), triple_percent=100 (50).
BUG (dev, during Stampede's test): "I reached to level 5 on some that were available, and it did not tell me the next game was unlocked like the practice runs do in the buffer." The unlock was only checked as a game ended (check_mini_unlocks(), a dialog before the results). FIXED: mini_unlock_now() from mini_pass() at each new level: reaching mini_unlock_level opens the next game at once, kept open and saved, with the unlock sound and "Minigame unlocked: <name> is now available to play." in the misc buffer, queued after the level line; the end-of-run check then finds it open and says nothing. Proposed for the docks (decide with the dev): "Fixed a bug where reaching level 5 in a minigame didn't tell you the next one had opened until the game ended."
The dev asked what happens with a win level of 5. Claude: at exactly 5 the win comes first, so the next game opens by the end-of-run dialog; under 5 the next game could never open. The dev: "Yes." to a win always counting as passing. BUILT: mini_won_any(); mini_game_open() opens the next game at the unlock level or once the game before has been won in any way.
The dev: "The bug fixes will need 1 or 2 more entres." Q2 (Claude): two, above Stampede's in the order built: (upper) "Made it so winning a minigame now opens the next one too, even when its last level comes before level 5."; (middle) "Fixed a bug where reaching level 5 in a minigame didn't tell you the next one had opened until the game ended." (4.7 at 4 of 10).
A2 (dev): "yes". Both entries go in above Stampede's once the tests pass.
Tests (Stampede's herds of three, one clap each; the unlock announced at level 5, not repeated at the end): PASSED. Test values undone. The two entries added above Stampede's (4.7 at 4 of 10). PLAN COMPLETE.
