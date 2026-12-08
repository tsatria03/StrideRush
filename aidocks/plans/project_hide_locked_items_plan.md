---
name: project_hide_locked_items_plan
description: COMPLETE (2026-12-08, 4.3's 3rd entry, 3 sections): a settings option to hide menu items you haven't unlocked yet, the todo list's first item, modeled on the dev's CookieCraze show locked items setting; Q&A log
metadata:
  type: project
---

# Hide locked items plan

The todo item: "Add an option to the settings menu that hides menu items you haven't unlocked yet." The dev (2026-12-08): "We need to talk about hiding locked items, as I need you to look at my other game for this." (CookieCraze, read only; never named in code, [[feedback_no_game_names_in_code]].)

## The reference (CookieCraze, read 2026-12-08)

- One checkbox in its game settings, "Enable showing locked items and menus in the shop list." (show_locked_shops in dec.nvgt, saved with the settings), on by default so nothing changes until a player turns it off.
- In its shop menus (menu.nvgt), a locked category or item reads "<name>. Unlocked at rank X." and choosing it plays an error sound and a dialog saying what it needs. With the setting off, the locked entry is skipped entirely (a continue before add_item), so the menu only lists what's open. It started with the bundle and singles shops and was later extended to the ticket shop.
- Separately, data files give each shop entry and each achievement a hidden flag, which hides it until unlocked whatever the setting; the setting itself never touches achievements.

## Stride Rush today

Locked items show in menu.nvgt's mode menu (endless, timed, free), steps menu (rhythmic), hardcore choice, difficulty menu and practice menu, each "<name>. Unlocked ..." with a dialog on choosing it that keeps focus there; the difficulty and practice menus' intros count them ("3 of 5 unlocked"). The achievements menu shows "<name>, locked". The player shop has no locked entries. See [[project_todo_findings]] item 1.

## Q&A log

Q1 (Claude, 2026-12-08): which menus does the option cover? The five with locked choices (modes, steps, hardcore, difficulty, practice), leaving achievements out (recommended, as CookieCraze does), or all six.
A1 (dev): "I'd say the 5 menus, but as for achievements, do they have any flags in the file? Or no." So the option covers the five menus. Claude checked: no. Each of the 225 achievements in sdr/data/config/game/achievements.ini has only stat, threshold, scope, name, description and hint (read in achievements.nvgt); nothing hides one.
Q2 (Claude): should this plan also add a hidden field to achievements.ini (CookieCraze's hidden flag)? No, keep to the menu option (recommended), or yes. A2 (dev): "For hidden achievements, add that to the todo list for later." Added to the todo list's unfinished section: "Add a way to hide an achievement from the achievements menu until you unlock it, set for each one in the achievements file." Not part of this plan.
Q3 (Claude): with locked items hidden, what does the difficulty and practice menus' count say? Keep counting everything, "3 of 5 unlocked" (recommended), or count only what's shown (and drop it). A3 (dev): "I'd say it will be hidden, but still says x of x unlocked for example." So the intro counts stay as they are, over every choice; only the list is shorter.
Q4 (Claude): the steps and survival menus have two choices each; with the locked one hidden only one is left. Skip the menu and go on with the only choice, classic steps or standard, with back from the next menu stepping past it too (recommended), or still show it with one choice? A4 (dev): "I recommend skip showing the menu for no reason." So a menu left with one choice is skipped, and back from the menu after it steps back past it.
Q5 (Claude): the checkbox: "Show locked items in menus", the Menu tab after "Show export options in menus", from the main menu only (in the if (!ingame) block, like clear, copy and export), on by default and on again after a settings reset. A5 (dev): "Yes, put it after the export checkbox".

Q6 (dev, on the proposed sections and entry): "Do you think if the diff level menu has only one option, it should skip that too, and start running?" Claude: yes, the difficulty menu is a how-to-play setting like steps and survival, so with only easy open the run starts as soon as you choose endless or timed (easy, classic, standard); but the mode and practice menus always show, since they say what you're about to play (a new player would otherwise land in practice, or on the speed menu, unseen). A6 (dev): "yes". So: steps, survival and difficulty are skipped when only one choice is open; mode and practice always show.

## Sections (proposed 2026-12-08)

Section 1, the setting: show_locked_items (dec.nvgt, true), saved and loaded in savefuncts.nvgt, reset to true, and the checkbox in settings_menu.nvgt after export. Nothing reads it yet.

Section 2, the menus: with it off, menu.nvgt's mode, difficulty and practice menus skip their locked items (the intro counts unchanged); the steps, survival and difficulty menus are skipped with their only choice when the rest are locked (so with only easy open, choosing endless or timed starts the run), and back steps back to the last menu actually shown; focus follows item ids, not positions, since hidden items shift them.

Section 3, docks: the changelog entry, the settings document's Menu tab line, and the todo item moved to finished.
Q7 (Claude): the changelog entry: "Added a show locked items in menus option to the menu tab of the settings menu, which you can turn off to hide the modes, difficulty levels and practice choices you haven't unlocked yet, and to skip the steps, survival or difficulty menu while it has only one choice." A7 (dev): "yes". PLAN SETTLED (2026-12-08). Section 3 uses it unchanged.

Section 1 BUILT (2026-12-08): dec.nvgt show_locked_items = true; savefuncts.nvgt loads and saves it; settings_menu.nvgt: new_locked, locked_box ("Show locked items in menus") after export in the main-menu-only block, read back, applied, restored and reset to true; template.lng and english.lng gain the label. Nothing reads it yet.
Test 1 (the box after export, checked by default, unchecked and saved stays unchecked): PASSED.
Test 2 (reset settings checks it again): PASSED. SECTION 1 COMPLETE (2026-12-08).

Section 2 BUILT (2026-12-08), menu.nvgt only: the mode menu leaves out locked endless, timed and free when show_locked_items is off; steps_menu_skipped() and survival_menu_skipped() (off, and rhythmic steps or hardcore locked) make choose_steps() and choose_survival() return 0 at once (never with always_open, so free runs keep both); only_open_level() makes choose_difficulty() return the one open level; the difficulty and practice menus leave out locked items (counts unchanged) and focus by item, mapping the remembered level or choice to its listed position (focus_pos); play_game()'s loops break past a skipped menu when the one after it is escaped (to the last menu shown).
Tests on a fresh save (the dev's own save backed up in user/). Test 1 (option off: the mode menu lists only debug, practice and back; the practice menu says 1 of N and lists only hazards): PASSED.
Test 2 (5 hazards in practice: endless listed, practice says 2 of N with the cursor on hazards; endless starts the run at once on easy, no steps, survival or difficulty menu): PASSED. Test value (to undo): modes.ini difficulty_unlock_runs=1.
CHANGED (dev, 2026-12-08, before test 3): "I just realized that since the diff level says how menny need need unlocking, that menu should not be skipped with only one choice in it." This REVERSES A6 for the difficulty menu: it always shows (only_open_level() removed); only the steps and survival menus are skipped. So with only easy open, choosing endless shows the difficulty menu (1 of 5 unlocked) after the skipped steps and survival.
Q8 (Claude): the entry without the difficulty menu: "Added a show locked items in menus option to the menu tab of the settings menu, which you can turn off to hide the modes, difficulty levels and practice choices you haven't unlocked yet, and to skip the steps or survival menu while it has only one choice." A8 (dev): "Yes." This REPLACES A7's entry. The dev also asked for the test value back (difficulty_unlock_runs=5 restored) and opens medium with 5 easy runs themselves.
Test 3 (endless with only easy: steps and survival skipped, difficulty shows 1 of 5 with easy; escape lands on the mode menu; after 5 easy runs through a door, timed listed and the difficulty menu shows 2 of 5, easy and medium, cursor on easy): PASSED.
Test 4 (timed: steps skipped, difficulty shows timed's own open levels and count, escape lands on the mode menu): PASSED.
Test 5 (option back on: free run listed as locked, steps and survival menus shown with their locked choices, all five levels listed): PASSED. SECTION 2 COMPLETE (2026-12-08).
CHANGED (dev, 2026-12-08, after committing Section 2): "Please make the setting off by default, as I want players to not see what unlockes what. It's more fun this way. Update the docks after." This REVERSES A5's default: show_locked_items is false in dec.nvgt and after a settings reset (a save that stored it keeps its own value).
Section 3 BUILT (2026-12-08): the entry, reworded for the off default since A8's said "which you can turn off": "Added a show locked items in menus option to the menu tab of the settings menu, off by default so the modes, difficulty levels and practice choices you haven't unlocked yet stay hidden, and the steps or survival menu is skipped while it has only one choice, which you can turn on to see each locked item and what opens it." (on top of 4.3, 3 of 10); readme.txt's Menu tab paragraph (the new option, and a stale "clear on by default" fixed: clear, copy and export are all off) and its F2 line (showing locked items is main menu only); difficulty.txt, practice_runs.txt, rhythmic_steps.txt and hardcore_runs.txt describe the hidden or skipped default and what the option shows; the todo item moved to finished. PLAN COMPLETE.
