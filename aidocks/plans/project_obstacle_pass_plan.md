---
name: project_obstacle_pass_plan
description: COMPLETE (2026-12-06, 4.0's 12th and 13th entries, 2 sections): obspass.ogg plays for every obstacle passed successfully, practice runs included; Q&A log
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

Section 1 BUILT (2026-12-06): obstacle_pass_sounds in dec.nvgt, saved, its checkbox after "Enable item giving sounds", reset to on; obspass in stat_add()'s clean-pass branch for any timed_pass_stats key.
The dev (before testing section 1): "what would make it even cooler is if the pass sound increased in pitch a little after every obstical... At first I was thinking of a flat amount, like every 1 semitone, or ecery half semitone. I'm not sure how many cents that is. I prefer an actual formula so it does not go too high. In the legacy engine, it can go up to 500."
Facts: 100 cents a semitone, 50 a half; pitch is a percent, and n semitones up is 100 * 2^(n/12) (1 semitone 105.9, 12 semitones an octave at 200, 24 at 400, 27.9 at 500, the legacy engine's top).
Q5 (Claude): the formula: each pass raises it half a semitone, pitch = 100 * 2^(min(streak, 24) / 24), so it climbs a whole octave over 24 passes, to 200, and stays there; pass_pitch_step (semitones, 0.5) and pass_pitch_cap (semitones, 12) in modes.ini. Recommended. Still to ask: what resets the climb.
A5 (dev): "I agree. The max cap should be 12semitones. The min should be 0semitones." So pass_pitch_cap=12 allowed from 0 to 12 (0 keeps it flat), pass_pitch_step=0.5 allowed from 0 to 12; the climb starts at 0 semitones (pitch 100).
Q6 (Claude): what restarts the climb at 0: any blow that reaches you (stat_caught(), a pipe's spray included), a practice death, and every new run, restart and replay; a blow your shield takes counts too, since you didn't pass that obstacle. Recommended.
A6 (dev): "Yes, but it should not increase by 1 semitone on each pass. THat would be too quick." Claude: it was half a semitone; slower options offered. The dev: "Is it possible to make it so it increases based on the length of the run? Example, by 5 minutes, it would cap at 12." Claude: semitones = 12 * min(minutes / 5, 1), on the streak's clock or the run's. The dev: "I like the streak time. Also in modes.ini, display it in cents. Example, 100". So the climb is by time, not passes: cents = pass_pitch_cap * min(streak ms / pass_pitch_time, 1), pitch = 100 * 2^(cents / 1200); the streak clock (on runtimer, so pausing doesn't count) restarts at every reset of A6's list.
Q7 (Claude): a new [obstacle_passes] section: pass_pitch_cap=1200 (cents, 0 to 1200) and pass_pitch_time=300000 (ms to reach the cap, 1000 to 3600000); built into section 1; the entry becomes "Added a sound when you pass an obstacle, in every kind of run, practice included, rising in pitch the longer you go without being caught, which you can turn off in the game tab of the settings menu." Recommended.
The dev asked what the second pass does (its pitch from the seconds since the first pass, 4 cents a second), then: "Actually, I'll leave it be, and I can test it. Also, in the practice run, it will not increase to show you what it sounds like on normal pitch". Built into section 1: the streak clock starts at the first pass after a reset (pass_streak_start), reset in take_damage() (every blow, shielded, sprays and rhythmic falls included), practice_death() and reset_spawner(); pass_pitch() 100 in practice; [obstacle_passes] pass_pitch_cap=1200, pass_pitch_time=300000.
The dev tested it ("I like it so far"), then asked about climbing with belt speed toward 50 ms instead: Claude laid out absolute (only chaos reaches the octave) and per level (each level's start to top speed, about 4 to 5 minutes on every level), then recommended keeping the streak clock: the same timing, the heartbeat already follows speed, and a hit keeps its drop. The dev: "I agree. we can leave it". Unchanged.
Test 2 passed. The dev: "I decided I do not like it resetting the pitch every time you do not pass something. Instead of resetting, it should lower it by the same number that is used to increase it." Claude: the rise is by time, so offered a fixed cents drop, undoing the last pass, or a time drop. The dev wanted the undo, asked its size (2 to 16 cents, mostly inaudible), then: "I like all of the ideas, but I wish it was configurable. I especially like the configurable flat cent drop." Claude: one value, pass_pitch_drop=100 (0 never, 1200 the old full reset), undo left out. The dev: "yes". Built: drop_pass_pitch() moves the clock on by the dropped share of pass_pitch_time; down to 0 it starts over. A new run still starts over.
The dev: "This name is not clear enough. It makes me think the pitch will drop if you pass an obstical. Please rename it." pass_pitch_drop renamed hit_pitch_drop.
Test 3 (the drop) passed: "I quite like the new pitch calculation method." Section 1 TESTED (2026-12-06): the setting, practice at normal pitch, the climb and the hit drop.

Section 2 BUILT (2026-12-06): the dev asked that "the game docks should mention the obsticals pass sound where possible", then "Only mention it in the files that matter": readme.txt (game tab), endless_runs.txt (a pass sound section), timed_runs, free_runs, practice_runs and hardcore_runs (a line each), not the obstacle documents; the entry, reworded for the drop: "Added a sound when you pass an obstacle, in every kind of run, practice included, rising in pitch the longer you keep passing them and coming down a little each time something catches you, which you can turn off in the game tab of the settings menu." 4.0 at 12 of 20. PLAN COMPLETE.
The dev: "it says rizing in pitch, but practice does not have that." Entry now: "Added a sound when you pass an obstacle, in every kind of run, practice included, which rises in pitch the longer you keep passing them and comes down a little each time something catches you, though it stays at its normal pitch in practice, and which you can turn off in the game tab of the settings menu."
The dev: "better to split the entry because there's now a setting to turn it off." Two entries: "Added a setting to the game tab to turn the sound for passing an obstacle on or off, on by default." on top of "Added a sound when you pass an obstacle, in every kind of run, practice included, which rises in pitch the longer you keep passing them and comes down a little each time something catches you, though it stays at its normal pitch in practice." 4.0 at 13 of 20.
