---
name: project_demo_question_setting_plan
description: COMPLETE (2026-12-11, 5.0's 8th entry, 2 sections): a setting to turn off the "Would you like to be shown what to do first?" question before practice runs and minigames; Q&A log
metadata:
  type: project
---

Status: COMPLETE (2026-12-11), 5.0 at 8 of 20. The plan was committed (93eb277); the dev had a todo entry added first ("Add a setting to turn off the question asking whether you'd like to be shown what to do first, before practice runs and minigames."). Section 1 built: ask_demo_question (dec.nvgt, true), saved in preffs/settings.srf, the checkbox after the Escape question from the main menu only, choose_practice_demo() returning 0 at once while it's off. PASSED (2026-12-11, dev: "The new setting works. Passed."). Then the dev: "Please rename this to say Show retry options after a practice or minigame demo. You can modify my earlier change log entry that mentions it." Done in the checkbox, practice_demo.nvgt's comment, practice_runs.txt, mini_runs.txt, the readme and 5.0's rename entry (unreleased, so its wording can change). Section 2, docks, written (after aca33d4): the changelog entry, the readme's Game tab paragraph, practice_runs.txt and mini_runs.txt, the todo item finished (the open section back to its placeholder); the template was already refreshed with the rename. COMPLETE, 5.0 at 8 of 20. Then the dev: "please move this checkbox after the other ask toggle. Ask to quit the run when pressing escape" Moved: the demo question's checkbox now comes before the Escape question, so the two ask toggles sit together with Escape last; the readme's Game tab paragraph follows the new order. No new changelog entry, since the setting itself is new in 5.0; asked as a yes or no, the dev: "Yes. modify the earlier ask entry." So the setting's entry now says where it sits: "Added a setting to the game tab of the settings menu, just before the one that asks to quit the run when you press escape, to ask whether you'd like to be shown what to do first before practice runs and minigames, on by default, so you can turn the question off."
After committing that (56e4609), the dev: "I just commited it, but then realized that I like the ask to be shown check box before ask to quit a lot better. Please move that toggle again, then modify my entry." Claude pointed out the commit already had the demo question first; the dev: "No I mean I like ask to quit first." So back to the settled place: the Escape question first, the demo question right after it; the readme back in that order; the entry now says "just after the one that asks to quit the run when you press escape".

The dev, 2026-12-11: "I need a setting to toggle the asking the demo question, butI'm not sure what to call it, or witch setting tab it will go."

The code today: choose_practice_demo() (menu.nvgt) asks "Would you like to be shown what to do first?", Yes then No, the cursor on No, after the practice speed and, since the minigame demo plan ([[project_mini_demo_plan]]), after a minigame's standard or hardcore; there's no way to skip the question. The Game tab (settings_menu.nvgt), from the main menu only, ends with three checkboxes: "Show session results after dying", "Show retry options after a practice death", "Show retry options after a minigame or practice demo" (show_demo_options).

## Q&A log

Q1 (name, tab and default): a Game tab checkbox, "Ask to be shown what to do first before practice and minigames", just before the demo's retry setting, main menu only like it, on by default so nothing changes for anyone; off, the question is skipped and the run starts with no demo, as if you'd chosen No. Recommended. Dev: "That works. it will appear after this. Ask to quit the run when pressing escape Check Box Checked" Settled: the name and default as recommended, placed right after "Ask to quit the run when pressing escape" (so before "Show session results after dying"), main menu only.

## The settled plan

Section 1, the setting: a saved bool, on by default, in preffs/settings.srf like the other Game tab checkboxes; the checkbox after the Escape question, from the main menu only; choose_practice_demo() (menu.nvgt) returns No at once while it's off, for practice and minigames alike.

Section 2, docks only ([[feedback_docks_last_section]]): the changelog entry; the readme's Game tab paragraph, practice_runs.txt and mini_runs.txt saying the question can be turned off; the language template.

Proposed changelog entry: Added a setting to the game tab of the settings menu to ask whether you'd like to be shown what to do first before practice runs and minigames, on by default, so you can turn the question off.

Status: SETTLED (2026-12-11), 2 sections, waiting for the dev to commit it.
