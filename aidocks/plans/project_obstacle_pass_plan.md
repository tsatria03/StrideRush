---
name: project_obstacle_pass_plan
description: SETTLED (2026-12-06, 4.0, 2 sections): obspass.ogg plays for every obstacle passed successfully, practice runs included; Q&A log
metadata:
  type: project
---

# Obstacle pass sound plan

No todo item. The sound (main/misc/global/obspass.ogg) came in as pass.ogg on 2026-12-05 and was renamed obspass in dd237a4. The dev (2026-12-06): "the obspass.ogg sound plays for passing every obstical successfully, including in practice runs", then "Lets plan the obspass, as that has no todo list item". See [[project_unused_sounds]].

## Facts

- Every clean pass already goes through stat_add() (stats.nvgt), before its endless-only check, so it reaches practice_pass(), timed_pass() and practice_demo_pass() in every kind of run.
- timed_pass_stats (tuning.nvgt) lists exactly the clean-pass stats: hazards_jumped, spikes_jumped, mines_jumped, projectiles_ducked, force_fields_switched_off, animals_scared, insects_killed, barriers_dodged, winds_dodged, walls_broken, real_walls_climbed, fake_doors_broken, real_doors_opened, floor_breakers_repaired, pipes_fixed, vehicles_destroyed, vehicles_dodged, aircrafts_destroyed, aircrafts_dodged. Not in it: combinations_cleared (each part already counts its own), trampoline flights, items and powerups.
- A pipe fixed after a slip skips those hooks (screw_slipped in stat_add()).
- main/misc/global clips play through p.play_stationary(get_pack_sound("main/misc/global/*name*")), as unlock and helperon do.

## Q&A log

Q1 (Claude): what counts: every stat in timed_pass_stats, from stat_add(), so it plays once for each obstacle passed (each part of a combination its own, nothing extra for the pair), never for trampolines, items or powerups, and not for a pipe fixed after a slip. Through p, stationary, centred. Recommended.
A1 (dev): "that works."
Q2 (Claude): it plays whoever passed the obstacle: you, the autopilot in a free run, the practice demo, and a helper (a floor helper's repair, a pipe helper's pipe), since each goes through the same stat_add() as your own pass; nothing separate for any of them. Recommended.
A2 (dev): "yes"
Q3 (Claude): a checkbox in the settings menu's sound tab, "Play a sound when you pass an obstacle", on by default (and after a reset), saved with the other settings, and shown in F2's sound tab during a run too, beside behind pitch and HRTF. Recommended.
The dev: "Put a setting in the game tab. Look at the setting laybles so far". Game tab labels: "Enable item giving announcements", "Enable item giving sounds", then the ask, results and retry options.
Q3 restated (Claude): "Enable obstacle passing sounds" in the game tab, right after "Enable item giving sounds", on by default and after a reset, saved with the other settings; the game tab is in F2 too, so it changes mid-run. Recommended.
A3 (dev): "yes". So "Enable obstacle passing sounds", game tab, after "Enable item giving sounds", on by default.
Q4 (Claude): two sections. 1 the code: the obstacle_pass_sounds setting (dec.nvgt, savefuncts.nvgt, settings_menu.nvgt, its reset to on) and obspass from stat_add() for any key in timed_pass_stats, clean passes only. 2 the docs: the readme's game tab paragraph, after the item sound, and the changelog entry (4.0, 12 of 20): "Added a sound when you pass an obstacle, in every kind of run, practice included, which you can turn off in the game tab of the settings menu." Recommended.
A4 (dev): "agreed". PLAN SETTLED (2026-12-06).

## Section plan (SETTLED 2026-12-06)

1. Code: obstacle_pass_sounds (default true, saved, reset to true), its game tab checkbox "Enable obstacle passing sounds" after "Enable item giving sounds"; in stat_add(), inside the clean-pass branch, obspass through p for any key in timed_pass_stats while the setting is on.
2. Docs: readme.txt's game tab paragraph; the changelog entry.
