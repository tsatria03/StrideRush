---
name: project_rhythm_practice_plan
description: COMPLETE (2026-11-30, 3.3's 8th entry, 2 sections): rhythmic steps, empty (a walking lesson with six hints) and rhythmic steps, obstacles (the mix while you step, after 50 good steps), last in practice; Q&A log
metadata:
  type: project
---

# Rhythmic practice plan

After a recap of easy against chaos, the dev: "WHat about for practice runs? I know that does not teach you to take steps yourself". Claude: practice is classic only; today stepping is learned on rhythmic endless easy (obstacles from the start, opened after 5 medium classic endless runs) or a free run (an empty belt, but free run opens last); suggested a stepping choice in practice, or rhythmic steps for every practice choice. Dev: "Let's start a plan for it, and we can discuss".

## Facts

- Practice runs (practice.nvgt, menu.nvgt's choose_practice()): practice_choices in learning order, hazards first; each opens after practice_unlock_count (5) clean passes of the one before, saved; a speed menu of fixed 2 to 10 steps a second, or rising from 2 to practice_rising_top; practice deaths set you down past what caught you; spoken hints for the first 5 of each kind (practice_hints.nvgt); nothing counts toward statistics or achievements. play_game() sets rhythmic_steps false for practice.
- Rhythmic steps ([[project_manual_step_mode_plan]], [[project_action_grace_plan]]): the beat, good steps by pace, the scuff and its catch, the drag that holds you, recovery by pairs, falls off the back, stumbles and trips, ledges; they open in endless runs with classic hard and in timed runs with rhythmic medium ([[project_mode_unlocks_plan]]).
- A practice death and its retry already work for a fall, a stumble or a trip (practice_death_text() has belt_fall, stumble and trip lines, and the stepping ledge lines).

## Q&A log

Q1. The shape: a stepping choice in practice, a belt with nothing on it, on rhythmic steps, at a chosen or rising speed, with hints for the beat, the scuff, the drag, stumbles and trips (recommended); or a steps menu in practice so any obstacle can be practiced on rhythmic steps?
A1 (dev): "you can choose the speed for every obstical right? If so, I think an option called rhythmic steps could work." Yes, every practice choice has the speed menu. So a practice choice named "rhythmic steps", an empty belt on rhythmic steps, with the same speed menu.

Q2. Where it sits and when it opens: last in the practice list, after mixed obstacles, opening with rhythmic steps in endless runs (5 counted medium classic endless runs, the same moment), its locked line in the practice menu's form (recommended); or in the practice chain, after 5 mixed obstacle passes?
A2 (dev): "yes. last." Last in the practice list, opening with rhythmic steps in endless runs.

Q3. The hints, in the practice buffer, each the first 5 times it happens, naming actions, never keys: at the start, "Step with one foot, then the other, in time with the belt."; a scuff, "You missed a beat. Step again before the scuff ends to catch yourself."; a drag, "You're being dragged. Step in time again to win your place back."; back in step, "You're back in step."; a stumble, "You stepped with the same foot twice. Always step with the other foot."; a trip, "You stepped too fast. Keep to the belt's pace."; a fall off the back is a practice death with its own line already (recommended); or fewer?
A3 (dev): "I like those 6. My question is, when would obsticals come?"

Q4. Obstacles: none at first; once you've taken 100 good steps in the run (about 50 seconds at 2 steps a second), every kind starts coming at random as in mixed obstacles, with the hint "Obstacles are coming now.", so you learn the stepping first, then use it under pressure (recommended); never, a pure stepping drill; or from the start?
A4 (dev): "I have a better idea. What about, rhythmic steps, empty, rhythmic steps, obsticals" Two practice choices, last in the list: "rhythmic steps, empty", the empty belt with the six hints, and "rhythmic steps, obstacles", every kind at random as in mixed obstacles, on rhythmic steps, each with the speed menu.

Q5. When "rhythmic steps, obstacles" opens: after you win your place back from 5 drags in "rhythmic steps, empty", its clean passes, as each practice choice opens after 5 of the one before (recommended); or both together, with rhythmic steps in endless runs?
Dev: "I want it to unlock after you take good steps, but idk how many." Good steps it is; the number was asked next.

Q5b. How many good steps in "rhythmic steps, empty", added up over every run of it and saved as practice passes are: 200, about a minute and a half at 2 steps a second, enough to show a steady pace with a slip or two recovered (recommended); 100, under a minute; or 500, about four minutes?
Dev: "If I take 5 good steps, does that equal up to 10 actual steps?" Claude: no, a good step is one foot, one press; only recovering from a drag counts pairs (3 to 6, so 6 to 12 presses). Dev: "In real life, how is a step mesured?" Claude: one foot landing, as pedometers count; a left and a right is a stride. Dev: "Wait so in the auto mode, that's basicly aleady using your feet right?" Claude: yes, classic steps are footsteps the game takes for you on the beat; rhythmic, you take them.
A5b (dev): "Let's do 50 steps. I was gonna say 5, but that would be too easy" "Rhythmic steps, obstacles" opens after 50 good steps in "rhythmic steps, empty", added up over its runs and saved.

Q6. The speeds for the two rhythmic choices: the practice speed menu is a fixed 2, 2.5, 3.3, 5 or 10 steps a second, or rising from 2 to 10; for rhythmic steps, leave out 10, and rise only to 8, rhythmic chaos's top (recommended); or the same menu as every practice choice?
Dev, before answering: "the rhythmic mode should go up to 10 in chaos for endless and timed, not 8." Done as its own change (3.3's 6th entry, [[project_manual_step_mode_plan]]). So the question was asked again with 10 as rhythmic chaos's top.
(Then rhythmic easy to 5, and at last every rhythmic top matched classic's, 5 to 20, [[project_manual_step_mode_plan]].)
A6 (dev): "the speeds should match the obstical speeds we have in the practice. I mean for the rhythmic step option." Both rhythmic choices use practice's own speed menu: a fixed 2, 2.5, 3.3, 5 or 10 steps a second, or rising from 2 to 10.

Q7. Hints in "rhythmic steps, obstacles": the mixed obstacles hints, one for each kind as it first appears, and no stepping hints, since the empty one teaches those; a death there gets its usual line, a fall, stumble or trip its stepping line (recommended); or the six stepping hints as well?
A7 (dev): "Yes. It should not remind you to keep in step because the earlier option was just a waling lesson." The obstacles choice has only the mixed obstacles hints.

Q8. The changelog entry and sections: "Added rhythmic steps to practice runs, last in the list: rhythmic steps, empty, a walking lesson on an empty belt with spoken hints, which opens with rhythmic steps in endless runs, and rhythmic steps, obstacles, every kind of obstacle while you step, which opens after 50 good steps in the first." Two sections: 1 the two choices (the practice list, their locks and lines, rhythmic steps in practice, the empty belt and the mix, the six hints), 2 docks.
A8 (dev): "Yes. Record the plan, then split the other code changes because we added something outside the plan."

## Settled design

- Two practice choices at the end of practice_choices, after mixed obstacles: "rhythmic steps, empty" then "rhythmic steps, obstacles", both on rhythmic steps, both with practice's usual speed menu (a fixed 2, 2.5, 3.3, 5 or 10 steps a second, or rising from 2 to 10).
- Rhythmic steps, empty: nothing on the belt; opens with rhythmic steps in endless runs (5 counted medium classic endless runs, difficulty_runs[1]), outside the practice chain; locked, the practice menu reads "Unlocked after you get through a real door in N more medium endless runs." Its six hints in the practice buffer, each the first 5 times: the start "Step with one foot, then the other, in time with the belt."; a scuff "You missed a beat. Step again before the scuff ends to catch yourself."; a drag "You're being dragged. Step in time again to win your place back."; back in step "You're back in step."; a stumble "You stepped with the same foot twice. Always step with the other foot."; a trip "You stepped too fast. Keep to the belt's pace."
- Rhythmic steps, obstacles: every kind at random as mixed obstacles brings them, with the mixed obstacles hints only, no stepping hints; opens after 50 good steps in the empty one, added up over its runs and saved like practice passes, with its "Obstacle unlocked" line; locked, "Unlocked after you take N more good steps in rhythmic steps, empty."
- Both: practice deaths as usual (a fall off the back, a stumble or a trip has its own line); nothing counts toward statistics, records or achievements; neither opens anything after it.

## Sections (PLAN SETTLED 2026-11-30)

1. The two choices: the practice list, their locks and menu lines, rhythmic steps in practice, the empty belt and the mix, the six hints.
2. Docks, then the changelog entry (3.3's 7th): "Added rhythmic steps to practice runs, last in the list: rhythmic steps, empty, a walking lesson on an empty belt with spoken hints, which opens with rhythmic steps in endless runs, and rhythmic steps, obstacles, every kind of obstacle while you step, which opens after 50 good steps in the first."

## Build log

Section 1 BUILT (2026-11-30, on 4fe13a4): practice_choices gains rhythmic_steps_empty and rhythmic_steps_obstacles (every parallel array extended; goal rhythm_good_steps, verb take, singular good step); practice_noun() names them "rhythmic steps, empty" and "rhythmic steps, obstacles"; practice_unlocked() opens the empty one from difficulty_runs[1] (outside the chain), and every count goes through practice_goal_count() (practice_rhythm_steps, 50, for the empty one, tuning.nvgt); practice_lock_reason() says "after you get through a real door in N more medium endless runs" and "after you take N more good steps in rhythmic steps, empty"; practice_rhythmic() sets rhythmic_steps in play_game(); spawn ids nothing (empty) and practice_mixed (obstacles); practice_mix_choice() gives the obstacles one mixed obstacles' one hint per kind; practice_env_ok() lets the empty one go anywhere; weapons only in the obstacles one. steps.nvgt: rhythm_hint() says the six hints only in rhythmic steps, empty, each practice_hint_limit times a run (practice_hint_counts, "rhythm_" keys): the start (once stepping can begin after reset_run()), the scuff, the drag, back in step, a stumble, a trip; each good step calls practice_pass("rhythm_good_steps"). Language: 6 new lines.
- The dev, before testing: "Each 5 steps you take, it should say a message saying good job or something. I also don't know when it says well done at the end like the other practices." Claude proposed, and the dev said "Yes.": every 5th good step in a run of rhythmic steps, empty says "Good job, that's 10 good steps." (queued), and the 50th (practice_rhythm_steps) in the run says practice's closing line, after any unlock line, ending that run's hints and encouragement. rhythm_lesson_steps counts per run (reset_rhythm(true)); practice_say_closing() split out of practice_hints_check(), queued.
- Then the dev: "1. It says good job while you are stepping while it drags you, but that should not count as taking a good step. 2. The encouragement lines should have some varriety, not just good job." Now only a good step taken in step (rhythm_slip 0 before it) counts for the lesson and for the 50 that open the obstacles choice; a step that catches a scuff or wins your place back doesn't (the records' steps taken still count every good step). Eight encouragements, picked at random, never the same twice running: Good job, that's N good steps; Nice pace, N good steps; Keep it up, N good steps so far; Great rhythm, that's N good steps; Steady feet, N good steps; You're finding the beat, N good steps; Nicely done, N good steps; Right in time, N good steps.
- Tests (2026-11-30), all 4 passed: 1 the empty choice's lock (the dev checked it); 2 the walking lesson, in parts (2a the start hint and varied encouragement, 2b the scuff, its catch, the drag and back in step, none of those steps counted, 2c the stumble and trip hints); 3 the 50th good step opening the obstacles choice, then the closing line, and quiet after (a temporary line cleared the saved count, removed after); 4 the obstacles run (mixed hints only, weapons drawn, practice deaths), with the drag's block on weapons, inventory, hands and lanes built during it ([[project_manual_step_mode_plan]]).

Section 2 BUILT (2026-11-30, on 624eeff): practice_runs.txt (the two choices in the list, their unlocks outside the chain, weapons in the obstacles one, a Practicing rhythmic steps section: the walking lesson's hints, encouragement and closing line, the obstacles one's hints, practice deaths); rhythmic_steps.txt (practice's two rhythmic choices); weapons.txt and keys.txt (rhythmic steps, obstacles alongside mixed obstacles). Changelog: 3.3's 8th, on top. PLAN COMPLETE.
