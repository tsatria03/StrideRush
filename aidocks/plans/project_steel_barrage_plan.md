---
name: project_steel_barrage_plan
description: SETTLED (2026-12-09, 4.6's 1st and 2nd entries, 3 sections): build Steel Barrage, the first mini run game in practice order, and the minigame unlock chain (level 5 in the game before among those built opens the next, kept open once opened), Breakthrough moving after it; Q&A log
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
