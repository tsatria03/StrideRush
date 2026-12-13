---
name: project_menu_counts_statuses_plan
description: COMPLETE (2026-12-12, 5.1's 7th and 8th entries, 2 sections): unlock counts in the mode and minigame menus' intros, and a minigame's level, obstacles cleared and gold in view session statuses, one plan from Claude's small 5.1 suggestions 1 and 3; Q&A log
metadata:
  type: project
---

Status: SETTLED (2026-12-12), 2 sections, for 5.1's 7th and 8th entries, committed (2516e0f, force pushed at the dev's word after a split with GitHub). COMPLETE (2026-12-12): both sections built, 5.1's 7th and 8th entries.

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

Section 1 built (2026-12-12): session_status_lines() (stats_menu.nvgt) starts, in a mini run outside a demo, with "level, X of Y" (mini_level, mini_win_level()), "obstacles cleared, N" (thousands_text(mini_cleared)) and "gold earned, N" (thousands_text(mini_earned); first coins_text(), changed at the dev's word: "please change this to say, gold earned, x. it was repeating the gold coin phrase."); choose_game_mode() (menu.nvgt) counts 1 for practice plus endless_unlocked(), timed_mode_unlocked(), mini_mode_unlocked() and free_mode_unlocked() into "Choose the game you'd like to play. N of 5 unlocked."; choose_minigame() (minirun.nvgt) counts mini_game_open() over mini_game_ids into "... N of 15 unlocked.".
Section 1 tested (2026-12-12), 4 of 4 passed, by the dev ("I tested all the abuv. passed."): the mode menu's count of 5, the minigame menu's of 15, the three lines first in a minigame's statuses (gold as the number alone), none during a demo.
Section 2 built (2026-12-12, after the dev's "Major mini run enhancements." 6413210): the two entries on top of 5.1; the readme's play game sentence, now on its own line to stay under 1024, adding "and says how many of its five games you've unlocked, such as \"4 of 5 unlocked.\"", and its session statuses line (a mini run starts with your level, obstacles cleared and gold earned); mini_runs.txt (the minigame menu's count after the unlock line, and the statuses sentence); the language template (4 lines added for the counted intros, the 2 plain intros gone).
