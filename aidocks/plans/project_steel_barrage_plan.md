---
name: project_steel_barrage_plan
description: COMPLETE (2026-12-09, 4.6's 1st to 3rd entries, 3 sections): build Steel Barrage, the first mini run game in practice order, and the minigame unlock chain (level 5 in the game before among those built opens the next, kept open once opened), Breakthrough moving after it; Q&A log
metadata:
  type: project
---

# Steel Barrage plan

The dev (2026-12-09, after 4.5 closed): "What's the next game on the list, for 4.6", then the list re-sorted by practice order ([[project_mini_run_games_plan]] A32, A33): Steel Barrage first and always open, Breakthrough sixth; each game opens from the one before it among those built once that one reaches level 5 in a single game (any steps and survival), and stays open once opened.

## Steel Barrage, as designed (project_mini_run_games_plan)

Projectiles and spikes, half and half at random; at level 1 a projectile takes 24 and a spike 12 (easy's 60 percent), rising 10 percent a level; levels 1 to 3 singles, then real combinations (the spike and projectile pair, either order, with the combination gaps) 10 percent of the time from level 4, 5 more a level, up to 60; spacing as every game; win at level 25 with "You've survived the onslaught, winning ... gold coins in all."; hardcore as every game. modes.ini [steel_barrage]: win_level 25 and its combination values.

## Proposed sections

1. Order and unlocks: the game list in practice order (Steel Barrage, then Breakthrough, among the built); mini_game_open(i): the first always, else kept open or the previous built game's best level (any way) at least 5; a newly opened game saved as kept open and announced after the run that opens it ("Minigame unlocked: Breakthrough is now available to play.", before the results, as mode unlocks are); the minigame menu's lock line ("Breakthrough. Unlocked after you reach level 5 in steel barrage.") and dialog, hidden with show_locked_items off.
2. Steel Barrage: its spawn (spikes and projectiles, with combinations of that pair from its start level), its values in [steel_barrage], its description and win line.
3. Docks: the entries, steel_barrage_minigame.txt, mini_runs.txt (the list, how games open), game_values.txt.

## Q&A log

Q1 (Claude): the sections above, and the entries, written bottom-up: (lower) "Added steel barrage, a minigame where you jump over spikes and crouch under missiles, which start coming together from level 4."; (upper) "Made it so each minigame now opens once you reach level 5 in the one before it, starting with steel barrage, which opens breakthrough."
A1 (dev): "Yes." PLAN SETTLED (2026-12-09), for 4.6: 3 sections, 2 entries opening "New in 4.6." (build/version.txt to 4.6 in Section 1), written bottom-up as given. Commits: as the mini runs build, held until the code sections are tested, then split by Claude.

Section 1 BUILT (2026-12-09): build/version.txt 4.6. minirun.nvgt: the game arrays in practice order, Steel Barrage first (its description, spawn id "steel_barrage" and win line, the run itself in Section 2; until then its belt is empty and its win level 1000), Breakthrough second; mini_kept_open (saved as mini_open_<game> in savefuncts.nvgt, sized by size_mini_records()), mini_best_any(), mini_game_open() (the first always, else kept open or the game before at mini_unlock_level), mini_game_lock_reason() ("after you reach level 5 in Steel Barrage."), check_mini_unlocks() from mini_end_records() ("Minigame unlocked: Breakthrough is now available to play." into pending_unlocks, shown before the results); choose_minigame() lists a locked game as "<name>. Unlocked after ..." (left out with show_locked_items off), a dialog on choosing it, focus kept by id. [mini_runs] unlock_level=5 (tuning, modes.nvgt, modes.ini). Language files gain 6 lines.
Test step 1 (the minigame menu: Steel Barrage with its description, Breakthrough hidden with show_locked_items off): PASSED. Step 2 (locked items shown: "Breakthrough. Unlocked after you reach level 5 in Steel Barrage.", its dialog, staying on it): PASSED. SECTION 1 COMPLETE (2026-12-09); the unlock itself is tested in Section 2.

Section 2 BUILT (2026-12-09): spawner.nvgt: available_obstacles() takes spikes and projectiles for "steel_barrage" (barrage_mix); roll_item_or_obstacle() turns a pick into "combinations" at barrage_combo_percent() with choose_barrage_combo() (spikes and projectiles, either order, into next_combo_first and next_combo_second, combo.nvgt's placement and gaps). minirun.nvgt: barrage_combo_percent() (0 below steel_barrage_combo_level, then combo_percent plus combo_step a level, capped at combo_max), choose_barrage_combo(), mini_win_level() for steel_barrage. tuning.nvgt, modes.nvgt and modes.ini: [steel_barrage] combo_level 4, combo_max 60, combo_percent 10, combo_step 5, win_level 25.
Test values (to undo): modes.ini [mini_runs] unlock_level=2 (shipped 5); [steel_barrage] combo_level=1 (4), combo_percent=60 (10), win_level=3 (25).
The dev, before Section 2's tests: "some of the minigames should work like the practice where your weapons are disabled. Take this new game for example." BUILT: mini_game_armed (Steel Barrage false, Breakthrough true) and practice_weapons_off() returning !mini_game_armed() in a mini run, so Steel Barrage draws no weapon and the number row, fire, reload and ammo check do nothing, as unarmed practice choices. Section 3's docks: mini_runs.txt's weapons line changes.
The dev: "This will need a change log entry. I mean disabled weapons in certain minigames." Q2 (Claude): a third entry, newest so on top: "Made it so a minigame now only gives you weapons when its obstacles can be hit with them, as practice runs do."
A2 (dev): "yes". Section 3 writes three entries, top to bottom: the weapons entry, the unlock entry, the steel barrage entry (4.6 at 3 of 10).
Test step 1 (Steel Barrage: spikes and missiles, mostly in pairs with room between, no weapon drawn): PASSED.
Step 2 (10 cleared: level 2's message, then the win's coin sound, "Minigame unlocked: Breakthrough is now available to play.", "You've survived the onslaught, winning 800 gold coins in all."; Breakthrough open in the menu): PASSED. SECTION 2 COMPLETE (2026-12-09). Test values undone (unlock_level 5; combo_level 4, combo_percent 10, win_level 25). Sections 1 and 2 split and committed by Claude.

Section 3 BUILT (2026-12-09): changelog "New in 4.6." with the three entries (weapons, unlock, steel barrage, top to bottom; 3 of 10); new game/steel_barrage_minigame.txt (how it plays, no weapons, getting harder, pairs from level 4, winning at level 25); mini_runs.txt (how minigames open, told as "as you play the one before it" per the unlock spoilers rule, the lock line and announcement; the list in practice order with steel barrage first; weapons only where they can hit); breakthrough_minigame.txt (all ten weapons, opens as you play steel barrage); game_values.txt (unlock_level, a Steel barrage part). PLAN COMPLETE.
