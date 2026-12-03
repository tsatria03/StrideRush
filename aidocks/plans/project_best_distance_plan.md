---
name: project_best_distance_plan
description: COMPLETE (2026-12-03, 3.8's last two entries, 3 sections): hardcore best distance in a hardcore run's results, and your best distance in the difficulty menu's level lines; Q&A log
metadata:
  type: project
---

# Best distance plan

From the two 3.8 suggestions ([[project_suggestions]], 2026-12-03). The dev: "I like both of them. These are good for 2 plan sections."

## Facts

- Classic results end with "best distance" (classic_best[level], ", a new record" from session_new_best), stats_menu.nvgt; rhythmic results with rhythm_best[level] and rhythm_new_best (steprecords.nvgt).
- Hardcore records: hardcore_best and hardcore_rhythm_best per level (hardcore.nvgt), counted by count_hardcore_run().
- The difficulty menu's lines come from difficulty_line() (difficulty.nvgt): "Easy. Available." or the lock line.

## Q&A log

Q1 (Claude): sections: 1 hardcore results, 2 the difficulty menu, 3 docs, as the dev's usual layout. Hardcore results: in a hardcore run's results, classic or rhythmic, the last line reads "hardcore best distance, 412 steps", with ", a new record" when this run set it (a hardcore_new_best flag from count_hardcore_run(), saved with the session like session_new_best); standard runs unchanged. Recommended.
A1 (dev): "yes".
Q2 (Claude): the difficulty menu: an open level's line adds the best for what you chose, "Easy. Available. Best distance, 412 steps." (classic or rhythmic, standard or hardcore), left off while there's none yet; timed runs the same with their best finish, "Medium. Available. Best finish, 1 minute 5 seconds left."; locked lines unchanged; the free run's own difficulty menu untouched. Recommended.
A2 (dev): "yes".
Q3 (Claude): entries, newest on top: "Made it so the difficulty menu now tells you your best distance on each open level, or in a timed run your best finish, for the steps and survival you chose."; "Made it so a hardcore run's results now end with your hardcore best distance on that level, saying when the run set a new record." (3.8 FULL at 10 of 10). On a yes, settled.
A3 (dev): "yes". PLAN SETTLED (2026-12-03).

## Section plan (SETTLED 2026-12-03)

1. Hardcore results: a hardcore_new_best flag set by count_hardcore_run(), saved in game.srf with the session, cleared with it; the classic session results' last line (stats_menu.nvgt) and the rhythmic results' (steprecords.nvgt) say "hardcore best distance" from hardcore_best or hardcore_rhythm_best in a hardcore run, ", a new record" from the flag; standard unchanged.
2. The difficulty menu: difficulty_line() adds "Best distance, N steps." for the run's steps and survival on an open level with a best above 0, or in a timed run "Best finish, ... left." from the classic or rhythmic timed best; locked lines and the free run menu unchanged.
3. Docks: endless_runs.txt, timed_runs.txt, hardcore_runs.txt, difficulty.txt as they describe the menu and results; the two entries (3.8 FULL at 10 of 10).

## Build log

Section 1 BUILT (2026-12-03, on 7ccb6f6): hardcore.nvgt's hardcore_session_new_best (classic, saved in game.srf, cleared with the session) and hardcore_rhythm_new_best (rhythmic, until the next rhythmic run), each reset as its steps' runs end and set by count_hardcore_run(); the classic session results end with "hardcore best distance" when last_run_survival is hardcore, the rhythmic results in a hardcore run; standard unchanged. Two flags, so a later rhythmic run can't clear the classic session's mark. Language: 1 line (1828).
- Tests 1 and 2 passed (2026-12-03): a classic hardcore run's results ended with its hardcore best and the record mark; a standard run's with the standard best; a rhythmic hardcore run's with the rhythmic hardcore best. Section 1 COMPLETE.
Section 2 BUILT (2026-12-03, on ca09312): difficulty_line() (difficulty.nvgt) adds "Best distance, N steps." from level_best_distance() (classic_best, rhythm_best, hardcore_best or hardcore_rhythm_best by the run's steps and survival), or in a timed run "Best finish, ... left." from timed_best or rhythm_timed_best, once above 0; locked lines unchanged. Language: 2 lines (1830).
- The dev found the hardcore lines empty in the difficulty menu; a false alarm: this save had no hardcore runs yet (the standard lines showed all five bests). No bug.
- Test 1 passed (a hardcore easy run's distance in the hardcore difficulty menu). Test 2 passed; the dev: "take out the, left, suffix. I mean timed runs." Timed lines now "Best finish, 1 minute 5 seconds." Section 2 COMPLETE.
Section 3 BUILT (2026-12-03, on d9662b7): difficulty.txt (best distance and best finish in the menu's lines, with examples), hardcore_runs.txt (the results' hardcore best, the menu's hardcore best); the two entries, 3.8 FULL at 10 of 10. PLAN COMPLETE (2026-12-03).
