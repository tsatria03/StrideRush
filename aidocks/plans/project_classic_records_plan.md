---
name: project_classic_records_plan
description: COMPLETE (2026-12-01, 3.5's 6th entry, 1 section): classic endless records by level (best per level in lifetime statistics, as rhythmic endless keeps); Q&A log
metadata:
  type: project
---

# Classic endless records plan

From Claude's 3.5 suggestions ([[project_suggestions]]), liked by the dev 2026-12-01 ("I think I like 1, 2, and 3."), no todo entry. Started with 3.5 at 5 of 10.

## Facts

- Rhythmic endless keeps, per level, runs played and the best distance in steps (steprecords.nvgt: rhythm_played[], rhythm_best[], end_rhythm_records() at any ending, quit or restart too), listed in lifetime statistics after the timed records ("<level> rhythmic endless runs played", "<level> rhythmic best distance", "none yet" for 0), and its results end with "best distance, N steps, a new record" when the run set it.
- Classic endless already counts runs per level as lifetime stats runs_<level> ("total easy runs" and so on, near the top of lifetime statistics, stats_menu.nvgt), but keeps no best per level: steps, time running and top speed are lifetime totals or one overall highest.
- Classic results after a death are the session results (session_stat_lines()): difficulty, death outcome, then the running, obstacle and hit lines; no record line.
- Records start at none: past classic runs weren't kept per level, so existing players' bests begin with their next run.

## Q&A log

Q1 (Claude, 2026-12-01). Which records each level keeps: only the best distance, as rhythmic does, or the best distance, the longest time running and the top speed reached. Recommended: best distance only, since time running follows distance closely and each level's top speed is capped by the level itself, so those two add lines without telling much.
A1 (dev): "I agree with that." Best distance only, per level.

Q2 (Claude, 2026-12-01). Where the five lines go in lifetime statistics: right after the five "total <level> runs" lines near the top, as "easy best distance, 1,250 steps" ("none yet" for 0), so each level's count and best sit together; or as their own group after the classic totals, before the timed records. Recommended: right after the run counts.
A2 (dev): "right after." The five "<level> best distance" lines come as a block right after the five "total <level> runs" lines.

Q3 (Claude, 2026-12-01). The session results (after a death, and the statistics menu's session list, copy and export) gain a last line, "best distance, 1,250 steps", that level's best, with ", a new record" when that run set it, as rhythmic results end; the new-record mark saved with the session so it's still there later; left out of the pause menu's live view mid-run. Recommended: yes, as described.
A3 (dev): "yes". The session results end with the level's best distance, marked ", a new record" when that run set it; not in the live view.

## Section (PLAN SETTLED 2026-12-01)

1. The records and the docks, one section, 3.5's 6th entry.
- Recording: in end_run_stats() (stats.nvgt), so only counted classic endless runs (stats_counting: not timed, rhythmic, free, debug or practice), at any ending as the endless statistics count, a quit or restart too: the run's steps (me.x) against classic_best[run_difficulty]; higher becomes the best and sets session_new_best, otherwise it's cleared.
- Saving: classic_best_<level> and session_new_best in saves/game.srf (readgame(), writegame()); clear_lifetime_stats() zeroes the bests; clear_session_stats() clears the mark. Existing players start at none yet.
- Lifetime statistics (stats_menu.nvgt): after the five "total <level> runs" lines, five "<level> best distance" lines through rhythm_steps_text(best, true) ("1,250 steps", "none yet").
- Session results (session_stat_lines()): a last line, "best distance, <the level's best>", plus ", a new record" with the mark; skipped when live. Copy and export follow, as they reuse the lines.
- Docks: statistics.txt (the lifetime list and the session results). Changelog: "Added your best distance on each difficulty level to your classic endless records in lifetime statistics, and to the end of your session results, marked as a new record when a run sets it."
- Language: template.lng regenerated, english.lng synced.
- Tests: gameplay statistics, so test steps (endless runs short ones to set and not set a record).

## Build log

Section 1 BUILT (2026-12-01, on 0b9a0af): stats.nvgt classic_best[] and session_new_best, set in end_run_stats() from me.x, cleared by clear_session_stats() (the mark) and clear_lifetime_stats() (the bests); savefuncts.nvgt classic_best_<level> and session_new_best; stats_menu.nvgt five "<level> best distance" lines after the run counts, and session_stat_lines()'s last "best distance" line (not live). statistics.txt, 3.5's 6th entry; language synced (1 new line).
- Tests: 1a (a quit run, session statistics end "best distance, N steps, a new record"), 1b (a shorter run, no mark, the best kept) and 2 (lifetime statistics, five best distance lines after the run counts) PASSED. PLAN COMPLETE (2026-12-01).
