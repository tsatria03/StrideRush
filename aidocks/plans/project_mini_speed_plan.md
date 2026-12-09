---
name: project_mini_speed_plan
description: COMPLETE (2026-12-09, 4.6's 5th entry, 2 sections): hardcore mini runs speed up every 5 seconds, standard every 10 ([mini_runs] speedup_periods=10000,5000); Q&A log
metadata:
  type: project
---

# Mini run speed plan

From [[project_mini_run_games_plan]] Q29: top speed took about 7.5 minutes (endless runs' speedup_period, 10,000 ms, 45 speed-ups of 10 ms from 500 to 50), around level 12 to 15. The dev: "I want users to go at the fastest speed posible." Claude advised against much higher win levels (the 10 percent compounding rise: 25 times full strength at level 40) and offered a mini run speed-up period instead. The dev: "I want a new value, but give me examples of speedup numbers" (1 s 45 seconds; 2 s 90; 3 s 2.25 minutes; 4 s 3; 5 s 3.75, practice's rising rate; 7 s 5.25; 10 s 7.5), asked about 2,500 ms (about 1 minute 52), then: "would 2000ms take like 90seconds? if so, that could be good". Yes: 45 times 2 seconds.

## Settled

[mini_runs] speedup_period=4000 (tuning mini_speedup_period, modes.nvgt, 500 to 60,000), read by speedup_check() (game.nvgt) in a mini run in place of speedup_period; the win levels stay.

## Sections

1. Code: the value and speedup_check().
2. Docks: the entry, mini_runs.txt (speeds up every 4 seconds to 20 steps a second in 3 minutes), game_values.txt.

## Q&A log

Q1 (Claude): the entry, 4.6's fifth: "Made it so mini runs now speed up every 2 seconds, reaching full speed in about a minute and a half."
CHANGED (dev, final): "is 4000ms equaled to 3minutes exactly? If so, that's my final answer." Yes, 45 times 4 seconds is 180. speedup_period=4000. Q1 revised: "Made it so mini runs now speed up every 4 seconds, reaching full speed in 3 minutes."
CHANGED (dev): "Yes that works. But I have a much better idea. What about comma pares? standered will have the default 10000ms, and hardcore will have 5000ms. ... I decided I was okay with 10seconds after playing for a while." So a standard and hardcore pair, as [difficulty]'s multipliers are: standard 10,000 (as now), hardcore 5,000 (top speed in 3.75 minutes). Q2 (Claude): mini runs only, [mini_runs] speedup_periods=10000,5000 (recommended); or every hardcore run, endless too, in [difficulty] beside the other standard and hardcore pairs?
A2 (dev): "I'd say mini runs only, not the other modes." SETTLED: [mini_runs] speedup_periods=10000,5000 (tuning int[] mini_speedup_periods, read as a two-number list), speedup_check() using its first in a standard mini run and its second in a hardcore one. Sections as before (the docks now: hardcore mini runs speed up every 5 seconds, full speed in 3 and three-quarter minutes). Q3 (Claude): the entry: "Made it so hardcore mini runs now speed up twice as often as standard ones, reaching full speed in under 4 minutes."
A3 (dev): "Yes." PLAN SETTLED (2026-12-09): 2 sections, 4.6's 5th entry; the dev commits each section.

Section 1 BUILT (2026-12-09): tuning.nvgt int[] mini_speedup_periods {10000, 5000}; modes.nvgt reads [mini_runs] speedup_periods (two numbers, each 500 to 60,000); modes.ini speedup_periods=10000,5000; speedup_check() (game.nvgt) waits a mini run's first in standard, its second in hardcore.
The dev: "Remember that I cannot pess C for the speed." (C is a lane key; speed is read in the pause menu's view session statuses.) Found: session_status_lines() (stats_menu.nvgt) gave any run with no level outside practice and free runs a debug run's "milliseconds per step"; a mini run is left out now and says steps a second.
The dev moved on to the docks after testing and committing Section 1 (a13be63). SECTION 1 COMPLETE.

Section 2 BUILT (2026-12-09): the entry on top of "New in 4.6." (5 of 10); mini_runs.txt (standard reaches 20 steps a second in 7 and a half minutes; hardcore speeds up every 5 seconds, under 4 minutes); game_values.txt (speedup_periods). PLAN COMPLETE.
The dev afterwards: "I forgot to tell you that your test passed." Test step 1 (hardcore about 2.2 steps a second after 20 seconds, in the pause menu's statuses, steps a second): PASSED.
