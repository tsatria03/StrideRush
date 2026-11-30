---
name: project_timed_balance_plan
description: COMPLETE (2026-11-29, 3.1's 10th entry, 2 sections): timed runs can barely or never be won, since clean passes can't keep the countdown ahead of the finish line; Q&A log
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
- (As built, after the dev's two changes.) timed_item_seconds {5, 4, 3, 2, 2} added for each item picked up, however it was picked up, and timed_break_seconds {5, 6, 7, 8, 8} taken for each one broken, in timed_pass() (timerun.nvgt, from stat_add()), matched by name through timed_item_kinds. The first idea was 2 s for a pickup and nothing for a break.
- Hits, finish lines, starting clocks and warnings unchanged.

## Sections (PLAN SETTLED 2026-11-29)

1. Code: the tuning values and the item time in timed_pass().
   BUILT and tested 2026-11-29 (both passed: the dev reached the finish line on easy; picking up an item added time). Changed after the test (dev): "picking up items should add 5 seconds, and breaking them should take 5. on medium, it's 4 for both, hard is 3 for both , and insaine/chaos is 2 for both." So timed_item_seconds {5, 4, 3, 2, 2}, added on a pickup and taken on a break, matched by name through timed_item_kinds (walls_broken, fake_doors_broken and ladders_broken also end in _broken). Then corrected (dev): "I just realized I got the item breaks in reverse." easy break 5 get 5, medium 6 and 4, hard 7 and 3, insane and chaos 8 and 2: timed_item_seconds {5, 4, 3, 2, 2} for a pickup, timed_break_seconds {5, 6, 7, 8, 8} for a break. The corrected values PASSED their test (2026-11-29). The changelog wording needs updating to match.
2. WRITTEN 2026-11-29 (no tests for docks); PLAN COMPLETE. The changelog reworded (dev): "I think timed runs could always be won in earler game versions, but it was much harder to do so." So "Made it so timed runs are much easier to win, ...". Docks: timed_runs.txt, then the changelog entry (3.1's 10th of 10).
