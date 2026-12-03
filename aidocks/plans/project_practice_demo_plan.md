---
name: project_practice_demo_plan
description: SETTLED (2026-12-03, 3.9's 2nd and 3rd entries, 3 sections): the autopilot shows a practice obstacle a few times before you try it; Q&A log
metadata:
  type: project
---

# Practice demo plan

From the todo list (suggestion 4 for 3.9, [[project_suggestions]]). The dev (2026-12-03): "I'm not quite sure how that work, as I do not have a plan of my own ahead of time." So Claude proposes the whole shape.

## Facts

- The autopilot ([[project_autopilot_plan]], autopilot.nvgt): autopilot_on and autopilot_level (none to chaos, none never makes a mistake); autopilot_active() only in free and debug runs today (run_difficulty < 0 and !practice_run); it jumps, crouches, switches lanes, steps (rhythmic too), uses hands, weapons (the sword) and items.
- Practice ([[project_practice_locks_plan]], practice.nvgt): practice_passes per choice from stat_add() clean passes, practice_unlock_count (5) opening the next; hints in the practice buffer (practice_hints.nvgt); deaths set you down past what caught you.

## Q&A log

Q1 (Claude): the shape: after the practice speed, a Yes/No question, "Would you like the autopilot to show you first?" (Yes then No, No focused first); Yes: the run starts with the autopilot playing, at difficulty none so it never fails, "Watch how it's done." in the practice buffer; after it gets past practice_demo_count of the obstacle (3, a new [practice] value), "Your turn." and the controls are yours for the rest of the run; during the demo your movement keys do nothing (pause, escape and readouts still work), its passes never count toward unlocks or statistics, hints still play. Recommended as the whole shape; details follow.
A1 (dev): the shape, with a different question: "Would you like to be shown what to do?" or similar, since not every practice choice is an obstacle (rhythmic steps, empty; mixes; combinations; trampolines); asked for intro options. Claude offered: "Would you like to be shown what to do first?" (recommended), "Would you like to watch it done first?", "Would you like a demonstration first?", "Would you like the autopilot to show you how it's done first?"
A2 (dev): "I like your first 1. Also the practice hints would be disabled there because you aren't the one dooing it." Intro "Would you like to be shown what to do first?"; no hints during the demo, so your own turn starts with them fresh (the 5 per kind count from "Your turn.").
Q3 (Claude): how long the demo lasts: practice_demo_count (3) of whatever a clean pass of that choice is (an obstacle, a flight, a combination, any obstacle in the mixes), and for rhythmic steps, empty, practice_demo_steps good steps (20, about ten seconds), both new [practice] values. Recommended.
A3 (dev): "I thought it would be 5 for most of the items? I know normally it is, minus the rhythmic steps". practice_demo_count=5, as practice_unlock_count; rhythmic steps, empty, keeps practice_demo_steps=20 (its unlock is 50 good steps, practice_rhythm_steps).
Q4 (Claude): when the demo plays again: restarting the practice run from the pause menu shows it again (the same run, as you chose it); a practice death sets you down past what caught you without a demo, and the retry menu's retry practice doesn't show it again (you've seen it). Recommended.
A4 (dev): "THat works, but would it let you know that it's your turn? Alo, what if someone wants to skip the practice demo after it's done? It would be useful for it to show a menu with a yes and or a no. I'm not sure what it would ask. This could also be turned off in the settings menu." Restart shows it again, a death and retry don't. Q5 (Claude): as the demo ends the run pauses and asks "Would you like to see it again?" (Yes then No); Yes: another demo of the same length; No (or escape): "Your turn." in the practice buffer and the run carries on under your control. A Game tab checkbox after "Show retry options after a practice death", "Show options after a practice demo", on by default; off, no menu, straight to "Your turn.". Recommended.
A5 (dev): "Yes for the most part, but there should also be a cancel option after yes/no. Cancel means that it ges back to the game menu. Useful for skipping the practice entirely." The menu: Yes, No, Cancel; Cancel ends the practice run and returns to the game menu, saying "canceled". Q6 (Claude): escape on it: same as Cancel, saying canceled, as every escape in the game cancels ([[feedback_menus_say_canceled]]); recommended over escape meaning No.
A6 (dev): "escape cancels."
Q7 (Claude): sections: 1 the question after the speed and the demo (the autopilot in a practice run at none, your keys idle but pause, escape and readouts, hints off, its passes uncounted, practice_demo_count 5 and practice_demo_steps 20 in [practice], "Watch how it's done." and "Your turn.", restart showing it again); 2 the menu after it (Yes, No, Cancel, escape cancels) and the Game tab setting; 3 docs (practice_runs.txt, the readme's Game tab line). Entries, newest on top: "Added a setting to the game tab to show or hide the options after a practice demo, on by default."; "Added a way to be shown what to do in practice before you try it, where the autopilot plays your choice 5 times, then asks if you'd like to see it again, take your turn or leave." (3.9 at 3 of 10 with the selling entry). Recommended.
The dev: "1. the rhythmic steps should be 50, not 20. 2. What are some good menu intros for the retry prompt after a demo ends?" practice_demo_steps=50 (as practice_rhythm_steps). Intro options (Claude): "Would you like to be shown again?" (recommended, pairing with the first question), "Would you like to see it again?", "Would you like to watch it again before your turn?", "Would you like another demonstration?"
The dev found "be shown again" awkward; Claude offered "Would you like to watch it again?" and others; the dev: "Would you like it shown again?" Settled as the menu's intro (Yes, No, Cancel).
A7 (dev): "yes". PLAN SETTLED (2026-12-03).

## Section plan (SETTLED 2026-12-03)

1. The demo: after the practice speed, "Would you like to be shown what to do first?" (Yes, No; No focused first); Yes: the run starts with the autopilot on at none in a practice run (autopilot_active() allowing a practice demo), "Watch how it's done." in the practice buffer, your movement and action keys idle (pause, escape, readouts still work), practice hints off, its passes counted toward neither unlocks nor statistics; it ends after practice_demo_count (5) clean passes of the choice, or practice_demo_steps (50) good steps for rhythmic steps, empty (both [practice] in modes.ini); then "Your turn." and your control; restart run shows it again, a practice death or retry practice doesn't.
2. The menu after it: the run paused, "Would you like it shown again?" with Yes (another demo), No ("Your turn.") and Cancel ("canceled", back to the game menu), escape cancelling; the Game tab checkbox "Show options after a practice demo" after "Show retry options after a practice death", on by default (off: straight to "Your turn.").
3. Docks: practice_runs.txt, the readme's Game tab line, game_values.txt (the two values); the two entries (3.9 at 3 of 10 with selling).
