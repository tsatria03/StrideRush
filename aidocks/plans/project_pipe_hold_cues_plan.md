---
name: project_pipe_hold_cues_plan
description: SETTLED, 3 sections, not built (2026-12-07, for 4.2): the hold loop's volume falling with good turns and rising with waiting and slips, and the screw sounds' pitch climbing in cents with good turns and dropping on slips; follows the pipe touches; Q&A log
metadata:
  type: project
---

# Pipe hold cues plan

Follows [[project_pipe_touches_plan]] (hold.ogg looping from the grab until the pipe is tight or bursts) and [[project_pipes_plan]].

The dev, 2026-12-07, "Discuss only. These are patenchal sections. We could also considering dooing a combanation of both.":
- 1A. Make the hold loop volume much quieter, and gradually turn it up as you screw them in.
- 1B. Make the hold loop volume much quieter, and gradually turn it up the longer you wait, and or you screw them improperly.
- 2A. What section 1 adds, but also increase the hold water's pitch as well as you screw them in.
- 2B. What section 1 adds, but also increase the hold water's pitch the longer you wait, and or screw incorrectly.

Claude's view: each of volume and pitch should carry one meaning. Danger (waiting toward a burst, slips) is new information, since a burst comes with no warning today: the burst deadline is ladder_rung_time() after the last good turn, 2 s on easy down to 1 s on chaos. Progress is already marked by each screw sound. Recommended volume for danger (1B) and pitch for progress (2A). The dev then wondered if the labels were backwards ("did I get those sections backwards?"), and asked for "a propper plan for this so you can ask the right questions".

## How the hold works today (pipe.nvgt)

hold plays looping and stationary from the grab (pipe.holdslot), stopped by stop_pipe_hold() as the pipe goes tight, bursts, or is passed or cleared. screw_turns counts good quarter turns against screw_pipe.presses; screw_deadline (runtimer) is when the pipe bursts without a press, reset on each good turn; slip_wrench() sprays, takes pipe_slip_damage and restarts the partial turn (screw_turn_start). The pipe helper turns the wrench by itself; the autopilot uses pipe_next_dir().

## Open questions (one at a time)

1. Which meaning goes with volume and which with pitch.
2. The danger cue: what raises it (waiting, slips or both), how quiet it starts and how loud it gets, and what lowers it again.
3. The progress cue: how far it climbs by the last turn, and whether a slip takes any of it back.
4. Before the screwing starts: what the hold does between the grab and reaching the pipe.
5. The pipe helper, the autopilot and practice, and modes.ini values.
6. The docks and the changelog entry.

## Q&A log

Q1 (2026-12-07): Which meaning goes with volume and which with pitch? Claude offered A, volume danger and pitch progress (recommended), and B, the reverse. Dev: "Let's start with volume. The leak should get quieter if you screw them in propperly, but get louder if you do anyting else." Settled for volume: it carries both, down with good turns and up with everything else (waiting, slips); pitch is still to decide (Q3).

Q2 (2026-12-07): How the volume moves? Claude proposed: 0 dB at the grab; each good quarter turn down a step, sized so every pipe ends at -20 dB when tight; waiting climbs smoothly from the progress level back toward 0 dB, reaching it at the burst deadline, the next good turn dropping it back; a slip +5 dB at once; never above 0 dB. Dev: "do you mean -20db" (yes), then: "This would work if I only had to complete 1 single turn, so 5 per screw, but a mode can have multiple turns, so therefore the volume would want to go much quieter. Example, 4 quarters equals -20, 8 quarters equals -40, 12 quarters equals -60, etc." So a fixed step per quarter turn. Claude noted that below about -50 dB the hold is silent, so a late stall on a long pipe would swell from silence, and offered A, no limit, or B, a floor (recommended). Dev: "I'd say a configurable floor will do it, including the step size. What do you recommend for those? I'd say 5 as the default, but not sure about the min and max." Claude recommended pipe_hold_step 5 (0 to 20), pipe_hold_floor -40 (-100 to 0), and pipe_hold_slip 5 (0 to 40). Dev: "I'd say 5 and -50 for the defaultd." Settled: pipe_hold_step 5 dB (0 to 20), pipe_hold_floor -50 dB (-100 to 0), pipe_hold_slip 5 dB (0 to 40), all in [pipes]; at 5 and -50 a pipe reaches the floor after 10 good quarter turns.

Q3 (2026-12-07): The pitch? Claude offered A, pitch up with good quarter turns as a progress meter (recommended); B, pitch for danger; C, none. Dev: "actually, put the floor back to -40. As for the pitch, that will not be used for the hold loop as volume takes care of that. Instead, I have something else in mind for pitch." Settled: pipe_hold_floor default -40 dB (range -100 to 0), so a pipe reaches the floor after 8 good quarter turns; the hold's pitch never changes; the dev has another use for pitch, to hear next.
Q3 follow-up (2026-12-07): Dev: "I was thinking it would control the screwing sounds, but I'm not sure in what way as you can't really screw it left right? I mean unscrew". Claude offered A, overall progress, each good quarter turn's screw a little higher, a slip dropping it back to where the undone partial turn started (recommended); B, the four quarters of each turn at four rising pitches, starting over each turn; C, pitch by pace; with about 3 a quarter and a cap. Dev: "What about a pitch step size of 5, but it cannot go higher then 140, just like the volume. I mean the floor can be configurable too." Settled: A, the screw sound's pitch 100 plus pipe_screw_pitch_step (5) per good quarter turn so far, capped at pipe_screw_pitch_cap (140), both in [pipes] (step 0 to 20, cap 100 to 200), so it reaches the cap after 8 good quarter turns, as the hold reaches its -40 floor; a slip's undone partial turn takes its pitch back with it.

Q4 and Q5 (2026-12-07): Claude proposed: the hold at 0 dB from the grab until you're held at the pipe, the waiting swell starting with the pipe's own clock; the pipe helper, the autopilot and practice sounding the same; the five values in [pipes]. Dev: "yes that's good. But what happends if you do anything else on thepipe?" Claude listed each action: a good turn (-5 dB, screw +5 pitch), waiting (the swell), a wrong or rushed press (a slip, +5 dB, the partial turn's progress taken back), presses in the slip cooldown and other keys (ignored, the swell running on), and asked whether cooldown presses should add a small jump. Dev: "When you say small jump, do you mean in volume, or pitch" (volume), then: "Ignore it. As for pitch, it should work like the obstical's pass pitch where it lowers it if you mess up." Settled: cooldown presses and other keys leave the hold alone; the screw pitch works like the obstacle pass sound's (stats.nvgt, hit_pitch_drop), its own value that climbs with good turns and drops by a set amount on a slip, never below 100; the drop's size is the next question.
Claude proposed pipe_screw_pitch_drop 10 (0 to 40). Dev: "Before I answer, how many cents would it be if the pitch was at 101?" (about 17; 105 about 84, 140 about 583; percent steps aren't even in cents, and the pass sound is set in cents). Dev: "To be consistent, I want this in cents, and we can re-evaluate the new amounts." Settled: the screw pitch's step, cap and drop in cents, as pass_pitch_cap and hit_pitch_drop; new amounts next.
Claude proposed pipe_screw_pitch_step 75 cents (0 to 200), pipe_screw_pitch_cap 600 (0 to 1200, reached after 8 quarters as the hold's floor), pipe_screw_pitch_drop 150 (0 to 1200, never below normal). Dev: "Let's change that, instead of 75, it will be 50." Settled: step 50 cents; whether the cap and drop follow is the next question.
Claude offered keeping the cap 600 and drop 150 (the cap after 12 quarters) or a cap of 400 and a drop of 100 (back to 8 quarters, finishing with the hold). Dev: "how many cents is pitch 120" (about 316), "What pitch is exactly 400cents" (125.99, a major third, reached after 8 quarters), then: "I think that's a good idea." Settled: pipe_screw_pitch_cap 400 cents, so the screws top out with the hold's floor, and pipe_screw_pitch_drop 100 cents (2 quarter turns' worth), the pair offered with it.

Q6 (2026-12-07): The docks and the entry? Claude proposed one entry and the pipes.txt and game_values.txt changes. Dev: "Please make another 2 entries. one for volume, and for pitch". Claude proposed the two entries and 3 sections; dev: "yes". Settled.

## THE PLAN IS SETTLED (2026-12-07)

The hold's volume (dB, 0 at most): 0 from the grab until you're held at the pipe; each good quarter turn lowers it pipe_hold_step (5, 0 to 20) toward pipe_hold_floor (-40, -100 to 0); from the last good turn it swells smoothly back toward 0 as screw_deadline nears, reaching 0 at the burst, the next good turn dropping it back to its progress level; a slip adds pipe_hold_slip (5, 0 to 40) at once; presses in the slip cooldown and other keys do nothing to it. The hold's pitch never changes.
The screw sounds' pitch (cents, as the obstacle pass sound): 0 when you reach the pipe, each good quarter turn's screw pipe_screw_pitch_step (50, 0 to 200) higher, up to pipe_screw_pitch_cap (400, 0 to 1200, a major third, pitch 125.99), a slip dropping it pipe_screw_pitch_drop (100, 0 to 1200), never below 0; at these defaults the screws reach the cap after 8 good quarter turns, as the hold reaches its floor.
The pipe helper, the autopilot and practice sound the same. All six values in [pipes].

Sections:
1. The hold's volume.
2. The screw pitch.
3. Docks: pipes.txt, game_values.txt's six values, and the two entries, 4.2's 8th and 9th: "Made it so a pipe's holding sound now gets quieter with each good turn, and louder the longer you wait or when the wrench slips, with values in modes.ini to change how much." and "Made it so a pipe's screw sounds now rise in pitch as you tighten it and drop when the wrench slips, with values in modes.ini to change how much."

## Build notes

Section 1 BUILT (2026-12-07, not yet tested): pipe_hold_step 5, pipe_hold_floor -40, pipe_hold_slip 5 (tuning.nvgt, [pipes] in modes.nvgt and modes.ini). pipe.nvgt: hold_level (dB, reset to 0 in start_screw()), lowered by pipe_hold_step on each good quarter turn down to the floor, raised by pipe_hold_slip on a slip, never above 0; pipe_hold_volume() from pipe_update() every frame while screwing, not placing: hold_level times (1 - waited), waited the share of screw_last_at to screw_deadline gone by, so the swell reaches 0 dB at the burst and a good turn (which moves screw_last_at and the deadline) drops it back; applied through update_sound_start_values() only when it moves 0.1 dB or more. Slip cooldown presses never reach pipe_turn()'s counting, so they change nothing.
The dev, before testing: "There's one think I forgot to mention. The main loop.ogg sound is supposed to stop playing if you grab a pipe." Done: grabbing destroys the leak loop (loopslot) as hold starts, so hold takes over from it.
Section 1 tests: 1 of 2 (the leak stops at the grab, the hold fades with good turns) PASSED, with: "lower the step size to 4, not 5." pipe_hold_step is now 4 (tuning.nvgt and modes.ini), so the hold reaches its -40 floor after 10 good quarter turns, 2 after the screw pitch's 400 cent cap at 8.
The dev, told the floor would then come 2 quarter turns after the pitch cap: "Actually, revert that." pipe_hold_step is back to 5, so both finish after 8 good quarter turns.
2 of 2 (the hold swells to full at a burst, jumps on a slip, cooldown presses ignored, good turns bring it back down) PASSED. Section 1 COMPLETE.
