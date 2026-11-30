---
name: project_timed_balance_plan
description: SETTLED (2026-11-29, for 3.1, 2 sections): timed runs can barely or never be won, since clean passes can't keep the countdown ahead of the finish line; Q&A log
metadata:
  type: project
---

# Timed run balance plan

The dev (2026-11-29), testing the unlock dialogs: "I can never seem to reach the finishline, even if I do not get hit by anything." then "Let's talk about the timed run mode." Timed runs are 2.2's ([[project_timed_run_plan]]).

## How a timed run works (timerun.nvgt, tuning.nvgt)

- Countdown starts at timed_start_seconds {60, 50, 40, 30, 20} (easy to chaos); each clean pass of an obstacle (timed_pass_stats) adds timed_pass_seconds {7, 6, 5, 4, 4}; each hit takes timed_hit_seconds {5, 5, 7, 8, 10}. Win at timed_finish_seconds {300, 270, 240, 210, 180} of running with time left.
- To win unhit you need (finish - start) / pass clean passes: easy 240/7 = 35, medium 220/6 = 37, hard 200/5 = 40, insane 180/4 = 45, chaos 160/4 = 40.

## Claude's estimate of what a run offers (2026-11-29)

- One spawn per countdown (5 steps, 2.5 s at 500 ms, shorter as it speeds up) plus floor (easy 2 to 5 s, chaos 1 to 4 s): about 6 s per spawn early on easy, 4.5 to 5 s later, about 4 s on chaos; so roughly 55 to 60 spawns in a winning run on any level.
- Only obstacles add time. Items, powerups, slides and trampolines take about a third to two fifths of spawns (gold packs never come in timed runs), and obstacles passed on a slide or trampoline flight don't count. So roughly 30 to 35 obstacles: easy needs 35, the rest need 37 to 45.
- So easy is winnable only with near-perfect luck and play, and medium to chaos can't be won at all, even with no hits. These are estimates from the tuning, not measured runs.

## Q&A log

Q1. How to make it winnable: raise timed_pass_seconds (recommended, e.g. 10 on easy down to 7 on chaos), lower the finish line, raise the starting clock, or let picked-up items add time?
A1 (dev): "I'd say these would help." quoting the first and last: raise the pass time, and let items you pick up add a little time too.

Q2. The numbers: timed_pass_seconds {10, 9, 8, 7, 7} (from {7, 6, 5, 4, 4}), a win unhit then needing about 23 to 26 clean passes of roughly 30 to 35; 2 s for each item picked up on every level (by hand, helper or slide; breaking gives nothing); hits, finish lines and starting clocks unchanged.
A2 (dev): "these work"

Q3. The changelog wording (3.1's 10th, filling it): "Made it so timed runs can now be won, since each obstacle you get past cleanly adds more time, from 10 seconds on easy down to 7 on insane and chaos, and each item you pick up adds 2 seconds." Two sections; offer the V3.10 tag after the last commit.
A3 (dev): "yes."

## Settled design

- timed_pass_seconds {10, 9, 8, 7, 7}.
- A new timed_item_seconds 2: timed_pass() (timerun.nvgt, called from stat_add()) also adds it for any "<item>_picked_up" statistic (ammo packs, keys, shields, capsules, potions, teleporters, gliders; gold packs never come in timed runs), however it was picked up; a broken item adds nothing.
- Hits, finish lines, starting clocks and warnings unchanged.

## Sections (PLAN SETTLED 2026-11-29)

1. Code: the tuning values and the item time in timed_pass().
2. Docks: timed_runs.txt, then the changelog entry (3.1's 10th of 10).
