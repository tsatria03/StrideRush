---
name: project_free_run_memory_plan
description: SETTLED (2026-12-11, for 5.0, 4 sections, 4 entries): free runs remembering the last setup in saves/freerun.srf, restored at the next free run through a setup form, with delete, export and import free run setup in manage user data; committed in 8e79715; from Claude's 5.0 game suggestions (4); Q&A log
metadata:
  type: project
---

Status: SETTLED (2026-12-11), 4 sections (the last docks only), committed by the dev in 8e79715. Nothing built yet; Section 1 is next.

From Claude's 5.0 game suggestions ([[project_suggestions]], 4): named free run setups were put on the maybe list ("managing several free run srf files is going to make this a bit complex"); the simpler shape was taken up. The dev: "I was hoping it would be simpler, like freerun.srf. Do you think that could be possible to do? in the saves folder." Claude: one encrypted saves/freerun.srf holding a single setup (the console's settings, what's queued on the belt, what you carry), saved automatically on leaving a free run, restored at the next, like debug.srf for the debug setup, with a reset setup item in the console back to the defaults. The dev: "Yes. I'd turn this into an actual thing we could do. Add it to my todo list, and then we can plan it. I have some questions of my own."
Todo line: "Make free runs remember your last setup, so the next free run starts with the same console settings, belt and items, with a way to reset it back to the defaults."

The code today: freerun.nvgt keeps the console's settings through replays and restarts (free_prepare_replay(), free_reserve_set and the other free_ values), reset back at the game menu (reset_free_settings()); debug.srf (menu.nvgt debug_setup()) is the model for one remembered set.

## Q&A log

The dev's questions: "1. How would you load/save a run. 2. how do you reset a setup?. 3. What would be supported?" Claude: 1, automatic: saved on leaving a free run for the game menu (where today it's thrown away), read back as the next free run starts, standing still with the settings and queue in place as a replay does; 2, a "reset setup" item in the console's settings tab, "Are you sure?" Yes then No, back to the defaults a new free run gets (reset_free_settings()); 3, what a replay keeps: difficulty, steps and survival, speed, spacing, environment, death mode, hints, heartbeat, autopilot mode and difficulty, health, lives, shield strength, gun reserves, and the belt queue with its continuous rules, lanes and combinations; not the inventory, gold or character upgrades, which reset each replay; asked whether to add those. Dev: "It should match what a replay keeps." Settled.

The code today for starting one: choose_free_setup() (freerun.nvgt) calls reset_free_settings(), then asks steps (choose_steps()), survival (choose_survival()) and difficulty (choose_free_difficulty()).

Q4 (the starting questions with a saved setup): still asked, each menu opening on the saved choice so Enter three times keeps it, and a change there replacing that part of the saved setup; the rest of the setup (speed, belt and so on) loaded as saved. Recommended over skipping them, which would leave no way to change steps or survival but the console. Dev: "I was thinking we chould turn the free run setup into a form dialog, just like the debug does, then it can propperly save your place." Settled: one form window in place of the three menus, as debug_setup() (menu.nvgt) is: a list per choice, each opening on its saved choice, Okay (the default button) and Cancel, escape stepping back silently.

Q5 (what the form holds): Steps, Survival and Difficulty, the three questions today, then Okay, Cancel and a Reset setup button (back to the defaults, after "Are you sure?"), so a fresh start is one press before the run, and the console's reset item isn't needed; speed, environment, death mode and the rest stay in the console as now. Recommended. Dev: "Yes, minus the reset button. A delet option will appear in the user data menu." Settled: the form holds Steps, Survival and Difficulty, then Okay and Cancel; no reset button, and no console reset item; a fresh start is deleting the setup from manage user data.

The code today: manage user data (user_data_menu(), menu.nvgt) has delete, export and import save and settings, and open user data folder; the save is saves/game.srf, the settings preffs/settings.srf with preffs/debug.srf on source (user_data_files(), datafuncts.nvgt).

Q6 (the user data side): saves/freerun.srf joins the save, so export, import and delete save carry it with game.srf, and a new "delete free run setup" item, after delete settings, deletes only it, after "Are you sure?". Recommended. Dev: "That works. the delete/export/import save buttons will also cover freerun.srf as well." Settled.

## The settled plan

Section 1, the remembered setup: saves/freerun.srf, a savedata file with its own key, holding what a replay keeps: steps, survival, difficulty, speed mode and speed, spacing, environment, death mode, hints, heartbeat, autopilot mode and difficulty, health, lives, shield strength, each gun's reserve or unlimited, and the belt queue (every batch, the continuous ones, their lanes and combinations); written when you leave a free run for the game menu, read back as the next free run's setup opens, anything missing at the free run's defaults.

Section 2, the setup form: one "Free run setup" window in place of the three menus (choose_free_setup(), freerun.nvgt), as the debug setup is: Steps, Survival and Difficulty lists, each opening on the saved choice, Okay (the default button) and Cancel, escape stepping back to the mode menu silently; a change there replaces that part of the saved setup, and everything else loads as saved.

Section 3, user data: the free run setup as a third kind beside the save and the settings (user_data_files(), datafuncts.nvgt), the save still game.srf alone; delete, export and import free run setup in manage user data, each after its settings item, working as the save's and settings' do (backups/saves/freerun.srf, "Are you sure?" before a delete or an import over it). The save's three items renamed delete game save, export game save and import game save (dev, 2026-12-11: "the delete/export/import save options should be renamed to delete/export/import game save."), with their messages and the readme to match; the settings' three likewise delete game settings, export game settings and import game settings (dev: "Also do the same for the setting options too, so delete/export/import game settings. 1 entry for both combined."), the two renames one changelog entry of their own. Order (dev, before committing: "put the free run options before the game options in the user data menu."): each group puts the free run setup first: delete free run setup, delete game save, delete game settings; export free run setup, export game save, export game settings; import free run setup, import game save, import game settings; then open user data folder and back.

Section 4, docks only ([[feedback_docks_last_section]]): the changelog entries; free_runs.txt and the readme's data menu paragraph; the todo item finished; the language template.

Proposed changelog entries, newest on top:
- Made it so delete, export and import save and settings, in manage user data, are now called delete, export and import game save and game settings.
- Added delete, export and import free run setup to manage user data in the data menu, so your free run setup can be backed up, brought back or cleared on its own, without touching your game save.
- Made it so the free run setup is now one window, with lists for your steps, survival and difficulty that open on your last choices.
- Made it so free runs now remember your last setup, from your speed and difficulty to everything queued on the belt, so your next free run starts just the way you left it.

Reopened before the commit: the dev: "Actually, there should be 3 buttons. delete free run setup, export free run setup, and import free run setup. in the user data menu. That way it does not wipe out game.srf." Settled: three items in manage user data, each next to its kind as the menu groups them: delete save, delete settings, delete free run setup; export save, export settings, export free run setup; import save, import settings, import free run setup.
Q7 (the save's buttons): with the free run setup's own three, the save's delete, export and import go back to game.srf alone, as the settings' cover only settings, so no button touches two kinds. Recommended. Dev: "yes." Settled.

Status: SETTLED (2026-12-11), 4 sections, committed by the dev in 8e79715.
