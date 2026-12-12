---
name: project_last_choices_plan
description: SETTLED (2026-12-11, for 5.1's 1st and 2nd entries, 3 sections; moved from 5.0's last entry at the dev's word): the mode menu opening on the mode you last chose, and a start running right away checkbox in the free run setup window, one plan from Claude's small 5.0 suggestions 1 and 2; Q&A log
metadata:
  type: project
---

Status: SETTLED (2026-12-11), 3 sections, for 5.1's 1st and 2nd entries, waiting for the dev to commit it. Nothing built yet.

From Claude's small suggestions for 5.0's last entry ([[project_suggestions]], "For 5.0's last entry, small ones"): 1, the mode menu opens on the mode you last chose; 2, a start running right away checkbox in the free run setup window ([[project_free_run_memory_plan]]). The dev: "I think I like a combo of 1 and 2, but as one plan." 5.0 is at 19 of 20 entries, so this is its last.

The code today: choose_game_mode() (menu.nvgt) opens with focus -1, its top line (debug run on source, else endless run), every time; the steps and survival menus remember their last choice in last_steps and last_survival, globals set to -1 at launch, so only until the game closes. choose_free_setup() (freerun.nvgt) is one window with Steps, Survival and Difficulty lists, Okay and Cancel; a free run always starts standing still, the belt moving only after the console's start running (free_start_running()).

## Q&A log

Q1 (how long the mode menu remembers): until the game closes, as the steps and survival menus remember theirs, a fresh launch opening on the top line again; or kept in the game save across launches. Asked, recommending until the game closes. Dev: "Untill the game closes, for all of the game modes. I know free run doesn't need this because it already saves right?" Settled: until the game closes, every mode's line remembered, free run's included. Claude: free run still needs it, since freerun.srf keeps the setup inside a free run, not where the mode menu's cursor is; with free run last chosen, the mode menu opens on free run, then its setup window on your saved choices.

The dev, before answering Q2: "Wait, when you said the modes, witch did you mean? I asoomed it was the diff level choosers". Claude: the mode menu, "Choose the game you'd like to play." (debug, endless, timed, mini, free and practice run); the difficulty menu (last_difficulty), the practice obstacle menu (last_practice_choice) and the minigame menu (last_minigame) already open on your last choice until the game closes, so only the mode menu doesn't. Asked whether the plan should still be the mode menu.

Q2 (start running right away on a replay): a replay or restart starts standing still today; with the checkbox on, should a replay and restart start running at once too, or only the first run after the setup window? Asked, recommending replays and restarts too.
Dev: "1 and 2, yes." Settled: the mode menu it is, and the checkbox applies to replays and restarts too, every start of the run moving at once while it's on.

Q3 (the checkbox itself): named "Start running right away", after the three lists and before Okay (lists, then checkboxes, then buttons, as [[feedback_settings_tab_order]]), off by default, its choice saved in freerun.srf with the rest of the setup, so delete free run setup turns it back off. Asked, recommending that. The dev asked what the label was, then for other names without "Enable"; Claude offered start running right away, start running at once, start running automatically, start the belt moving, and skip standing still, recommending the first. Dev: "I like start running automaticly". Settled: the label is "Start running automatically". Its place, default and saving: asked again, as recommended above. Dev: "yes. the toggle will appear before okay, so after the lists." Settled: after the three lists, before Okay and Cancel, off by default, saved in freerun.srf.

Q4 (what's said when it starts you running): the console's start running says "You've started running." in the misc buffer; with the checkbox on, the run starting already announces the environment and your footsteps and heartbeat begin. Asked, recommending no extra line. Dev: "no extra line." Settled.

## The plan

Section 1, the mode menu: choose_game_mode() (menu.nvgt) opens on the mode you last chose, found by its item id (a hidden locked mode shifts the positions, as the difficulty menu finds last_difficulty), kept in a global until the game closes, every mode's line included (debug run on source too); a fresh launch opens on the top line.

Section 2, start running automatically: a "Start running automatically" checkbox in the free run setup window (choose_free_setup(), freerun.nvgt), after the Steps, Survival and Difficulty lists and before Okay and Cancel, off by default, saved in freerun.srf with the rest of the setup (freememory.nvgt), so delete free run setup turns it off. While it's on, every start of the free run moves at once, as the console's start running does (free_start_running()): the first run after the window, every replay and every restart. Nothing extra is said; the run's start and your footsteps and heartbeat beginning tell you.

Section 3, docks only ([[feedback_docks_last_section]]): the changelog entry; free_runs.txt (the setup window's checkbox, the first run and replays); the readme's play game sentence (readme.txt, "Play game asks which game you'd like to play"); the language template.

Proposed changelog entry, 5.0's 20th and last (asked):
- Added a start running automatically checkbox to the free run setup, off by default, so your free run starts moving as soon as it begins, and after every replay, and made it so play game now opens on the game you last chose, until you close Stride Rush.
Dev: "Actually, let's save this for 5.1 because this is better if it had 2 entries." Settled: the plan moves to 5.1, with two entries, one per part; 5.0 stays at 19 until something else fills its 20th. Two entries proposed, newest on top (asked):
- Made it so play game now opens on the game you last chose, until you close Stride Rush.
- Added a start running automatically checkbox to the free run setup, off by default, so your free run starts moving as soon as it begins, and again after every replay or restart.
Dev: "the 5.1 entries are good." Settled. (The dev filled 5.0's 20th with its own entry at the bottom of the block, so 5.1 opens with this plan; build/version.txt goes to 5.1 with its first entry.)

Status: SETTLED (2026-12-11), 3 sections (the last docks only), for 5.1's 1st and 2nd entries, waiting for the dev to commit it.
