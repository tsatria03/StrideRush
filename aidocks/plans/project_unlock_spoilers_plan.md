---
name: project_unlock_spoilers_plan
description: COMPLETE (2026-12-08, 4.3's 4th entry, 7 sections): reword the game documents so they no longer spell out what opens each mode, difficulty level and practice choice, only that it opens as you play; docks only, 7 sections; Q&A log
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

COMMITS (dev, 2026-12-08, after committing the plan): "do 1 section at a time like we planned, but save the commits for after I read through the hole thing. I mean for each section." So for this plan only: build one section per go-ahead, the dev reads it, and no commit between sections (an exception to [[feedback_check_git_log_for_commits]]'s commit each section). After Section 7 everything is committed together; the dev then said: "Because these are docks, you can split them at the end. I didn't want to commit 1 section at a time." So permission is given up front: after Section 7, Claude splits and commits them itself, one commit per section, without asking again (never pushed).

Section 1 BUILT (2026-12-08): hazards.txt ("Practicing opens more choices, and more of the game, as you go." in place of what its 5 jumps open, endless run included; "open from the start" kept, since that's plain from the menu); spikes, mines, projectiles and force_fields ("X has its own practice choice, which opens as you practice." in place of what opens it and what it opens).
Section 1 read by the dev: "looks good."
Section 2 BUILT (2026-12-08): animals and insects ("..., which opens as you practice." folded into their first sentence); fake_walls, real_walls and fake_doors ("Both open as you practice." for the choice and its mixed one; fake_doors' fake doors and walls "opens as you practice too"), each losing what opens it and what it opens.
Section 2 read by the dev: "passed".
Section 3 BUILT (2026-12-08): key_locked_doors, code_locked_doors and floor_breakers ("It opens as you practice."), pipes ("Both open as you practice." for pipes and pipes, reverse; "Only a pipe you fix without the wrench slipping counts." kept, since it says what a clean pass is, not what it opens), barriers (folded into its first sentence).
Section 3 read by the dev: "passed".
Section 4 BUILT (2026-12-08): winds, vehicles and aircrafts (folded into their first sentence, "..., which opens as you practice."), trampolines and combinations ("It opens as you practice.").
Section 4 read by the dev: "passed".
Section 5 BUILT (2026-12-08): endless_runs (opens as you practice; "which opens with insane" dropped from hardcore; the counted-run rule and the three mode unlocks became "Difficulty levels and other modes open as you play endless runs, and the run that opens one tells you as it ends."), timed_runs (the mode opens later as you play; its levels open as you play timed runs), rhythmic_steps (open later as you play, for endless and timed apart; the locked example line, which named the count, became "it reads what opens them"; free run's unlock dropped), hardcore_runs (opens later as you play endless runs), free_runs (still the last mode to open, without what opens it). The game's own unlock messages, quoted in each, are kept.
Section 5 read by the dev: "Passed. Please do sections 6 and 7."
Section 6 BUILT (2026-12-08): difficulty.txt (levels open as you play endless runs; the counted-run rule removed, as in endless_runs; the locked example "3 more easy runs" became "what a locked one still needs"); practice_runs.txt (only hazards at first, the others open as you practice along with more of the game; the rhythmic choices open later as you play; the chain, endless run's unlock, the 50 good steps and the counting rule removed; the locked readout became "what a locked one still needs"). readme.txt needed no change: its "the others open one after another as you play, free run last" already says only that.
Section 7 BUILT (2026-12-08): the agreed entry on top of "New in 4.3." (4 of 10); the todo item moved to finished. PLAN COMPLETE. Commits split by section by Claude, as the dev allowed.
