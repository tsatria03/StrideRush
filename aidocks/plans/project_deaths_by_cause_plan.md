---
name: project_deaths_by_cause_plan
description: COMPLETE (2026-12-07, 4.2's 1st to 3rd entries, 2 sections): deaths by cause in your lifetime statistics, counting what ended your runs; the todo list item; Q&A log
metadata:
  type: project
---

# Deaths by cause plan

The todo item: "Add deaths by cause to your lifetime statistics, counting what ended your runs, such as hazards, mines or falling off the belt." The dev, 2026-12-07, after asking how hard both remaining todo items are: "Yes please. Also move the todo entry up." (Claude rated this one small, 1 to 2 sections, and recommended it first.) The todo item moved above the pause menu results one.

## What already exists

- run_end_cause (stats.nvgt) is set by every fatal blow in endrun.nvgt: the obstacle type from stat_caught() (last_caught), or hazards, hazard_ledge, floor_breakers, floor_breaker_ledge, vehicle_shots, aircraft_shots, insect_clap, ladder_collapse, ladder_fall, pipe_sprays, and on rhythmic steps belt_fall, stumble and trip; "" for a quit or restart. session_end_cause keeps the last classic endless run's, saved.
- end_cause_text() (stats_menu.nvgt) words every cause, "falling into a hazard" to "tripping by stepping too fast", for the session results' "death outcome" line and rhythm_result_lines()' (steprecords.nvgt).
- Statistics (stats.nvgt) count classic endless runs only; rhythmic runs keep their own records in steprecords.nvgt, shown in the statistics menu's rhythmic records; timed runs keep timed_deaths and rhythm_timed_deaths per level.
- lifetime_stat_lines() (stats_menu.nvgt): last played, runs per level, best distances, then the running, obstacle and hit lines.

## Open questions (one at a time)

1. Which runs count, and where the counts are shown.
2. How the lines read, and their order.
3. Whether a hardcore death counts the same, and anything else (clearing, achievements, docks).

## Q&A log

Q1 (2026-12-07): Which runs count, and where? Claude offered A, one "deaths by cause" list in the lifetime statistics counting every endless run that ends in a death, classic and rhythmic, standard and hardcore; B, classic in the lifetime statistics and rhythmic in the rhythmic records; C, A plus timed runs; and recommended A, the todo's own falling off the belt being rhythmic only, and timed runs keeping their own deaths per level. Dev: "I like A." Settled: A.

Q2 (2026-12-07): How the lines read and their order? Claude first proposed "total deaths" then only the causes that have happened, most first, after the hit lines. Dev: "I thought most stats have 0s printed in the menu? I mean on a fresh save." Right: add_count_line() always adds its line, "total" first in the lifetime list. Revised: "total deaths, 0", then every cause, all 26 even at 0, as "total deaths by " + end_cause_text() ("total deaths by falling into a hazard, 0"), in a fixed order, the game's usual obstacle order as the hit lines, the rhythmic causes (belt fall, stumble, trip) last, right after the hit lines. Dev: "yes". Settled.

Q3 (2026-12-07): The rest? Claude proposed: a hardcore death counts the same; the counts live with the lifetime statistics, cleared, copied and exported with them; no achievements (deaths are negative stats); statistics.txt and the todo item moved to finished; the entry, 4.2's first: "Added deaths by cause to your lifetime statistics, counting how many of your endless runs ended in each way, from falling into a hazard to falling off the back of the belt, on classic or rhythmic steps."
Dev: "I agree. Not every set of stats need achievments." Settled.

## THE PLAN IS SETTLED (2026-12-07)

1. Counting and lines: a lifetime count per cause (and a total) added when an endless run, classic or rhythmic, standard or hardcore, ends in a death (run_end_cause not ""), saved with the lifetime statistics, cleared, copied and exported with them; "total deaths" then the 26 "total deaths by " + end_cause_text() lines after the hit lines in lifetime_stat_lines(), the obstacle order, the rhythmic causes last. This opens 4.2.
2. Docks: statistics.txt, the todo item to finished, the changelog entry as approved under "New in 4.2.", build/version.txt to 4.2.

## Build notes

Section 1 BUILT (2026-12-07, not yet tested): stats.nvgt's death_causes (27, in the hit lines' order with each obstacle's own ways of dying beside it, the rhythmic belt_fall, stumble and trip last), their keys deaths and deaths_<cause> in lifetime_stat_keys() so they save and clear with the lifetime; count_death_cause() from end_run_stats() (classic endless) and end_rhythm_records() (rhythmic endless, not timed), skipping a quit or restart (run_end_cause ""); stats_menu.nvgt's add_death_lines() after the hit lines, lifetime only: "total deaths", then "total deaths by " + end_cause_text() for each cause, even at 0.
Claude found two old bugs while listing the causes: a fatal wind (stat_caught("winds")) set run_end_cause "winds", which end_cause_text() didn't know, so the death outcome said "none"; and winds were missing from the hit lines, though caught_winds was counted. Fixed: end_cause_text() says "a wind hit", and "times hit by winds" sits after barriers in the hit lines. So 27 causes, not 26.
Section 1 tests: 1 of 3 (a classic endless death counted in total deaths and its cause, the lines and the winds hit line shown) PASSED. 2 of 3 (a rhythmic fall off the belt counted; a quit counts nothing) PASSED. 3 of 3 (a wind death says "a wind hit" and counts) PASSED. Section 1 COMPLETE.

## Proposed changelog entries (4.2, decided in the docks section)

- Added deaths by cause to your lifetime statistics, counting how many of your endless runs ended in each way, from falling into a hazard to falling off the back of the belt, on classic or rhythmic steps. (approved)
- Fixed a bug where an endless run ended by a wind said its death outcome was none. (found in section 1; approved)
- Fixed a bug where your statistics never showed how many times winds hit you, though they were counted. (found in section 1; approved)

Section 2 COMPLETE (2026-12-07): the dev approved the 3 entries ("Those 3 entries sound good."), written under "New in 4.2." newest first (the winds hit lines fix, the wind death outcome fix, deaths by cause), 4.2 at 3 of 10; build/version.txt 4.2; statistics.txt's lifetime paragraph names the deaths by cause; the todo item moved to finished, first; template.lng and english.lng gain "total deaths", "total deaths by *" and "a wind hit". Deaths by cause is complete.
