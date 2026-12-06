---
name: project_pipes_plan
description: SETTLED (2026-12-06, 4.0, 6 sections, 7 entries): pipes, a belt-wide leak grabbed with a hand in the countdown and screwed clockwise with the direction actions; slips spray (25), stalling or running into it bursts (50); pipe helper; Q&A log
metadata:
  type: project
---

# Pipes plan

The todo list item (2026-12-05): "Add pipes that you need to screw in to fix water leaks." Sounds (2026-12-05) in game/environments/default/traps/pipes/steel: spawn, loop, hit, death, place1 to place3, screw1 and screw2 (the folder first spelled pypes, renamed by the dev's word).

The dev's shape (2026-12-06): "You need to press a sequence of keys, commenly up/left/down/right, or the reverse, left/up/right/down." "it will take several presses of the sequence to screw it propperly. For example, 6 arrow presses, up, left, down, right, up, left." "After it's done, it will play the place sounds in order, not random, so place1, place2, place3. It will play non looping, and on a timer so it can get faster as the belt speeds up. It will play at 280ms for each place sound as the starting base. So place1, then 280ms wait, place2, then 280ms wait, and place3 last with no wait." "I'm not sure when death.ogg and hit.ogg should play."

## Facts

- Arrows as a circle (up north, right east, down south, left west): up, left, down, right is counterclockwise; left, up, right, down is clockwise, so it is the reverse, from another starting arrow. Up, right, down, left is clockwise from up. Real screws tighten clockwise.
- Mid-run the arrows are jump, crouch and the lane keys, so a pipe needs the floor breaker's hold: the belt stops at an edge (step_check() waits while repairing) and those keys do something else there.
- Floor breakers (floor_breaker.nvgt) are the nearest pattern: a hand press opens the corridor, then alternating hand presses lay pieces within the ladder's window for the level, fix1 to fix3 at random, repair at the end; a mistake or reaching the hole unopened is a fall that ends the run. Pipes must feel different.
- death.ogg elsewhere is the obstacle itself destroyed (walls, insects), and hit.ogg the blow to you.

## Q&A log

The dev asked whether left, up, right, down is the reverse, and whether up, left, down, right, up, left is clockwise. Claude: the reverse, yes (clockwise from left); the example is counterclockwise, the loosening way; clockwise from up is up, right, down, left.
Q1 (Claude): hit is a leak spraying you on a mistake or taking too long, a blow of health instead of a fall; death is the pipe bursting at its tile after a failure or when you reach it unrepaired, its loop stopping. Recommended.
A1 (dev): "I think the hit sound should play if you press the sequence in the wrong order. Note that it's not really a sprey. It's more like the rench slipping and hitting you." So hit is the wrench slipping on a wrong arrow.
Q2 (Claude): death: the pipe bursting, at its tile, when you run out of time on the repair or reach the pipe without starting it; its loop stops, you take a blow, and the belt lets you run on. Recommended.
A2 (dev): "That's right. If you try to screw it in reverse, the rench will slip out of your hands and hit you. It should also depend on how fast you do it too."
Q3 (Claude): the press rule. Tightening is clockwise (up, right, down, left), starting from any arrow, each press the next one clockwise. The wrench slips (hit, a blow) on a counterclockwise press (screwing in reverse), any other wrong arrow, or a press too quick after the last; a slip doesn't count, and you carry on from the arrow you were on. Too slow, past the window, and the pipe bursts (death). The windows are the floor breaker's, the ladder's window for the level (ladder_rung_min_time() to ladder_rung_time()), so they tighten as the belt speeds up. Recommended.
A3 (dev): "That works. For pipes, you can use the arrows, and or the letters WSAD."
Facts (keyboard.ini defaults): jump=SPACE,UP,W; duck=DOWN,S; foot_left=LEFT; foot_right=RIGHT; hand_left=A; hand_right=D; lanes are Z,Q and C,E. So up and W are jump, down and S duck, left and right the feet, A and D the hands.
Q4 (Claude): the four directions read through actions, not fixed keys: up is jump, down is duck, left is lane_left, foot_left or hand_left, right is lane_right, foot_right or hand_right (joystick.ini: jump, duck and the lanes are the d-pad, so the d-pad is the four arrows there). By default that covers the arrows and W, S, A, D (with Z, Q, C, E as lanes too), while rebound keys and the joystick follow; at the pipe those actions only turn the wrench. Recommended.
A4 (dev): "yes."
Q5 (Claude): reaching it: the pipe fills the whole belt (as animals and floor breakers do), and the belt holds you on the step before it, as at a floor breaker's edge, with no opening press. Your first direction press, within ladder_rung_time() of arriving, starts the screw and can be any arrow; after that each press is the next clockwise. No first press in time is the burst. Its countdown plays up to the pipe as any obstacle's. Recommended.
Sounds changed (dev, 2026-12-06): "THere's now a new grab sound for when the user grabs a rench. The hit sounds are the spreying." Now traps/pipes/general/steel (the usual trap_folder() layout, steel a theme): spawn1 and spawn2, loop1 and loop2, grab, screw1 and screw2, place1 to place3, hit1 to hit3 (the spray), death. No pipes/countdown folder yet. So a slip (A1, A2) is heard as a hit, the spray, as the wrench slips.
Q5 restated (Claude): as above, and your first press plays grab (taking hold of the wrench) before its screw; each press after is a screw.
The dev: "if the rench slips, that means you get blasted with water. Also the loop sounds are ground variations." So a slip is a random hit (the water blast), and each pipe picks loop1 or loop2 at random for its whole life, as spawn1 or spawn2. Q5 still open.
A5 (dev): "yes"
Q6 (Claude): how many turns: a random count by level, pipe_turns_min to pipe_turns_max in a new [pipes] section of modes.ini, as floor breakers' pieces are: 4,5,6,7,8 to 6,7,8,9,10 (easy 4 to 6 up to chaos 8 to 10), the grab press counting as the first; practice and debug runs use easy's. Your example of 6 sits in the middle. Recommended.
The dev: "They are a lot harder than floor breakers." Claude recommended 3,4,4,5,6 to 4,5,6,6,8, at most one full turn on easy and two on chaos. The dev asked whether one press is one screw or four arrows are; Claude: as proposed each press is a quarter turn and the counts are presses (the dev's 6 example stops partway into a second turn), recommended over counting full rotations. The dev: "Make the value names clearer".
Q6 restated (Claude): presses, named wrench_presses_min=3,4,4,5,6 and wrench_presses_max=4,5,6,6,8 in [pipes], game_values.txt saying each is one arrow, a quarter turn, four a full turn. Recommended.
A6 (dev): "that works. so each quarter equals 1 turn?" Claude: one press is one quarter turn, four presses one full turn.
Correction (Claude): the ladder's window (ladder_rung_min_time() to ladder_rung_time(), ladder.nvgt) is by level (ladder_rung_min_times and ladder_rung_max_times), not by belt speed as said at Q3; it tightens from easy to chaos, the same all run.
Q7 (Claude): the place timer: place1, wait, place2, wait, place3; the wait is 280 ms at the run's start speed, scaled by the belt as it speeds up (280 times the current step time over the run's start step time), never below a floor, as place_gap_time=280 in [pipes]. Recommended.
A7 (dev): "Yes that works."
Q8 (Claude): damage, both through take_damage() so the level's percent, hardcore's multiplier and shields apply: pipe_slip_damage=15 per slip (a slip doesn't end the repair, so several can add up), pipe_burst_damage=50 for a burst (a wall's blow), both in [pipes]. Recommended.
The dev asked for the other damages (listed from modes.ini: barriers 80 down to winds and shots 5). A8 (dev): "I'd say 25 and 50 will work for this." So pipe_slip_damage=25, pipe_burst_damage=50.
Q9 (Claude): in runs: a new obstacle type "pipes" in obstacle_types, joining easy to insane at step time 250 ms (4 steps a second) in schedule_types, as floor breakers do, chaos from the start; not in combinations, as floor breakers aren't; a slide or a good trampoline's flight carries you past it harmlessly (carried()). Recommended.
A9 (dev): "that works."
Q10 (Claude): practice and statistics: a pipes practice choice right after floor breakers, opened by floor breakers' clean passes, its own passes opening barriers (saved per choice name, so inserting it is safe); a clean pass is a pipe fixed with no slip. Statistics: pipes fixed (the goal), wrench slips, and times hit by a burst pipe, beside the other obstacles' lines. Recommended.
A10 (dev): "Yes, but when would the pipe death sound play?" Claude: death is the burst, two ways: no first press within ladder_rung_time() of being held at the pipe, or too long between two presses mid-repair; it plays at the pipe's tile, the loop stops, a pipe_burst_damage blow, and the belt lets you run on. A slip never bursts it.
The dev: "I hink the death sound should be an instent killer like floor breakers, so it's a big birst compared to you slipping up. Also it will play if you strate up run into one while it's leaking." So a burst ends the run outright, as a floor breaker's fall does (no shield or life saves you; a practice death in practice and free runs on practice or no deaths); pipe_burst_damage is dropped; the burst statistic counts runs ended by pipes.
Q11 (Claude): running into it: changes A5. The grab is a hand press, either hand, during the pipe's countdown (its hand window, hand_window_start(), as a floor breaker's opening), playing grab; a direction there would jump, crouch or change lanes while you're still running. Then the belt holds you on the step before it and your first direction press, within ladder_rung_time(), is the first screw, any arrow, each after it the next clockwise. Reaching it without grabbing is running into it: the burst. Stalling mid-repair bursts it too. Recommended.
The dev checked: hit on the wrong order (and rushing), death on waiting too long or running into one without grabbing. A11 (dev): "Yes. That works. What will the achievements be?"
Q12 (Claude): 11 achievements in floor breakers' pattern (206 to 217). pipes_fixed lifetime: Leak Stopper 10, Plumber 100, Master Plumber 500; session: Tight Seal 3, Pipe Dream 5, Watertight 10; pipe bursts (caught_pipes) lifetime: Burst Main 10, Flood Zone 100, Waterlogged 500; wrench slips lifetime: Slippery Grip 50, Soaked to the Bone 500. Hints teach without naming keys or spoiling. Recommended.
A12 (dev): "I like this set. Also, when you get spread by a pipe, that will take 30damage, not 25." So pipe_slip_damage=30.
Q13 (Claude): the rest of the game: the free run console's add obstacles gets pipes (batches or continuously); the autopilot fixes pipes (grabs in the countdown, screws clockwise within the window, slipping now and then on its harder difficulties as it fumbles a floor breaker), so free runs and the practice demo (its 5 shown passes) both work; learn sounds and the debug spawn choice come from the folders and obstacle_types. Recommended.
A13 (dev): "Yes. Also, I highly recommend a new pipe helper in the helper shop, similar to the floor and ladder ones."
Facts: helpers live in helper_items (specials.nvgt), shop_helper_ids and shop_helper_prices (tuning.nvgt; floor 5500, ladder 4500, master 15000, deluxe 20000), a [helpers] count:switch in modes.ini, the free console's free_bought_ids, a shop description each; helper_working() also counts both master helpers; the floor helper opens in the countdown and lays each piece at ladder_rung_min_time(), its presses blocking yours.
Q14 (Claude): pipe_helper: "Grabs the wrench and screws in pipes while it's on.", 5000 gold (between the ladder and floor helpers: pipes kill like floor breakers but a slip is only a blow), grabbing in the countdown and screwing clockwise at the fastest allowed pace, never slipping, your own presses ignored while it works; both master helpers do its job too (their descriptions go from nine to ten other helpers), pipe_helper=0:false in [helpers], and the free console lists it. Recommended.
A14 (dev): "The price is good. I also recommend several change log entries for the dock section. We can discuss the wordings."
Q15 (Claude): four entries (4.0 at 3 of 20, then 7): 1 pipes themselves; 2 the practice choice and statistics; 3 the pipe helper and the master helpers; 4 the 11 achievements (as "Added 5 achievements for hardcore runs."). Wordings proposed in chat. Still to ask: the safety net (it saves you once from a hazard or floor breaker; pipes too?), and the missing pipes/countdown sounds.
The dev: "I think it should have like 5 or 6 entries because I know free runs also has pipes." Claude proposed six (pipes, practice, statistics, helper, free runs and the autopilot, achievements) and offered a seventh for modes.ini. The dev: "Oh good idea. A 7th one would be fine". Wordings (4.0, 3 to 10 of 20):
1. Added pipes, leaking across the whole belt, which you fix by grabbing the wrench with either hand during the countdown and turning it clockwise with the arrows at a steady pace, while a wrong or rushed turn blasts you with water and a pipe you stall on or run into bursts and ends your run.
2. Added a pipes practice choice after floor breakers, which you can be shown how to do first like any other.
3. Added pipes fixed, wrench slips and runs ended by pipes to your statistics.
4. Added a pipe helper to the player shop's helpers, which grabs the wrench and screws in pipes for you while it's on, and both master helpers now do its job too.
5. Added pipes to free runs, from add obstacles in the console, and the autopilot now fixes pipes too.
6. Added 11 achievements for pipes.
7. Added a pipes section to modes.ini, where you can change how many presses each level's pipes take, how much a wrench slip hurts and how quickly a fixed pipe settles into place.
The dev asked whether a net gets you past a hazard or floor breaker without falling in: yes (safety_net_catch() sets you down just past it). Claude changed its recommendation to no for pipes, a burst not being a fall.
Sounds changed again (dev, 2026-12-06): "I made it easier. There are actual spreying sounds for the water, and that will now take 25 damage, and the main burst, aka hit.ogg will take 50 damage instead of killing you outright". Now: spawn1-2, loop1-2, grab, screw1-2, place1-3, sprey1-3 (a slip, the water blast, pipe_slip_damage=25), hit (the burst, pipe_burst_damage=50); death.ogg is gone. This replaces the instant death: a burst (stalling, or reaching it without grabbing) is a 50 blow, through take_damage() with shields and the level's percent, the loop stops and you run on. The safety net question is moot. The burst statistic is times hit by burst pipes; entry 1 needs rewording.
sprey1-3 renamed spray1-3 by the dev's word (2026-12-06).
Countdown added (dev, 2026-12-06): traps/pipes/countdown, a two-layer set warn1-1 to warn2-5, byte for byte the floor breakers' set (as vehicles share aircraft's and insects animals'). Claude: fitting, since both ask for a hand press in the countdown; each one's loop tells them apart. Sounds now complete.
Q16 (Claude): entries 1, 3 and 7 reworded for the burst (below), 2, 4, 5 and 6 unchanged; six sections. A16 (dev): "yes". PLAN SETTLED (2026-12-06).

## Final design (supersedes earlier answers where they differ)

- Sounds: traps/pipes/general/<theme> (steel): spawn1-2 and loop1-2 (one of each picked per pipe), grab, screw1-2, place1-3, spray1-3, hit; traps/pipes/countdown: the floor breakers' two-layer set.
- A new obstacle type "pipes" (obstacle_types), belt-wide; joins at step time 250 in schedule_types, chaos from the start; not in combinations; carried() passes it harmlessly. Its countdown plays as any obstacle's (play_countdown(), so not in hardcore by default).
- Grab: a hand press, either hand, in its hand window (hand_window_start()), playing grab. Reaching the pipe without grabbing is a burst.
- Hold: once grabbed, the belt holds you on the step before it (as a floor breaker's edge); jump, duck, lanes, weapons and items do nothing there.
- Screw: directions read from actions: up jump, down duck, left lane_left, foot_left or hand_left, right lane_right, foot_right or hand_right. The first press, any direction, within ladder_rung_time() of the hold; each after it the next clockwise (up, right, down, left) within ladder_rung_min_time() to ladder_rung_time() of the last (by level, easy's in practice and debug). Each good press plays a random screw and is one quarter turn; wrench_turns_min=1,2,2,3,3 to wrench_turns_max=2,3,4,4,5 full turns (random per pipe by level), four presses each; pipe_slip_cooldown=500 after a slip.
- Slip: a counterclockwise or other wrong direction, or a press under ladder_rung_min_time(): a random spray, pipe_slip_damage=25 through take_damage(); not counted, the arrow to press stays the same.
- Burst: no press within ladder_rung_time() (first or later), or reaching it ungrabbed: hit, pipe_burst_damage=50 through take_damage(), the loop stops, you run on, the pipe spent unfixed.
- Fixed: one place clip, played through; the hold ends when it finishes (no timer).
- [pipes] in modes.ini: wrench_presses_min, wrench_presses_max, pipe_slip_damage, pipe_burst_damage, place_gap_time; [schedule] gains pipes; [helpers] gains pipe_helper=0:false.
- Statistics: pipes_fixed (practice goal), wrench_slips, caught_pipes (times hit by burst pipes).
- Practice: "pipes" after floor_breakers in practice_choices; floor breakers' passes open it, its passes open barriers; a clean pass is a pipe fixed with no slip; hints and the demo as the other choices.
- Free runs: add obstacles lists pipes; the autopilot grabs in the countdown and screws clockwise past the fastest allowed pace, slipping now and then on its harder difficulties.
- Pipe helper: "Grabs the wrench and screws in pipes while it's on.", 5000 gold, never slips, your presses ignored while it works; helper_working() covers both master helpers (their descriptions nine to ten other helpers); free_bought_ids; not in hardcore's shop.
- Safety net: not for pipes (a burst is a blow, not a fall).
- Achievements (206 to 217): pipes_fixed lifetime Leak Stopper 10, Plumber 100, Master Plumber 500; session Tight Seal 3, Pipe Dream 5, Watertight 10; caught_pipes lifetime Burst Main 10, Flood Zone 100, Waterlogged 500; wrench_slips lifetime Slippery Grip 50, Soaked to the Bone 500.

## Entries (4.0, 3 to 10 of 20)

1. Added pipes, leaking across the whole belt, which you fix by grabbing the wrench with either hand during the countdown and turning it clockwise with the arrows at a steady pace, or the other way in hardcore runs, while a wrong or rushed turn sprays you with water and a pipe you stall on or run into bursts in your face.
2. Added a pipes practice choice after floor breakers, which you can be shown how to do first like any other.
3. Added pipes fixed, wrench slips and times hit by burst pipes to your statistics.
4. Added a pipe helper to the player shop's helpers, which grabs the wrench and screws in pipes for you while it's on, and both master helpers now do its job too.
5. Added pipes to free runs, from add obstacles in the console, and the autopilot now fixes pipes too.
6. Added 11 achievements for pipes.
7. Added a pipes section to modes.ini, where you can change how many turns each level's pipes take, how much a spray and a burst hurt, and how long the wrench stays still after a slip.

## Section plan (SETTLED 2026-12-06)

1. Pipes themselves: game/pipe.nvgt (entity, spawn, countdown, grab, hold, screw, slip, burst, place timer), obstacle_types and schedule, modes.ini [pipes] and [schedule], stat counters. Entries 1 and 7.
2. Practice and statistics: the practice choice, hints, statistics lines. Entries 2 and 3.
3. Free runs and the autopilot (so the practice demo). Entry 5.
4. The pipe helper and the master helpers. Entry 4.
5. The 11 achievements. Entry 6.
6. Docs: pipes.txt (new), practice_runs, statistics, player_shop, free_runs, autopilot, game_values (generated), the todo list's finished section.

Section 1 BUILT (2026-12-06): game/pipe.nvgt (screwing, pipe_input() first among the frame's inputs, pipe_turn() for the autopilot to call, pipe_update(), pipe_check(), burst_pipe(), slip_wrench()); screwing joins repairing in every hold check (autopilot, inventory, weapons, steps, lane, player, game); hand_press(): nothing while screwing, grab_pipe() after floor breakers; pipepool, destroy_all_pipes(), obstacle_types, place_obstacle(), schedule (250, last), debug shields; end causes "pipes" and "pipe_sprays"; [pipes] (289 keys); entries 1 and 7 (4.0 at 5 of 20).
The dev (2026-12-06): "Please take the change log entries out. YOu were supposed to save that for the docks section." Entries 1 and 7 removed; all seven go in section 6.
The dev (testing section 1): "Please add a 500ms cooldown for screwing pipes. RIght now I'm able to spam the screwing keys, and therefore I can keep getting sprayed". Claude: the ladder's too-fast check is the same ladder_rung_min_time() pipes use, but a ladder's rush ends the climb, while a slip lets you carry on, so presses repeat; proposed presses doing nothing for 500 ms after a slip. The dev: "Yes. Add the 500ms cooldown. And the config value." Built: pipe_slip_cooldown=500 in [pipes] (290 keys), screw_slip_until in pipe.nvgt. The burst deadline keeps running through it.
Test 1 (a clean fix) passed. The dev: "Please make it so the min screws is 4, not 3". wrench_presses_min is now 4,4,4,5,6 (easy always 4, one full turn).
The dev (after test 2, slips and the cooldown, passed): "I feel like having 4 quarter screws, aka 1 full turn is way too easy, especially when you can do it super fast." Full turns now, four presses each. Claude proposed easy 2 to 4 up to chaos 4 to 6 with the shortest holds (chaos up to 9.6 s); the dev: "easy can be between 1 and 2 turns". Claude: wrench_turns_min=1,2,2,3,3 and wrench_turns_max=2,3,4,4,5 (chaos at least 4.8 to 8 s). The dev: "Yes. Of course." Built: wrench_presses_* renamed wrench_turns_* (1 to 25), presses = turns * 4.
The dev (2026-12-06): "hardcore will require you to screw the pipes in reverse order. The turns will be the same otherwise." So in a hardcore run the next press is counterclockwise (up, left, down, right), and clockwise is the slip.
Q17 (Claude): a standard and hardcore pair in [difficulty], beside warning_cues: pipe_clockwise=1,0 (1 clockwise, 0 counterclockwise), the same 0 to 1 ints kind, so players can change either; the autopilot and the pipe helper follow it. Recommended.
A17 (dev): "That works." Built: pipe_clockwise {1, 0} in tuning.nvgt and [difficulty], pipes_clockwise() in hardcore.nvgt, pipe_turn() stepping +1 or +3. The autopilot (section 3) and the pipe helper (section 4) read pipes_clockwise().
The dev: the hardcore reverse merges into another entry. Claude: entry 1, adding "or the other way in hardcore runs"; entry 7 stays (pipe_clockwise lives in [difficulty], not the pipes section). The dev: "yes". hardcore_runs.txt gets a line in section 6.
Test 3 (bursts) passed. The dev: "I also deleted the place sounds. Now we only have 1 true place sound. Please get rid of the custom timers you put for it. YOu can just make it play the full length of the new sound." Built: place.ogg plays once, the hold ends when pipepool says it has stopped; place_gap_time and place_gap() removed; entry 7 now ends "how long the wrench stays still after a slip".
Test 5 (hardcore counterclockwise) passed. The dev: "please add an option in practice runs for reverse pipes. It should be pipes, and pipes, reverse." For section 2: two practice choices, "pipes" (clockwise) and "pipes, reverse" (counterclockwise, whatever pipe_clockwise says); the chain and the entry wording to settle then. Also asked, outside this plan: "rename rhythmic steps, empty to just say rhythmic steps" (done, with its own entry).
Test 6 (W, D, S, A and the new grab1-2 and hit1-2 clips) passed; the rename showed correctly. The dev: "when it bursts, it blasts water in your face, but the sounds have a much bigger impact compared to the spraying sounds." For pipes.txt: a slip is a spray, a burst a much bigger blast of water in your face. Sounds now: spawn1-2, loop1-2, grab1-2, screw1-2, spray1-3, hit1-2, place. Section 1 TESTED (2026-12-06).
