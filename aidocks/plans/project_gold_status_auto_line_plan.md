---
name: project_gold_status_auto_line_plan
description: COMPLETE (2026-12-12, 5.1's 9th and 10th entries, 2 sections): a gold coins line in view session statuses, and an "auto start" line in the free run console's view current setup, from Claude's last two 5.1 suggestions; Q&A log
metadata:
  type: project
---

Status: SETTLED (2026-12-12), 2 sections (the last docks only), for 5.1's 9th and 10th entries, committed (41638ea). Both sections built and passed (2026-12-12).

From Claude's last two 5.1 suggestions ([[project_suggestions]], "For 5.1's last 2 entries"): 1, gold in session statuses; 2, the start running automatically checkbox in view current setup. The dev: "I like 1, but for 2, the display line is too long. Think of a shorter line for the view setup screen." Claude offered "auto start, on", "starts, running" and "start mode, running", recommending the first; dev: "I like the first one." Settled: "auto start, on" or "auto start, off". 5.1 is at 8 of 10.

The code today: session_status_lines() (stats_menu.nvgt) has no gold line outside a minigame, whose "gold earned" leads the list; Y says shown_coins() (goldpack.nvgt): saved coins in a counted run, the run's own in a free, debug or hardcore run. free_setup_lines() (freerun.nvgt) lists the belt, running speed, running difficulty, spacing, death mode, footsteps, heartbeat, step mode, survival, autopilot mode and difficulty, practice hints, environment, slide, powerups and what's coming; free_auto_start (freememory.nvgt) isn't listed.

## Q&A log

Q1 (where the gold line goes, and when): "gold coins, 1,250", Y's balance, right after your health, lives and shield and before your stats, in every run but a minigame (which has gold earned), mirroring Y, which gives shown_coins() in every other run, timed and practice included (your saved coins there). Asked, recommending that. Dev: "agreed." Settled.

Q2 (where "auto start" goes in view current setup): right after the first line, "belt, running" or "standing still", since both are about whether you're moving. Asked, recommending that. Dev: "yes." Settled.

## The plan

Section 1, code: free_setup_lines() (freerun.nvgt) adds "auto start, on" or "off" (free_auto_start) right after the belt line; session_status_lines() (stats_menu.nvgt) adds "gold coins, N" (thousands_text(shown_coins())) after the health, lives and shield lines and before the stats, outside a mini run.

Section 2, docks only ([[feedback_docks_last_section]]): the changelog entries; the readme's session statuses line; free_runs.txt's view current setup list; the language template.

Changelog entries, 5.1's 9th and 10th, newest on top (dev: "that's good."; settled):
- Added your gold coins to view session statuses in the pause menu, the same amount Y tells you, in every run but a minigame, which already shows the gold it has earned.
- Added whether you start running automatically to view current setup in the free run console.


Sections 1 and 2 built together (2026-12-12, the dev: "Commited. do sections 1 and 2."): session_status_lines() adds "gold coins, N" (thousands_text(shown_coins())) after the shield, outside a mini run; free_setup_lines() adds "auto start, on/off" after the belt line; the two entries on top of 5.1, filling it at 10; the readme's statuses list with gold coins; free_runs.txt's view current setup list starting with whether you start running automatically; the language template (one line added, "auto start").
Tested (2026-12-12), 3 of 3 passed, by the dev ("I manually tested. And it worked. passed."): gold coins after the shield in an endless run, none in a minigame, auto start after the belt line in view current setup.
