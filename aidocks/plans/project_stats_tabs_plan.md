---
name: project_stats_tabs_plan
description: SETTLED (2026-12-09, 4.8's 9th and 10th entries, 2 sections): achievement, session and lifetime statistics split into form_menu tabs, as the free run console and player shop are, the todo list's last open item; Q&A log
metadata:
  type: project
---

# Statistics tabs plan

Status: SETTLED (2026-12-09), waiting for the dev's commit before building. Closes 4.8 at 10 of 10. The todo list's one open item: "Split the statistics into sections or menu tabs, so long lists, such as the records for every minigame, are easier to find."

The dev asked whether it fits 4.8's last two entries; Claude: yes, 1 or 2. The dev: "I remember we had the exact same problem with the free run console as you can recall, but now that's fixed with tabs." The settled rule ([[project_shop_tabs_plan]], [[project_free_console_tabs_plan]]): form_menu tabs (m.add_tab(), m.add_item_to_tab()) for menus you choose from or read through, the form's own tab panel for windows you change.

The code today (stats_menu.nvgt): lifetime_stat_lines() joins, in order, the dates, runs and each level's best distance, add_running_lines(), add_obstacle_and_hit_lines() (passes, damage, lives, what caught you, items and weapons, deaths by cause), then timed_record_lines(), rhythm_record_lines(), hardcore_record_lines() and mini_record_lines() (15 games, four ways each). Session statistics is far shorter. Copy and export to file go through the same lines and would stay one text.

## Q&A log

Q1 (Claude): lifetime statistics as a form_menu with tabs: General (dates, runs, best distances, running), Obstacles (passes, damage, lives, what caught you), Items (items and weapons), Deaths (by cause), Records (timed, rhythmic and hardcore records), Minigames (each game's records); session statistics left a single list, being short (recommended)?
The dev: "Here's why this hole thing may need menu tabs like the shop for example. last played date, Wednesday, December 9, 2026. 1 of 509". Lifetime statistics is 509 lines today. Q1 stands.
The dev: "What do you think? how many lines would go in each tab?" Claude counted the code: General 17 (dates 2, runs 6, best distances 5, running 4); Obstacles 43 (passes 22, damage and lives 2, caught 16, shots and slips 3); Items 35 (8 items x 3, then 11); Deaths 28 (total and 27 causes); Records 85 (timed 25, rhythmic 40, hardcore 20); Minigames 300 (15 games x 4 ways x 5 lines). 508 of the 509. Q1 revised: Records split into Timed runs (25), Rhythmic steps (40) and Hardcore (20); the Minigames tab lists the 15 games, Enter on one opening its 20 lines (four ways x 5), escape stepping back to the tab: 8 tabs, none over 43 lines (recommended).
A1 (dev): "I believe so yes. Make the tabs alphabetical, minus the general tab." LIFETIME TABS: General first, then alphabetical: Deaths, Hardcore, Items, Minigames, Obstacles, Rhythmic steps, Timed runs. The Minigames tab lists the 15 games (menu order), Enter opening one game's 20 lines, escape back to the tab.
Q2 (Claude): session statistics too (about 88 lines: run details and running, obstacles 43, items 35), with tabs General, Items and Obstacles, wherever session stats show (the statistics menu, and the endless session results in the pause menu and after a run); timed, rhythmic and mini results stay single short lists (recommended)? A2 (dev): "Yes, tabs if possible."
Q3 (Claude): one entry, 4.8's 9th: "Made it so your session and lifetime statistics are now split into tabs, such as items, obstacles, deaths and the records for each kind of run, with each minigame's records on their own, so long lists are easier to move through."; the todo list's last item moves to finished (recommended).
The dev, before answering Q3: "What about the achievement stastic item?" achievement_stat_lines() (achievements_menu.nvgt): "achievements unlocked, N of 225", then every achievement not hidden (72 stay hidden until earned), session group first (session and timed scopes, 53) then lifetime (155 lifetime, 17 rhythmic and hardcore), each complete or incomplete with its progress: well over 100 lines. Q4 (Claude): tabs Session and Lifetime, the achievements menu's own two groups, each tab opening with its own unlocked count (recommended); or Complete and Incomplete. Q3 (the entry) waits, to name achievements too.
A4 (dev): "I was gonna say complete and incomplete." ACHIEVEMENT TABS: Complete, then Incomplete, each opening with its count ("achievements complete, N of 225" and "achievements incomplete, N"), its achievements in today's order (session group, then lifetime); hidden ones still left out until earned; a complete line no longer needs ", complete", an incomplete one keeps its progress.
Q3 revised (Claude): the entry, 4.8's 9th: "Made it so your achievement, session and lifetime statistics are now split into tabs, such as complete and incomplete achievements, items, obstacles, deaths and the records for each kind of run, with each minigame's records on their own, so long lists are easier to move through."
The dev: "I think 2 entries might be better." Q3 again (Claude), two entries filling 4.8 to 10 of 10: 9th "Made it so your achievement statistics are now split into complete and incomplete tabs, each with its own count, and your progress on the ones still to earn."; 10th "Made it so your session and lifetime statistics are now split into tabs, such as items, obstacles, deaths and the records for each kind of run, with each minigame's records on their own, so long lists are easier to move through."
A3 (dev): "that works." The two entries stand. PLAN SETTLED (2026-12-09).

## Section 1: code

stats_menu.nvgt: a tabbed reader beside show_stat_lines(), a form_menu with one tab per group (m.add_tab(), m.add_item_to_tab()), reopening on the tab and line you left (m.set_active_tab_silent()), escape stepping back silently; each group built by the blocks that already exist, split where they join:
- Achievement statistics (achievements_menu.nvgt's achievement_stat_lines() split): Complete ("achievements complete, N of 225", then the names) and Incomplete ("achievements incomplete, N", then each with its progress), session group then lifetime in each, hidden ones left out until earned.
- Session statistics: General (the run's own lines and running), Items, Obstacles; also wherever endless session results show (the pause menu and after a run, results_menu.nvgt).
- Lifetime statistics: General (dates, runs, best distances, running), then alphabetical: Deaths, Hardcore, Items, Minigames, Obstacles, Rhythmic steps, Timed runs. add_obstacle_and_hit_lines() separated from its item and death lines. Minigames lists the 15 games in menu order; Enter opens that game's 20 lines (mini_record_lines() for its four slots), escape back to the tab.
Copy and export to file keep the whole text as today. The language template refreshed.

## Section 2: docks

The two entries, 4.8's 9th and 10th (4.8 full); statistics.txt and achievements.txt (and the readme where it describes the statistics menu) describe the tabs; the todo list's last open item moves to finished, its open section keeping its placeholder line.
