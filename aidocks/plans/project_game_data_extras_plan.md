---
name: project_game_data_extras_plan
description: COMPLETE (2026-12-13, 5.2's 10th and last entry, 2 sections): open game data folder in manage game data, and the pack exports warning when loose files changed since the pack, suggestions 1 and 2 as one plan; Q&A log
metadata:
  type: project
---

Status: COMPLETE (2026-12-13), 2 sections (the last docks only), 5.2's 10th and last entry, so 5.2, the last version ([[project_final_version]]), is full at 10 of 10.

The dev (2026-12-13), offered three small suggestions for the final entry ([[project_suggestions]]): "I feel like 1 and 2 would be good, but as one plan."
1. Open game data folder: an item last in manage game data opening the game's data/assets folder in File Explorer, as open user data folder does for user data.
2. Export warns about unpacked changes: exporting the data config or the sound pack while loose files have changed since the pack was made says the export won't include them and asks whether to export anyway.

The code today: manage user data's open_user_data_folder() (menu.nvgt) runs explorer.exe through WINDIR on APPDATA_DIR, saying "Unable to open your user data folder." if it can't. Manage game data lists compile, decompile, export and import for the config and the sounds, then back. export_game_data() (menu.nvgt, [[project_game_data_backups_plan]]) asks only when replacing an earlier export; pack_up_to_date() (datafuncts.nvgt, [[project_pack_up_to_date_plan]]) tells a pack holding exactly the loose files, none changed since, from one that doesn't. The game folder is the exe's (cwd-relative paths), so its data/assets is a relative path to make absolute for Explorer.

## Q&A log

Q1 (which folder opens): data/assets, holding both the packs (compiled) and the loose files (decompiled), rather than the data folder (adding lang) or the game's own folder. Asked, recommending data/assets.
Dev: "yes". Settled: open game data folder opens data/assets.

Q2 (when the export warns, and how it asks): only when there are loose files and they differ from the pack (pack_up_to_date() false); with no loose files at all, as in a fresh release, nothing to warn about, since the up-to-date check alone would call an empty folder a change. One question either way, never two: with changes, "Are you sure you want to export your sound pack? Your decompiled sounds have changed since the pack was made, so the export won't include them." (adding "and it will replace the sound pack you exported before" when there is one); without, the replace question as today. Asked, recommending that.
Dev: "agreed". Settled: the warning only with loose files that differ from the pack, in one question, adding the replace when there is an earlier export.

Q3 (the entry's wording), proposed: "Added open game data folder to manage game data in the data menu, opening the game's assets folder in File Explorer, and made exporting the data config or the sound pack warn you when your decompiled files have changed since the pack was made, since the export won't include them." Asked.
Dev, rewording it: "Added open game data folder to manage game data in the data menu, opening the game's assets folder in File Explorer, and exporting the data config or the sound pack now warns you when your decompiled files have changed since the pack was made, since the export won't include them." Settled as the dev wrote it.

## The plan

Menu and messages (Claude's choice, asked as a closing question):
- "open game data folder" last in manage game data, before back, as open user data folder ends manage user data; it stays in the menu, and on failure: "Unable to open your game data folder."
- The export questions with changes: "Are you sure you want to export your data config? Your decompiled config files have changed since the pack was made, so the export won't include them." and "Are you sure you want to export your sound pack? Your decompiled sounds have changed since the pack was made, so the export won't include them."; with an earlier export too, each ends ", and it will replace the data config you exported before." or "... the sound pack you exported before." instead of the full stop. Four whole sentences for the translations; without changes, the replace questions as today.

Section 1, code: menu.nvgt's game_data_menu() gains the item and open_game_data_folder(), opening data/assets made absolute (the game folder joined to it, backslashes for Explorer) through explorer.exe as open_user_data_folder() does; export_game_data() lists the loose files (list_loose_config_files() or list_loose_sound_files()) and, when there are any and pack_up_to_date() is false, asks the changed question (with or without the replace), else the replace question as before.

Section 2, docks only ([[feedback_docks_last_section]]): the entry on top of 5.2; the readme's manage game data line and its export line; the language template.

Section 1 built (2026-12-13, the dev: "ready for section 1.", after 21af19f): menu.nvgt's "open game data folder" before back and open_game_data_folder(): the engine's cwdir() (the game folder), forward slashes to backslashes, any trailing backslash cut, then \data\assets, opened through explorer.exe as open_user_data_folder(); export_game_data() lists the loose files and, with any, asks pack_up_to_date() with the pack's list (the open sound pack, or the config pack opened), a false meaning the changed question, with or without the replace; else the replace question as before. pack_up_to_date()'s comment names the export too.

Section 1 tests (2026-12-13): Test 1 (open game data folder opening data/assets) passed, the dev testing it on their own. The dev asked how export knows to warn with no loose folder in the backups; answered: it compares the game's own decompiled folder with its own pack, never the backups.
Test 2 (a changed modes.ini, export data config asking the changed question with the replace, No saying canceled) passed.
Test 3 (after compiling, export data config asking only the replace question, then exported) passed.
Test 4 (export sound pack with unchanged loose sounds asking only the replace question, exported, menu sounds kept) passed. Section 1 passed (2026-12-13).

Section 2 built (2026-12-13, the dev: "ready for the final docks.", after f586559): the entry on top of 5.2, its 10th; readme.txt's export line (export warns when decompiled files changed since the pack, so compile first) and open game data folder (last in manage game data, data/assets, its compiled and decompiled folders); the language template. The first sync added only the item and its failure message: the four warning questions were built into a variable, which build/lang_template.py can't read, so export_game_data() now passes them straight to misc_confirm() as one nested choice, as export_user_data() does, and the second sync added all four.

Changelog entry, 5.2's 10th and last (the dev's own wording; settled):
- Added open game data folder to manage game data in the data menu, opening the game's assets folder in File Explorer, and exporting the data config or the sound pack now warns you when your decompiled files have changed since the pack was made, since the export won't include them.

Q4 (the menu place and messages above), asked as a closing question, recommending them as written.
Dev: "agreed". Settled.
