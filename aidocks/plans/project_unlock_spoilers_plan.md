---
name: project_unlock_spoilers_plan
description: SETTLED (2026-12-08), not built: reword the game documents so they no longer spell out what opens each mode, difficulty level and practice choice, only that it opens as you play; docks only, 7 sections; Q&A log
metadata:
  type: project
---

# Unlock spoilers plan

The todo item: "Reword the game documents so they no longer spell out exactly what opens each mode, difficulty level and practice choice, keeping what unlocks what a surprise." It follows [[project_hide_locked_items_plan]], whose show locked items option is off by default because the dev (2026-12-08): "I want players to not see what unlockes what. It's more fun this way." The dev: "Let's do the followup, so the docks."

## Scope

28 documents say what opens something: about 20 obstacle documents ("X has its own practice choice. It opens once you've ..."), practice_runs.txt's chain, the mode documents (endless, timed, rhythmic steps, hardcore, free runs), the level rules (difficulty.txt, timed_runs.txt, rhythmic_steps.txt) and readme.txt's play game paragraph. Left alone: game_values.txt (it documents modes.ini's unlock numbers for people changing the game, so it stays exact), the game's own "Mode unlocked" and "Difficulty unlocked" messages, and the readme's line that the show locked items option shows what opens each item.

## Q&A log

Q1 (Claude, 2026-12-08): what do the reworded lines say? Only that it opens as you play, and that the game tells you when (recommended, such as "Spikes has its own practice choice, which opens as you practice." or "Hardcore opens later as you play endless runs, and the run that opens it tells you so."), or remove the unlock lines completely. A1 (dev): "Let's do what you recommend. I also highly recommend several build sections. 4 main sections, plus section 5 for the change log."
Q2 (Claude): four sections (10 obstacle documents, 10 more, practice and levels with the readme, the 5 modes) and the changelog fifth. The dev: "Actually, maybee, it should be 5 files per section." So 28 files in fives: six sections, and the changelog seventh (proposed, awaiting the dev's word).
A2 (dev): "yes" to seven sections in the practice menu's learning order (practice_runs.txt). Claude then checked that order and corrected sections 3 and 4 to match it:

## Sections

1. hazards, spikes, mines, projectiles, force_fields.
2. animals, insects, fake_walls, real_walls, fake_doors.
3. key_locked_doors, code_locked_doors, floor_breakers, pipes, barriers.
4. winds, vehicles, aircrafts, trampolines, combinations.
5. The modes: endless_runs, timed_runs, rhythmic_steps, hardcore_runs, free_runs.
6. Practice and levels: practice_runs, difficulty, and main/readme.txt.
7. The changelog entry.

Q3 (Claude): the changelog entry: "Made it so the game documents no longer spell out what opens each mode, difficulty level and practice choice, only that it opens as you play, so what unlocks what stays a surprise." A3 (dev): "yes". PLAN SETTLED (2026-12-08). Section 7 uses it unchanged.
