---
name: project_hardcore_cues_plan
description: COMPLETE (2026-12-05, 4.0's 2nd entry, 2 sections): hardcore runs play no obstacle warning cues by default, standard keeps them, a modes.ini pair restores either; Q&A log
metadata:
  type: project
---

# Hardcore warning cues plan

The todo list item (2026-12-05): "Disable warning cues for all obstacles in the hardcore mode so players will have to time it right for when they come." The dev: "that's the thing that should be added to modes.ini for the old behavior if the users want it. It will be off by default in hardcore. Standered will have it on."

## Facts

- Every obstacle's warning cues go through one function, play_countdown() in spawner.nvgt: the last of countdown/warn1 to warn5 (or a layered warn<group>-<note> set) for each of the five steps before it, called once per step by each type's countdown function (aircraft, animals, barriers, doors, floor breakers, force fields, hazards, insects, ladders, mines, projectiles, spikes, vehicles, walls, winds).
- It already skips cues while sliding and over a trampoline flight, so a hardcore check belongs at the top of it.
- The countdown also sets hand windows (hand_window_start()) and spawn spacing; those are timing, not sound, and stay.
- The learn sounds menu plays the countdowns on its own (learn_sounds_menu.nvgt) and is untouched.
- Hardcore's standard-or-hardcore settings are pairs in [difficulty] (damage_multipliers=1,2 and the rest), read with survival_multiplier() (hardcore.nvgt), first standard, second hardcore. Hardcore runs are endless and free runs only.

## Q&A log

Q1 (Claude): scope: only the countdown cues (warn1 to warn5 before each obstacle), with every obstacle's own sounds (its spawn, loop, movement, the aircraft's hover) still playing, since those are how you place it at all. Recommended.
A1 (dev): "Yes. only the warning.ogg files will stop playing, aka the notes."
Q2 (Claude): the modes.ini key: warning_cues=1,0 in [difficulty] beside the multipliers, two on/off numbers (1 on, 0 off, nothing else allowed), first standard, second hardcore, with a game_values.txt line. Either can be set either way: 1,1 brings the notes back to hardcore, 0,0 takes them from standard too. Read once at the top of play_countdown(). Recommended.
The dev asked whether the cues are int or bool. Claude: ints 0 to 1 as proposed, since the generator's bool kind is single values only; a bools kind would be new. A2 (dev): "I'll stick to ints for this. not bools"
Q3 (Claude): two sections. 1 the code: warning_cues as an ints entry (0 to 1) in modes_table.py's [difficulty], regenerated into tuning.nvgt, modes.nvgt and modes.ini, its game_values.txt line, and the check at the top of play_countdown(). 2 the docs: hardcore_runs.txt says hardcore plays no warning notes and that modes.ini can bring them back. Entry (4.0, 2 of 20): "Made it so hardcore runs no longer play the warning notes before each obstacle, so you have to time everything by its own sounds, which you can change in modes.ini." Recommended.
A3 (dev): "I fully agree." PLAN SETTLED (2026-12-05).

## Section plan (SETTLED 2026-12-05)

1. Code: warning_cues ints (0 to 1, default 1,0) in modes_table.py [difficulty]; regen.py into tuning.nvgt, modes.nvgt and modes.ini; game_values_doc.py line; play_countdown() returns at once when warning_cues for this survival is 0 (survival index as survival_multiplier(): hardcore_run picks the second). Changelog entry above.
2. Docs: hardcore_runs.txt.

Section 1 BUILT and TESTED (2026-12-05): warning_cues {1, 0} in tuning.nvgt, warning_cues_on() in hardcore.nvgt, the check first in play_countdown(), modes.ini (284 keys), game_values.txt, the changelog entry (4.0, 2 of 20). The dev played hardcore on every level: no notes, the obstacles' own sounds kept.
Section 2 BUILT (2026-12-05): hardcore_runs.txt, a What changes line (no countdowns, timing unchanged, clapping still works, learn sounds still plays them) and the modes.ini line naming the notes. PLAN COMPLETE.
