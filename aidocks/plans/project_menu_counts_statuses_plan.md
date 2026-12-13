---
name: project_menu_counts_statuses_plan
description: SETTLED (2026-12-12, for 5.1's 7th and 8th entries, 2 sections): unlock counts in the mode and minigame menus' intros, and a minigame's level, obstacles cleared and gold in view session statuses, one plan from Claude's small 5.1 suggestions 1 and 3; Q&A log
metadata:
  type: project
---

Status: SETTLED (2026-12-12), 2 sections (the last docks only), for 5.1's 7th and 8th entries, waiting for the dev to commit it. Nothing built yet.

From Claude's small suggestions for 5.1's last entries ([[project_suggestions]], "For 5.1's last 4 entries"): 1, unlock counts in the mode and minigame menus; 3, a minigame's level, obstacles cleared and gold in session statuses. The dev: "I like 1 and 3, as one plan." 5.1 is at 6 of 10.

The code today: choose_difficulty() and choose_practice() (menu.nvgt) count what's open in their intros ("Choose a difficulty level. 3 of 5 unlocked.", "Choose what to practice. 6 of 16 obstacles unlocked."), counting hidden locked items too. choose_game_mode() (menu.nvgt) says "Choose the game you'd like to play." and choose_minigame() (minirun.nvgt) "Choose the minigame you'd like to play.", with no count. session_status_lines() (stats_menu.nvgt) lists health, lives (not in a mini run), shield (not in a mini run), the stats (attack only in an armed minigame, defence), lane, environment, survival, speed, distance, time and heart rate. L in a mini run says "Level 5 of 25, 22 obstacles cleared." (speak_mini_level()), Y "You've earned 900 gold coins in this minigame, and you have 262,370 saved in total." (speak_coins()).

## Q&A log

Q1 (where the minigame's lines go in session statuses, and what they say): first in the list, before health, as the main thing in a minigame: "level, 5 of 25", "obstacles cleared, 22", then "gold earned, 900 gold coins"; nothing during a demo's level 0 beyond what's there now, as L and Y say nothing then. Asked, recommending first in the list. Dev: "Put them first." Settled.

Q2 (the counts): the mode menu counts the five modes players have, endless, timed, mini, free and practice, leaving out the source-only debug run, practice always open: "Choose the game you'd like to play. 4 of 5 unlocked."; the minigame menu all 15: "Choose the minigame you'd like to play. 9 of 15 unlocked."; both counting hidden locked ones, as the difficulty and practice menus do with show_locked_items off. Asked, recommending that. Dev: "all 3 as listed." Settled.

## The plan

Section 1, code: choose_game_mode() (menu.nvgt) counts its five player modes open (endless_unlocked(), timed_mode_unlocked(), mini_mode_unlocked(), free_mode_unlocked(), practice always) into its intro; choose_minigame() (minirun.nvgt) counts mini_game_open() across all 15; session_status_lines() (stats_menu.nvgt) puts "level, X of Y", "obstacles cleared, N" and "gold earned, N gold coins" first in a mini run, not during a demo.

Section 2, docks only ([[feedback_docks_last_section]]): the changelog entries; the readme's play game sentence and session statuses line; mini_runs.txt (the minigame menu's count, the statuses lines); the language template.

Changelog entries, 5.1's 7th and 8th, newest on top (dev: "that's good."; settled):
- Added your level, obstacles cleared and gold earned to the top of view session statuses in the pause menu during a minigame.
- Made it so the mode and minigame menus now say how many you've unlocked, as the difficulty and practice menus already do.
