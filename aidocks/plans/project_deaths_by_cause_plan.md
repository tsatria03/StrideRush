---
name: project_deaths_by_cause_plan
description: SETTLED, 2 sections, not built (2026-12-07, for 4.2): deaths by cause in your lifetime statistics, counting what ended your runs; the todo list item; Q&A log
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
