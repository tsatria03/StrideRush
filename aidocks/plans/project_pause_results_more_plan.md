---
name: project_pause_results_more_plan
description: COMPLETE (2026-12-07, 4.2's 4th and 5th entries, 2 sections): view session results in the pause menu of rhythmic endless runs and timed runs (classic and rhythmic), showing that run's own results so far; the todo list's last item; Q&A log
metadata:
  type: project
---

# Pause menu results for rhythmic and timed runs plan

The todo item: "Add view session results to the pause menu in rhythmic endless runs and timed runs, showing that run's own results so far." The dev, 2026-12-07: "ready." to plan it, after deaths by cause ([[project_deaths_by_cause_plan]]). Builds on [[project_pause_results_plan]] and [[project_death_results_plan]].

## What already exists

- pause_menu() (pause_menu.nvgt): "view session results" only while stats_counting, a classic endless run; it opens open_session_results(true), the results menu with copy and export (each unless the Menu tab hides it) over session_stat_lines(true), the run so far.
- After a run ends, after_death_menu() (results_menu.nvgt): a classic timed run shows timed_result_lines() (timerun.nvgt: difficulty, outcome, time left on the clock or time survived, best finish, a new record marked); a rhythmic endless or timed run shows rhythm_result_lines() (steprecords.nvgt: difficulty, survival for endless, death outcome or outcome, distance and time running or the clock, the stepping counts, best distance or best finish). Neither has copy or export.
- Live values a mid-run list can read: runtimer.elapsed, me.x, timed_left_ms() (the clock), rhythm_run_steps, rhythm_run_drags, rhythm_run_stumbles, rhythm_run_trips, rhythm_run_falls.

## Open questions (one at a time)

1. What each kind of run's list says mid-run.
2. Copy and export: whether these runs get them, mid-run and after.
3. The menu's intro lines, and anything else (docks, the changelog wording).

## Q&A log

Q1 (2026-12-07): What each list says mid-run? Claude recommended mirroring the after-run lists with live values, leaving out what only an ending tells: classic timed, difficulty, outcome "in progress", time left on the clock now, time running so far, best finish (no new record mark); rhythmic endless, difficulty, survival, distance so far, time running so far, the stepping counts so far, best distance (no death outcome); rhythmic timed, the classic timed lines plus the stepping counts; one function serving both, as session_stat_lines(live) does. Dev: "agreed". Settled.

Q2 (2026-12-07): Copy and export? Claude offered A, the classic results menu everywhere (session statistics, copy, export, each unless the Menu tab hides it) in rhythmic endless and timed runs, mid-run and after, copying and exporting that run's own lines to the clipboard and player_results.txt; B, just the list mid-run, as these runs' after-run results are today; and recommended A, the copy and export text already built from one function. Dev: "I like A" Settled: A, so the after-run menus of these runs gain copy and export where classic endless has them.

Q3 (2026-12-07): Wording, docks and the changelog? Claude proposed the mid-run intros "Session results menu. You can see the results from your current timed run so far." and "... current rhythmic run so far.", the after-run intros unchanged; statistics.txt's copy and export paragraph, the pause menu lines in timed_runs.txt, rhythmic_steps.txt and the readme, the todo item to finished; two entries, 4.2's 4th and 5th: "Added view session results to the pause menu in rhythmic endless runs and timed runs, showing that run's own results so far." and "Made it so the results after a timed or rhythmic run can now be copied or exported, as an endless run's can."
Dev: "that fits". Settled.

## THE PLAN IS SETTLED (2026-12-07)

1. The lists and menus: timed_result_lines() and rhythm_result_lines() take live (the run so far, outcome "in progress", no death outcome or new record), pause_menu() shows view session results in rhythmic endless and timed runs too, the results menu, copy and export read the right run's lines (session_stat_lines(), timed_result_lines() or rhythm_result_lines()), and after_death_menu() gives timed and rhythmic runs copy and export as classic endless has them.
2. Docks: statistics.txt, timed_runs.txt, rhythmic_steps.txt, the readme, the todo item to finished, the two entries.

## Build notes

Section 1 BUILT (2026-12-07, not yet tested): timed_result_lines(live) (timerun.nvgt) and rhythm_result_lines(live) (steprecords.nvgt) gain live branches: "in progress", the clock left now (timed_left_ms()), "time running" (runtimer.elapsed), the best finish or best distance as it stands, the stepping counts so far, no death outcome or new record. results_menu.nvgt: run_has_results() (stats_counting, or a timed or rhythmic run on a level, not practice) for the pause menu's item; current_result_lines(live) picks the kind's lines for view_session_results() (with "... current timed run so far." and "... current rhythmic run so far." intros) and session_results_text(), so copy and export follow; after_death_menu() gives every counted run copy and export once its results came up (counted, any_shown), and its view session results goes through open_session_results(false), whose show_session_statistics(false) (pause_menu.nvgt) shows the timed or rhythmic run's own list with its usual intro.
Section 1 tests: 1 of 4 (a classic timed run's results so far, and its copy) PASSED. 2 of 4 (a rhythmic endless run's results so far, no death outcome, and its export) PASSED. 3 of 4 (a rhythmic timed run's results so far) PASSED. 4 of 4 (copy and export after a timed or rhythmic run, with the results setting on and off) PASSED. Section 1 COMPLETE.

Section 2 COMPLETE (2026-12-07): timed_runs.txt (the pause menu's results so far, and copy or export after), rhythmic_steps.txt (its "classic endless runs only" line replaced), endless_runs.txt, statistics.txt's copy and export paragraph and the readme's pause and after-run paragraphs; the todo item moved to finished, the unfinished section left with its placeholder line ([[feedback_docks_later]]); the two entries under "New in 4.2.", 5 of 10. The language refresh showed the new intros, held in a variable, and the live "in progress" weren't found by the template, so view_session_results() writes each intro out in its own show_stat_lines() and timed_outcome_text() returns "in progress" while timed_outcome is "" (both lists read it); the same speech, now in template.lng and english.lng. All todo items are done.
