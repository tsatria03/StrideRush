---
name: project_minigame_split_plan
description: COMPLETE (2026-12-09, 4.6's 6th to 9th entries, 2 sections): split the 12 minigames into 15, one per obstacle that takes your health, before more are built; Q&A log
metadata:
  type: project
---

# Minigame split plan

The todo item (dev, 2026-12-09): "Split the minigames into one for each of the 15 obstacles that take your health, so fake doors and fake walls, spikes and missiles, and vehicles and aircraft each get a minigame of their own." Taken up before Blast Radius (dev: "I think we should talk about the game split so it's not a hassel to do later."). Designs so far: [[project_mini_run_games_plan]]; built: Steel Barrage and Breakthrough ([[project_steel_barrage_plan]], [[project_minigames_plan]]).

## The 15 in practice order (by each game's obstacle)

1. Spikes. 2. Mines (Blast Radius). 3. Projectiles. 4. Force fields (Short Circuit). 5. Animals (Stampede). 6. Insects (Bug Hunt). 7. Fake walls. 8. Real walls (Sky Climber). 9. Fake doors. 10. Real doors (Doorway Dash). 11. Pipes (Leak Patcher). 12. Barriers (Swerve). 13. Winds (Wild Gust). 14. Vehicles. 15. Aircraft.

## To settle

- Names: which half of Steel Barrage, Breakthrough and Takedown keeps the name, and names for the three new games (no "rush", no repeated name words in win lines).
- What gets harder in each half: Steel Barrage's spike and missile pairs no longer fit a one-obstacle game; each new game needs its own doubling (as the others' pairs, herds or back-to-back), from level 4.
- Win levels (10 to 30 in fives), win lines, weapons (the fake wall, fake door, vehicle and aircraft games keep them; spikes and missiles don't).
- The two built games: their records and kept-open flags under their ids.
- Build order and versions.

## Q&A log

Q1 (Claude): which half keeps each built name: Steel Barrage the missiles (a barrage), a new name for spikes; Breakthrough the fake walls (breaking through), a new name for fake doors (recommended); Takedown (not built) either way?
A1 (dev): "q1, agreed". Steel Barrage keeps the missiles (projectiles), Breakthrough the fake walls, Takedown the aircraft; spikes, fake doors and vehicles get new names.
Q2 (Claude): the three new names: spikes, Razor's Edge (recommended; the cutting blade and large spike), or Swing Time, Blade Dance; fake doors, Crash Course (recommended), or Knock Knock, Door Buster; vehicles, Roadblock (recommended), or Road Rage, Traffic Jam.
The dev: "Let's think of names, one game at a time." Spikes, offered: Razor's Edge, Close Shave, Pendulum, Blade Dance, Swing Time, Cutting Edge, Edge Runner. A2a (dev): "I like the first one." The spikes game is RAZOR'S EDGE. Next: fake doors.
Fake doors, offered: Crash Course, Knock Knock, Battering Ram, Smash Hit, Open Sesame, Door Buster. A2b (dev): "I like Crash Course". The fake doors game is CRASH COURSE. Next: vehicles.
Vehicles, offered: Roadblock, Road Rage, Traffic Jam, Hit and Run, Head-On, Gridlock. A2c (dev): "I like road rage". The vehicles game is ROAD RAGE. Names settled: Razor's Edge (spikes), Steel Barrage (missiles), Breakthrough (fake walls), Crash Course (fake doors), Road Rage (vehicles), Takedown (aircraft).
Q3 (Claude): what doubles up in the six split games, from level 4 like every game: two of the same obstacle back to back, the second just past where the first leaves you (spikes and missiles as Blast Radius's mine pairs; fake walls and doors as Short Circuit's back-to-back fields; vehicles and aircraft two at once in different lanes, as Wild Gust's double gusts), 10 percent at level 4, 5 more a level, up to 60 (recommended)?
The dev: "I forgot conbos are no longer rellevent because projectiles and spikes will now be split". Claude: so the built combination code (barrage_combo_percent(), choose_barrage_combo(), the spawner's "steel_barrage" mix, [steel_barrage] combo_level, combo_percent, combo_step, combo_max) is replaced in the split by Steel Barrage's missile pairs and Razor's Edge's spike pairs. Q3 stands.
A3 (dev): "yes." From level 4, 10 percent rising 5 a level to 60: Razor's Edge spike pairs and Steel Barrage missile pairs (the second just past where you land or stand); Breakthrough and Crash Course back-to-back walls and doors; Road Rage and Takedown two at once in different lanes.
Q4 (Claude): win levels and lines for the six (lower for harder hits and tougher targets): Razor's Edge 25, "You've cleared every blade"; Steel Barrage 20 (was 25), "You've survived the onslaught"; Breakthrough 20, "You've shattered them all"; Crash Course 15, "You've battered your way through"; Road Rage 20, "You've stopped every last driver"; Takedown 15, "You've cleared the skies".
A4 (dev): "yes." Win levels and lines settled as Q4.
Q5 (Claude): what the split builds now: Razor's Edge (new, first in practice order, so always open), Steel Barrage remade as missiles only with missile pairs, Breakthrough remade as fake walls only with back-to-back walls, and Crash Course (new, fake doors); Road Rage and Takedown stay design only. Records and kept-open flags stay under each id (4.6 isn't public, so only test records carry over). Four entries, 4.6's 6th to 9th (recommended)?
A5 (dev): "yes." Scope: Razor's Edge and Crash Course new, Steel Barrage and Breakthrough remade, records kept by id; Road Rage and Takedown design only.

## Sections (proposed)

1. Code: the built list in practice order, Razor's Edge (spikes), Steel Barrage (projectiles), Breakthrough (walls), Crash Course (fake doors), weapons for the last two only; one shared doubling for every game, the pair as a combination of the same obstacle twice (combo.nvgt's placement and gaps), from [mini_runs] double_level 4, double_percent 10, double_step 5, double_max 60, replacing Steel Barrage's combination code and its [steel_barrage] combo values; each game's own section holding its win_level ([razors_edge] 25, [steel_barrage] 20, [breakthrough] 20, [crash_course] 15); the win lines.
2. Docks: the four entries, razors_edge_minigame.txt and crash_course_minigame.txt, steel_barrage_minigame.txt and breakthrough_minigame.txt rewritten, mini_runs.txt, game_values.txt, the todo item moved to finished.
Q6 (Claude): the sections, and the entries bottom-up in list order: (lowest) "Added razor's edge, a minigame where you jump over spikes, now the first one open."; "Made it so steel barrage now only brings missiles, which start coming in pairs from level 4."; "Made it so breakthrough now only brings fake walls, which start coming back to back from level 4."; (top) "Added crash course, a minigame where you break fake doors, which start coming back to back from level 4."
A6 (dev): "yes." PLAN SETTLED (2026-12-09): 2 sections, 4.6's 6th to 9th entries; the dev commits each section. The design-only games (Blast Radius, Short Circuit, Stampede, Bug Hunt, Sky Climber, Doorway Dash, Leak Patcher, Swerve, Wild Gust, Road Rage, Takedown) reuse the shared doubling when built.

Section 1 BUILT (2026-12-09): minirun.nvgt: four games in practice order, razors_edge (spikes), steel_barrage (projectiles), breakthrough (walls), crash_course (fake doors), their names, descriptions, single-obstacle spawns, win lines, weapons (the last two) and items (none); mini_win_level() for all four; mini_double_percent() and choose_mini_double() (the picked obstacle twice as a combination) replace barrage_combo_percent() and choose_barrage_combo(). spawner.nvgt: the steel_barrage mix gone; roll_item_or_obstacle() doubles any mini run pick at mini_double_percent(). tuning.nvgt and modes.nvgt: [mini_runs] double_level 4, double_percent 10, double_step 5, double_max 60; [razors_edge] 25, [steel_barrage] 20, [breakthrough] 20, [crash_course] 15; the [steel_barrage] combo values removed. modes.ini rewritten to match. Records and kept-open flags stay under each id.
First launch failed: tuning.nvgt's mini_double_percent clashed with the function of the same name; the function is now mini_double_chance(). Test step 1 (the menu: Razor's Edge first and open, then Steel Barrage, Breakthrough and Crash Course locked in turn): PASSED.
Test values (to undo): [mini_runs] double_level=1 (4), double_percent=60 (10), unlock_level=2 (5).
Step 2 (Razor's Edge: spikes only, no weapon, mostly in pairs; level 2 opening Steel Barrage): PASSED.
Step 3 (Steel Barrage: missiles only, no weapon, mostly in pairs; level 2 opening Breakthrough): PASSED.
Step 4 (Breakthrough fake walls only, fist drawn, back to back, opening Crash Course; Crash Course fake doors only, armed, back to back): PASSED. SECTION 1 COMPLETE (2026-12-09). Test values undone (double_level 4, double_percent 10, unlock_level 5).

Section 2 BUILT (2026-12-09): the four entries on top of "New in 4.6." (9 of 10), bottom-up in list order; new razors_edge_minigame.txt and crash_course_minigame.txt; steel_barrage_minigame.txt (missiles only, missile pairs, win 20) and breakthrough_minigame.txt (fake walls only, back to back) rewritten; mini_runs.txt (the four games, weapons in breakthrough and crash course, the doubling from level 4 in Levels); game_values.txt (double_ values, one line for the four games' win_level sections); the todo item moved to finished. PLAN COMPLETE.
