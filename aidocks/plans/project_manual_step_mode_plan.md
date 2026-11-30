---
name: project_manual_step_mode_plan
description: SETTLED (2026-11-30, for 3.2, 7 sections): Classic steps and Rhythmic steps inside endless and timed runs, Z and C as feet, the drift model with scuff and drag sounds, trips and falls; began as a Rhythm run mode; Q&A log
metadata:
  type: project
---

# Manual stepping mode plan

The dev (2026-11-29), after asking what happens on a treadmill if you don't keep in step: "In stride rush, would that basicly be manual stepping?" then "Do you think this would better suit a new mode of some kind?" (Claude: yes, a mode, so endless records and achievements keep their meaning, it gets its own records like timed runs, and it can tune its own speeds) and "Let's start the plan, but talk about what to call that game mode".

## Facts

- Today the step timer moves you one tile a tick (step_check(), game.nvgt) with a footstep each time; the player never presses to walk.
- The play game modes, in order: practice run, endless run, timed run, free run (debug run in source only). Each is "<word> run".
- Claude's notes from the discussion: a treadmill's whole point is matching the belt's pace; a little off and you drift and recover, well off and you stumble or trip, stopping dead throws you off; at 10 steps a second, stepping yourself would be ten presses a second, so the mode needs its own speeds.

## Q&A log

Q1. The mode's name, in the "<word> run" pattern: Treadmill run (Claude first recommended), Paced run, Step run or Manual run; nothing with "stride".
Dev: "I'm deciding between Treadmill run, or Paced run, but idk witch is better." Claude compared them, still leaning Treadmill for clarity.
Dev: "Doesn't a Treadmill have a moter though? Recall that this game takes place outside for the most part, unless they make there own enviornment of course." Claude agreed: a treadmill is an indoor gym machine, which clashes with the outdoor environments; recommended Paced run instead (still to confirm).
Dev: "think of other names, but keep the run sufix". Claude offered Rhythm run (recommended), Cadence run, Tempo run, Footwork run, Lockstep run, Steady run, and Paced run.
A1 (dev): "I like that. rhythm run." The mode is Rhythm run.

Q2. How do you step: two foot keys, alternating like a ladder's hands (recommended), or one step key?
Dev: "I know with ladders you have to use your hands to climb right?" Claude: yes, hand over hand, the same hand twice collapses it, too slow collapses, too fast falls off; a model for feet; recommended separate foot keys, not the hand keys, which are busy on the belt.
Dev: "I suggest making left/right arrows to step, and take them out of the lane bindings in keyboard.ini." Claude: bindings are shared by every mode, so lanes would leave the arrows everywhere, and the binding screen blocks one key doing two jobs.
Dev: "I wonder if it could be context dependent?" Claude: possible, with step actions read only in Rhythm run and allowed to share keys, but needing new clash rules and a gap if lanes were only on the arrows.
Dev: "What if z/c were your feat, and the statuses that previusley belonged there can go in the pause menu. What do you think?" Claude: better; Z left foot and C right foot, side by side; arrows stay on lanes everywhere; no special clash rules; view session statuses already lists speed and distance, so info_distance (Z) and info_speed (C) just go; X (ammo) sits between them, a harmless slip to watch for; Z and C idle outside Rhythm run; joystick buttons to settle.
A2 (dev): "yes". Two alternating foot actions on Z (left) and C (right), read in Rhythm run; info_distance and info_speed removed from the keys, their readouts living in the pause menu's session statuses.

Q3. What happens when you don't keep pace: a drift model (recommended: a good step on the beat moves you on and wins back ground; a late or missed step slips you back with a scuff; the same foot twice stumbles you back further; drift too far and you're thrown off the back, a life lost or a death, then set back in the middle; drift audible as you near the edge; obstacles keep coming on time), or no drift, each mistake a small hit?
Dev: "What is a scuff?" Claude: a shoe dragging on the ground instead of lifting cleanly; noted the new sounds the mode needs (scuff or slip, stumble, thrown off, maybe an edge warning), sounds first.
A3 (dev): "Yes." The drift model.

Unlock and direction (2026-11-29):
- Dev: "When would it be unlocked? I always want free run to unlock last." ([[feedback_free_run_unlocks_last]]) Claude proposed 5 counted medium endless runs, when hard opens.
- Dev: "Look at the toy mania game modes because I was thinking that in the endless run menu, you would have something like auto and manual, just like timed runs would have. I recommend this over a seprat global mode." ToyMania has two games (toy collector, toy defender), each with an endless and a timed mode, then a difficulty. Claude agreed: manual stepping becomes a choice inside endless run and timed run, not a separate mode; recommended manual runs keep their own records and statistics (as timed runs are kept apart from endless), difficulty unlocks shared, and manual stepping itself opening after 5 counted medium endless runs.
- Dev: "That sounds right for the most part, but I want to discuss the names inside the endless an timed run games". So "Rhythm run" as a mode is dropped; the two stepping choices' names are next (Q4).

Q4. The two stepping choices' names: Auto and Rhythm (recommended), Automatic and Manual, Carried and Stepping, or Classic and Rhythm; each with a describing sentence as ToyMania's modes have.
Dev: "For the first one, what about auto classic? Each mode will still have it's own descriptions regardlss." Claude asked whether "Classic" or "Auto classic", recommending "Classic".
A4 (dev): "How about this. classic steps and rhythmic steps? What do you think?" Claude agreed: both end in "steps", so the menu says the choice is about stepping, and "classic" and "rhythmic" are both describing words, so they pair. The choices are Classic steps and Rhythmic steps.

Q5. The order: mode (endless or timed), then steps (Classic or Rhythmic), then difficulty, as ToyMania picks game, mode, difficulty; the steps menu skipped while Rhythmic steps are locked?
A5 (dev): "I want the second mode to still show up, but say locked like all other modes already does." The steps menu always comes, with Rhythmic steps listed locked until opened, such as "Rhythmic steps. Unlocked after you get through a real door in 3 easy endless runs." (the count settled in Q8), and choosing it while locked says so and stays, like a locked mode or difficulty. Order mode, steps, difficulty kept.

Q6. Speed: classic tops out at 5 to 20 steps a second, too fast to step yourself; recommended the same starting speeds and a lower top for rhythmic steps, 4, 5, 6, 7 and 8 steps a second from easy to chaos, with the usual speed-up until then.
A6 (dev): "I'm not sure because I'd have to test each speed myself to really know." Settled as starting values in tuning.nvgt, one per level, to be tuned in testing; a debug option to try them easily is worth adding.

Q7. The sounds (sounds first): Claude suggested scuff (a late or missed step), stumble (the same foot twice), thrown (drifting off the back) and an edge warning; voiced in the gender folders or shared?
Dev: "I'll find the sounds, but untill then, please do not write anything yet." The plan was held in user/held_plans while the ledge lanes plan was built, then restored.
Found (2026-11-29, in b6f7f2c): scuff.ogg in every surface (default's concrete to concrete8), and main/misc/global dragstart, dragstep and dragstop. The dev moved the ledges out of platforms for this: "I could not find any scuff sounds for them for the manual step plan." And: "scuff sounds do not apply to ledge sounds." So a missed step on a hazard's or floor breaker's ledge plays no scuff. What the drag sounds are for is still to settle (Q9).

Q8. Unlocks, discussed while the plan was held:
- Dev: "Right now, each game mode is unlocked at once right? I'm wondering if it's possible to unlock the second mode sepratly?" Claude: rhythmic steps were planned as one unlock for both endless and timed; they could open separately per mode, as ToyMania's sub modes do (3 games of the first mode, 5 for its second game).
- Dev: "I was gonna say 5 easy classic step runs." Claude: that's the 5th easy run opening medium, timed runs and rhythmic endless at once, three dialogs. Dev: "Oh no. I do not want 3 dlgs to pop up at once. What about 3 easy."
- A8: rhythmic steps in endless runs open after 3 counted easy classic endless runs, a dialog of their own; medium and timed runs still after 5. Rhythmic steps in timed runs: still open (Q8b). The dev first made timed difficulties need 5 runs like endless ([[project_timed_unlock_five_plan]]). Free run still unlocks last ([[feedback_free_run_unlocks_last]]).

Q8b. Rhythmic timed's unlock: 5 rhythmic endless runs (recommended, matching timed's new 5) or 3?
- Dev: "I think every unlock should be 5, not 3." Claude: 5 easy for rhythmic endless brings back the three dialogs; suggested 5 medium, and flagged rhythmic timed possibly coming after free run.
- Dev: "What if we move free runs to unlock after 5 insaine timed runs? It seems super close to clashing." Claude compared 5 insane timed runs (20+ timed runs, free run behind a mode some skip) with 5 insane endless runs (with chaos); recommended endless.
- A8b (dev): "I'm beginning to think this hole unlocking thing is more complicated than I thought. I have a better idea. Each game sub mode should still have difficulty modes, plus difficulty unlocks. As for the game modes themselves, we can worry about that later. Each top level game plus sub mode should be fully unlocked for now."
  So: mode locks are set aside for now. Every mode and sub mode is open; each sub mode (classic endless, classic timed, rhythmic endless, rhythmic timed) keeps its own difficulty chain, 5 runs a level. The earlier unlock answers (A5's locked line, A8's 3 easy runs) are replaced. Whether existing mode locks (endless after hazard practice, timed after 5 easy, free after 5 hard) go now too was asked next.
  Dev: "Make the mode menu full open, just for now." Done as its own change (3.2's 8th entry): endless_unlocked(), timed_mode_unlocked() and free_mode_unlocked() return true, the old rule noted in each comment; the mode unlock lines are gone (practice's endless line and the timed and free dialogs); difficulty unlocks unchanged.

Q9. What the drag sounds are for. A9 (dev): "The drag sounds are for when you fall behind on the belt. A few seconds after you do not press the left and right arrow keys, it will play the drag start followed by drag step. The step sound plays at the same time as your platform steps, non looping. So timed. The scuff sounds play as soon as you stop moving yourself. They usually last a second or 2, but you can check how long each one is to match the file by length like the weapon reload sounds. The drag start sound will play after that. The drag stop sound plays if you either A, take steps again, and resink with the belt, witch also stops the drag step sounds. Or B, you go too far back without moving, and you fall off it. We can talk about falling later."
So, as Claude reads it:
- Stop stepping and the surface's scuff plays at once (none on a ledge); its own length, measured like a reload sound, sets when the drag begins.
- Then dragstart, then dragstep once per belt step, timed with the beat (a one-shot each step, not a loop), while you're being carried back.
- Step in time again and dragstop plays, the drag steps stop, and you're back in step.
- Drift too far back while dragging and dragstop plays as you fall off (the fall to be planned later).
The dev said "the left and right arrow keys"; asked, the dev: "oh sorry. I meant z and c". The feet stay on Z and C (A2).

Q10. What counts as back in step: two good steps in a row (recommended) or one?
A10 (dev): "You need to take at least 3 to 6 good steps. Your platform sounds will play along with the drag step sounds untill you resink. When I say 3 to 6 steps, I mean 6 to 12 actual steps." So 3 to 6 left-and-right pairs, 6 to 12 presses, each on the beat and alternating; your own surface footsteps play on each good step alongside the drag steps until you're back in step, then the drag steps stop with dragstop.
The dev pointed Claude to reference walking code (zip archives in user/, games the dev didn't make; never name them in memory). What it shows, as general technique: the foot you just used is ignored until the other foot steps, so hammering one key does nothing; your tempo is read as the average gap over your last 5 steps; a rhythm that's too fast trips you, which locks input for 2 s before recovering; standing still for about 2 s plays a weight-shift shuffle and frees either foot.

Q11. How the 3 to 6 pairs are decided: by how long you were dragged (recommended: a short drag 3 pairs, the longest, nearly off the back, 6), at random, or fixed per difficulty?
A11 (dev): "it depends on how long you are dragged"

Q12. The same foot twice: ignored (recommended, as the reference does) or a stumble?
A12 (dev): "it will play the platform fall sound." A stumble, heard as the surface's fall sound (platforms/<surface>/fall). What it does next was asked (Q12b).

Q12b. After the stumble's fall sound: the drag starts at once, in place of the scuff, dragstart following when the fall sound ends (its length, as a scuff's), recovery the usual 3 to 6 pairs (recommended)? And on a ledge: drop you in, as a lane change there does (recommended), or ignore it?
A12b (dev): "I agree with your first recommendation". The stumble starts the drag at once. The ledge case was asked again.

Asked again: a stumble on a ledge, drop you in (recommended) or ignored? A12c (dev): "yes." A stumble on a hazard's or floor breaker's ledge drops you in, the ledge's fall with the drop, the same as a lane change there.
Dev: "Also, waiting without walking will play the scuff right?" Claude: yes; missing a beat with no step is stopping, so the surface's scuff plays at once, then the drag after it (on a ledge, no scuff: the drag starts straight away).

Q13. How exact is a good step: judged by your recent pace (the average of your last few step gaps, as the reference does), good if it's the other foot and the pace is within about a quarter of a step either side of the belt's; too slow is missing the beat (scuff, then drag); too fast trips you, its sound and effect settled with the fall later?
A13 (dev): "yes"

Q14. When don't you step: stepping pauses, with no scuff or drag, in the air (a jump or a trampoline flight), crouched, on a slide or glide, carried through a real door, climbing a ladder, repairing a floor breaker, and set down after a force field's throw or a teleport; the belt carries you as now, and afterwards either foot may start, the pace judged fresh.
Dev: "YOu can't exactly jump and or crouch and step at the same time right? I mean walking wile doing either or." Claude: right, in the air there's nothing to step on, and crouched you can't really walk; so neither needs steps, and a well-timed jump or crouch never costs a beat.
A14 (dev): "yes"

Q15. Records: rhythmic runs kept out of the endless statistics and achievements (as timed runs are); their own records for endless and timed (runs played, best distance, timed wins, steps taken, drags, stumbles, falls off the belt); no rhythmic achievements yet; the session results showing the stepping counts?
A15 (dev): "Usually achievements come with stats, but we can do that in a later section." So rhythmic achievements are part of this plan, built on those records, in a later section of their own.

Q16. Falling off the back: too many drag steps (about 8 at the slowest, scaled by speed); dragstop then the surface's fall (a ledge's on a ledge); a life lost and set back in step, or the run's end on the last life (a practice death in practice); a trip from stepping far too fast softer: the surface's fall and feet locked 2 s, no life lost?
A16 (dev): "falling back will cost one life, while falling when stepping will cost 10percent of your health, not a flat amount". Falling off the back costs a life; a fall while stepping costs 10 percent of your full health. Which falls count as "while stepping" (the trip from rushing, the same-foot stumble, or both) was asked next.

Sounds (dev, 2026-11-30): "I added propper trip sounds for concrete. Those will be used for non fadle falls." trip.ogg in every default surface (concrete to concrete8). So a fall while stepping (non-fatal: the 10 percent kind) plays the surface's trip, not its fall; the surface's fall stays for falling off the back and deaths. Eight loose copies (concretetrip.ogg to concrete8trip.ogg) also sit in sdr/sounds' root, seven of them different from the placed files; deleted at the dev's word.
A16b (dev): "yes for both." The 10 percent, with the surface's trip, applies to the same-foot stumble and to tripping from rushing alike; on a ledge both drop you in. Assumed: a worn shield takes it, and low health can lose a life to it, as with any blow.

Q17. Other modes: free run gets a console option to switch between classic and rhythmic steps at any time (records never count there); practice stays classic; a source-only debug option for steps (recommended)?
A17 (dev): "yes. call it modify step mode." The free run console item is "modify step mode", with classic steps and rhythmic steps.

Q18. Joystick feet: the free triggers, left trigger for the left foot and right trigger for the right (L2 and R2 on a DualSense), rebindable?
A18 (dev): "yes"

Q19. The changelog, two entries filling 3.2 (9th and 10th): "Added rhythmic steps to endless and timed runs, chosen alongside classic steps, where you take every step yourself with Z and C in time with the belt, slipping back if you fall behind, with records and achievements of their own." and "Removed the Z and C readouts for your distance and speed, which are now in view session statuses in the pause menu, since Z and C are your feet in rhythmic steps." Seven sections.
A19 (dev): "Yes. That works. split the commits after recording."

## Settled design

- After endless run or timed run, a steps menu: Classic steps (the belt steps for you) and Rhythmic steps (you step yourself), each with a describing sentence, both always open; then the difficulty. Each of the four (classic and rhythmic endless and timed) has its own difficulty chain, 5 runs a level, counted as that mode counts. Every mode is open for now ([[feedback_free_run_unlocks_last]] on hold). Free run: console "modify step mode" (classic steps, rhythmic steps). Practice stays classic. A source-only debug option for steps.
- Feet: two actions, left foot on Z and the left trigger, right foot on C and the right trigger, rebindable; info_distance (Z) and info_speed (C) lose their keys, their readouts staying in view session statuses.
- The beat: the step timer still ticks at the run's speed; a step is good when it's the other foot and your recent pace (the average of your last few step gaps) is within about a quarter of a step of the belt's. Good steps play the surface's footsteps as now.
- Rhythmic top speeds: starting values 4, 5, 6, 7 and 8 steps a second from easy to chaos, starting speeds as classic, to be tuned in testing (a debug option to try them).
- Stepping pauses, with no scuff or drag, in the air (a jump or a trampoline flight), crouched, on a slide or glide, carried through a real door, on a ladder, repairing a floor breaker, and set down after a force field's throw or a teleport; afterwards either foot may start, the pace judged fresh.
- Slipping: a missed beat or stopping plays the surface's scuff at once (none on a ledge); after the scuff's own length (measured like a reload sound), dragstart (main/misc/global), then dragstep on each belt step, a one-shot timed to the beat, while you're carried back. Recovering takes 3 to 6 good left-and-right pairs, more the longer you were dragged; your footsteps play alongside the drag steps until then; then dragstop and the drag steps end.
- Falling off: dragged too far (about 8 drag steps at the slowest, scaled by speed): dragstop, the surface's fall (a ledge's on a ledge), a life lost, set back in step in the middle; the run's end on the last life, a practice death in a free run on practice deaths.
- The same foot twice is a stumble, and stepping far too fast a trip: each plays the surface's trip and costs 10 percent of your full health (a worn shield takes it; low health can lose a life). A stumble starts the drag at once, dragstart after the trip sound's length; a trip locks your feet for 2 s. On a hazard's or floor breaker's ledge either drops you in (the ledge's fall with the drop), as a lane change there does.
- Records: rhythmic runs stay out of the endless statistics and achievements; their own records for endless and timed (runs played, best distance, timed wins, steps taken, drags, stumbles, trips, falls off the belt); the session results show the stepping counts; rhythmic achievements built on them.
- Sounds in place: scuff and trip in every default surface; dragstart, dragstep and dragstop in main/misc/global.

## Sections (PLAN SETTLED 2026-11-30)

1. Keys: the foot actions (keyboard.ini, joystick.ini, the binding screens), info_distance and info_speed unbound.
2. Menus: the steps menu after endless and timed, the rhythmic flag through the run, free run's modify step mode, the debug option.
3. Stepping: the beat, good steps by recent pace, the pause cases, the rhythmic top speeds (tuning.nvgt).
4. Slipping: scuff, the drag sounds and timing, recovery by drag length, falling off, stumbles and trips, ledges.
5. Records and statistics, and the session results.
6. Achievements on the rhythmic records.
7. Docks, then the two changelog entries (3.2's 9th and 10th of 10).

## Build log

Section 1 BUILT (2026-11-30, with section 2 at the dev's word, "please try to do sections 1 and 2, if they are small"): foot_left (Z) and foot_right (C) in keyboard.ini's [movement] after the lanes, press only, no repeat. The dev then edited keyboard.ini: info_distance and info_speed removed outright, and :repeat taken off jump, the lanes, the hands and reload (so each acts once per press); at the dev's word ("Yes. take them off") the two actions left joystick.ini and game.nvgt too, with distance_phrase() (the distance and speed stay in view session statuses), and the 3.0 changelog entry on held keys and keyboard_and_joystick.txt were corrected. joystick.ini: foot_left=LEFT_TRIGGER, foot_right=RIGHT_TRIGGER. The triggers are axes in SDL (joy.z and joy.r_z, 0 to 65534), so key_config.nvgt names them as buttons KC_LEFT_TRIGGER (100) and KC_RIGHT_TRIGGER (101), well past the DualSense's own buttons (its mic button is SDL's 15), read through extra_button (stick_button() and update_triggers() in joystick.nvgt) with trigger_press_at 32768 and trigger_release_at 16384 (tuning.nvgt); the binding screen captures a pulled trigger and says "left trigger" and "right trigger". Nothing reads the feet until section 3.

Section 2 BUILT (2026-11-30): globals/steps.nvgt holds rhythmic_steps, rhythm_level_runs and rhythm_timed_level_runs (saved as rhythm_runs_<level> and rhythm_timed_runs_<level>), and step_mode_name(). play_game(): mode, then choose_steps() (classic first, the last pick focused), then the difficulty, escape stepping back one menu at a time; difficulty_unlocked() and the lock lines read the chain for the mode and steps ("3 more easy rhythmic runs"); unlock dialogs "Rhythmic difficulty unlocked: Medium is now available for rhythmic endless runs." and "Rhythmic timed difficulty unlocked: ...". Until section 5, rhythmic runs count nothing else: stats_counting is false (so, as in timed runs, no session results, gold packs or shop), count_timed_run() counts only the chain and skips the timed records and achievements, and the after death menu says how the run ended with no results. Free run: "modify step mode" after modify spacing, classic for each new free run, kept through replays, and a "step mode" line in view current setup. Debug: "Choose the steps you want to take." (the dev's wording, replacing "Which steps do you want to take?"), first after the lives question, then moved at the dev's word to right after the speed question (environment, spawn, speed, steps, footsteps, heartbeat, lives). Practice resets to classic.

Tests (2026-11-30, sections 1 and 2 together), all 6 passed: 1 keyboard bindings (feet on Z and C, the distance and speed actions gone); 2 joystick bindings (feet on the triggers, a pulled trigger captured, a held one ignored until let go); 3 the steps menu and stepping back; 4 the rhythmic chains apart from classic (1 of 5, "rhythmic" and "rhythmic timed" lock lines); 5 free run's modify step mode, its setup line, classic again in a new free run; 6 the debug steps question and practice staying classic. Then the question's move after the speed and its new wording passed too.

Section 3 BUILT (2026-11-30; the dev commits it after testing, unless bugs turn up): steps.nvgt's rhythm_check() each run frame after hand_check() reads foot_left and foot_right (both on one frame: the foot that isn't the last one); take_rhythm_step() ignores the same foot twice, keeps the last rhythm_pace_steps (4) gaps on runtimer, and plays play_step() when their average is within rhythm_pace_window (25) percent of current_step_time(); the first step after a fresh start is always good; a gap over rhythm_restart_beats (2) beats starts fresh. The tick still moves the belt but plays no footstep with rhythmic steps. rhythm_paused() (not grounded, crouched, sliding or gliding, door_moving, climbing, repairing, free_standing()) resets the pace every frame; reset_rhythm() also in reset_run(), cancel_movement() (throws, teleports, set-downs, doors, ladders, floor breaker edges) and modify step mode. Tops: rhythm_top_step_times {250, 200, 167, 143, 125} in run_top_step_time(), the last for a debug or free run with no level; has_joined() lets anything joining past a rhythmic top join at the top (easy's 200 joiners, barriers, powerups, winds, vehicles and aircrafts, at 250); speedup_check() no longer slows a debug start already past the top. Until section 4, an off-pace or same-foot step is simply silent, and stopping costs nothing.
- Asked what the schedule note meant, the dev: "keep them joining." (the five types joining at rhythmic easy's top of 250).
- Dev: "on classic, it can reach a top speed of 20steps, but what about on the new mode?" Claude: rhythmic chaos starts at 3.3 steps a second, as classic chaos does, and tops out at 8 (125 ms), everything in the mix from the start as on classic chaos; Rush Hour can push it speedup_amount past that, about 8.7. A starting value to tune in testing.
- Tests (2026-11-30), all 5 passed, on a debug run (spawn nothing, 500 ms): 1 good steps (silence until you step, a footstep on each step in time); 2 bad steps (the same foot twice silent, too fast or slightly too slow silent within a few steps, a stop of over 2 beats starting fresh with a footstep); 3 pauses (no steps in the air or crouched, fresh after landing or standing); 4 classic unchanged (footsteps on the beat, Z and C silent); 5 the triggers as feet and modify step mode switching mid-run. The dev committed section 3 as f03b4ee ("Major movement enhancements."), with a keyboard.ini change of the dev's own: the arrows moved from the lanes to the feet, so lane_left=Q, lane_right=E, foot_left=Z,LEFT and foot_right=C,RIGHT. Section 7's docks must follow (the keyboard document's lane and feet lines, the readme, and the changelog entries' key names).

Section 4 BUILT (2026-11-30): in steps.nvgt. rhythm_slip 0 in step, 1 slipping, 2 dragged.
- A missed beat: no step for rhythm_miss_percent (150) of a beat, or rhythm_start_beats (4) after a fresh start, or a step whose pace is too slow; the scuff (none on a ledge), then dragstart after p.get_sound_length() of it, then dragstep on every tick (rhythm_beat() from step_check(), where the footstep used to be). The old "a gap over 2 beats starts fresh" (rhythm_restart_beats) is gone.
- rhythm_back counts beats with no good step since the last; good steps hold you. Off the back at rhythm_fall_beats(): rhythm_fall_time (4000 ms) of beats, never under rhythm_fall_min (8), so 8 at 2 steps a second and about 32 at 8, the same 4 seconds; Claude's reading of "scaled by speed". Recovery: rhythm_pairs_needed() pairs, 3 plus 3 x the furthest back / the fall beats, capped at 6; good steps during the scuff count; then dragstop.
- Falling off: dragstop, lose_life() (split out of take_damage() in lives.nvgt, the same codes) and the ground's fall (a ledge's on a ledge); fatal: end_run_hit() (death, then the fall), a practice death on practice deaths; cause "belt_fall".
- Stumble (same foot) and trip (pace too fast over at least 2 gaps; over 1 gap just no footstep): rhythm_fall_blow(): on a ledge ledge_slip(true); otherwise the ground's trip and take_damage(10 percent of max_health(), scaled false: no level share, a shield and defence still apply), the voice's hit unless shielded; causes "stumble" and "trip". Then the dev: "Actually, the trip damage should be scaled per difficulty. So 2, 4, 6, 8, 10." So rhythm_trip_percents {2, 4, 6, 8, 10} from easy to chaos by scaling_level() (a free run's own level), 10 with no level, still unscaled by level_damage() since the percent is the level's.
- Then the dev: "One more thing to tune. The fall back damage. easy 60percent, medium 70percent, hard 80percent, insane 90percent, and chaos 100percent. not a flat hp amount." So falling off is no longer a whole life: rhythm_fall_percents {60, 70, 80, 90, 100} of max_health() through take_damage(scaled false), a shield and defence applying, 100 with no level, the voice's hit with the fall unless shielded; a life goes only when health runs out. rhythm_level_percent() serves both arrays. lose_life() stays split out of take_damage(), used only there.
- Pausing (a jump, a crouch and the rest) during a drag ends it with dragstop. ledge_slip_by_step gives a stepping slip its own practice death lines; new lines for belt_fall, stumble and trip, and end cause texts; a free run on no deaths requeues nothing for them.
