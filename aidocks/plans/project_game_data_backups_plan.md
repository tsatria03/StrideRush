---
name: project_game_data_backups_plan
description: COMPLETE (2026-12-13, 5.2's 9th entry, 2 sections): export and import for the data config and the sound pack in manage game data, the packs copied to and from backups/assets in the user data folder, a restart after an import; Q&A log
metadata:
  type: project
---

Status: COMPLETE (2026-12-13), 2 sections (the last docks only), 5.2's 9th entry; the 10th left free. 5.2 is the last version ([[project_final_version]]), at 9 of 10.

The dev (2026-12-13): "Rescan the following folder. "C:\Users\tonys\AppData\Roaming\tsatria03\StrideRush\backups" I had a small idea, possibly taking 1 or 2 change log entries."

## The scan (2026-12-13)

APPDATA_DIR (%APPDATA%\tsatria03\StrideRush) holds backups, lang, logs, preffs, saves and stats. Its backups folder:
- backups/preffs (debug.srf, settings.srf) and backups/saves (freerun.srf, game.srf): what manage user data's export items write (datafuncts.nvgt, user_backup_dir, mirroring user data's layout).
- backups/data, new, made by the dev by hand (11:39 to 11:40): data/assets/audio.srf (150,564,198 bytes) and data/assets/config.srf (77,378), straight in assets with no compiled folder, and data/lang/english.lng and template.lng. These are copies of the game folder's packs and language files.

The code today: manage user data has delete, export and import for the free run setup, the game save and the game settings, plus open user data folder; export copies a kind's files into backups (asking first only when replacing an earlier export), import copies them back. Manage game data has only compile and decompile for the config and the sounds. The game's own data folder sits beside the exe (data/assets/compiled, data/lang); a Program Files install can't be written to.

## Q&A log

Q1 (the idea): read as export and import items for game data, copying the game folder's packs and languages into backups/data and back, the way manage user data backs up saves and settings. Asked the dev to confirm, proposing one kind per item: the data config (config.srf), the sound pack (audio.srf) and the languages (data/lang), in manage game data.
Dev: "exactly right. export/import options in the game data menu." Settled: export and import in manage game data, one kind each: the data config, the sound pack, the languages, into backups/data and back, laid out as the dev made it (data/assets/config.srf, data/assets/audio.srf, data/lang/*.lng).

Q2 (what a config or sound export holds): the pack only, never the loose decompiled files; with no pack, export says there is none and suggests nothing more, and a player who changed loose files compiles first (the up-to-date check makes that quick to confirm). Asked, recommending packs only.
Dev: "Yes. I strictly wanted languages and packs only, not lose folders." Settled: config.srf, audio.srf and the data/lang files only; never the loose decompiled folders.

Q3 (after an import): like manage user data, export asks first only when it would replace an earlier export, and import always asks; then every game data import restarts the game, as the game save and settings imports do, since the packs and the language are read at startup and the open sound and config packs are closed first so their files can be replaced (Windows won't overwrite an open file). Asked, recommending a restart after each import.
Dev: "Agree. it would import back into the game's data folder." Settled: export asks only when replacing an earlier export, import always asks, then copies back into the game's data folder (data/assets/compiled for the packs, data/lang) and restarts the game.

Q4 (how many entries): one entry for the six items, leaving 5.2's 10th for any fix found before the release; or two, export and import apart, filling 5.2. Asked, recommending one.
Dev: "Yes." Settled: one entry, 5.2's 9th, the 10th left free.

Rescan (2026-12-13, the dev: "rescan the backups/data folder again"): the dev moved the packs into backups/data/assets/compiled (audio.srf, config.srf), so backups/data now mirrors the game folder's own paths exactly: a file's backup is "backups/" plus its path in the game folder (data/assets/compiled/audio.srf, data/assets/compiled/config.srf, data/lang/<name>.lng), as user data's backups mirror its layout. data/lang holds english.lng and template.lng; the languages kind covers every .lng there.

Q5 (the entry's wording), proposed: "Added export and import options for the data config, the sound pack and the languages to manage game data in the data menu, copying the game's packs and language files into the backups folder of your user data and back, the game restarting after an import." Asked.
Dev: "It's good. What's useful about exporting/importing languages, including the templat?" Not settled yet: the wording waits on Q6.

Q6 (keep the languages kind?): little use found. The game's data/lang only ships english.lng and template.lng, both replaced by every update; translators are told (translations.txt) to keep their files in their own lang folder, %APPDATA%\tsatria03\StrideRush\lang, which updates never touch and which wins over a shipped file of the same name, so their work is already outside the game folder; template.lng is never a choice, only a starting point, and comes fresh with each update. An import after an update would even put back an older english.lng and template.lng, missing the newer lines. Unlike them, the packs hold a player's own changes (a compiled config or sound set). Asked, recommending dropping the languages kind, leaving export and import for the data config and the sound pack, four items.
Dev: "I agree. I already did. rescan again." Settled: no languages kind; export and import for the data config and the sound pack only, four items.

Rescan (2026-12-13): backups now holds assets/audio.srf and assets/config.srf, straight in backups/assets, with no data or compiled folder, beside preffs and saves. So a pack's backup is backups/assets/<pack name>, not a mirror of its game folder path (data/assets/compiled/<pack name>).

Q7 (the entry's wording, redone without the languages), proposed: "Added export and import options for the data config and the sound pack to manage game data in the data menu, copying the game's packs into the backups folder of your user data and back, the game restarting after an import." Asked.
Dev: "yes." Settled.

## The plan

Menu (Claude's choice, asked as a closing question): manage game data's items become compile data config, compile sound pack, decompile data config, decompile sound pack, export data config, export sound pack, import data config, import sound pack, back: the new ones after the old, action first and config before sound, as the rest of the menu and manage user data name theirs.

Messages (Claude's choice, the same question), each a whole sentence per kind for the translations, through dlgmessage_return() or user_data_done() (its complete sound), the music faded through each:
- Export with no pack: "There is no config pack to export." / "There is no sound pack to export."
- Export over an earlier one: "Are you sure you want to export your data config? This will replace the data config you exported before." / the sound pack's the same.
- Export done: "Your data config has been exported." / "Your sound pack has been exported."; failed: "Could not export your data config." / "Could not export your sound pack."
- Import with nothing exported: "You haven't exported a data config yet." / "You haven't exported a sound pack yet."
- Import question: "Are you sure you want to import your data config? This will replace the game's config pack with the one you exported." / "Are you sure you want to import your sound pack? This will replace the game's sound pack with the one you exported."
- Import done: "Your data config has been imported, and the game will now restart." / the sound pack's the same; failed (such as a game in Program Files): "Could not import your data config." / "Could not import your sound pack."

Section 1, code: datafuncts.nvgt gains game_backup_dir, APPDATA_DIR + "backups/assets/", and the export and import copies for a pack (config_pack_path or sound_pack_path to backups/assets/<its name> and back), making the folders on the way; an import first closes the open pack (close_config_pack(), close_sound_pack()), and on a failed copy opens the sound pack again. menu.nvgt's game_data_menu() lists the four new items and export_game_data() and import_game_data() handle them as export_user_data() and import_user_data() do: export asks only when replacing an earlier export, import always asks, then restart_game().

Section 2, docks only ([[feedback_docks_last_section]]): the changelog entry on top of 5.2; the readme's manage game data lines; the language template refreshed for the new items and messages.

Section 1 built (2026-12-13, the dev: "ready for section 1.", after 2e05433): datafuncts.nvgt's game_backup_dir ("backups/assets/"), game_backup_path(sounds) (APPDATA_DIR + backups/assets/ + the pack's file name) and copy_game_pack(sounds, to_backup), which makes the folders on the way (make_user_folders() for the backup, make_sound_folders() for data/assets/compiled), closes the pack, copies with overwrite, then opens the sound pack again and clears the menu sounds; the export closes it too, so the copy never reads a file the game holds open. menu.nvgt: the four items after decompile sound pack, export_game_data(sounds) and import_game_data(sounds) as export_user_data() and import_user_data(), every message with the music faded, an import restarting the game. The menu's intro, first left unchanged, gained ", or export and import as packs" when the dev noticed manage user data's names its export and import ("I noticed the menu intros for the user data say stuff about export/importing, but that's missing from the game data menu"); asked whether to keep that wording, recommending it; dev: "keep it".

Section 1 passed (2026-12-13): the dev tested all four (both exports, both imports with their restarts) without the steps, "all passed".

Section 2 built (2026-12-13, the dev: "ready for docks.", after 46bc9dc): the entry on top of 5.2; readme.txt's data menu line (manage game data compiles, decompiles, exports and imports) and a new line after the sounds one on export and import (backups/assets, asking only to replace, an import restarting, packs only so compile first, a writable folder needed); the language template, english.lng synced: 21 added (the four items, the 16 messages, the new intro) and the old intro dropped.

Changelog entry, 5.2's 9th (dev: "yes."; settled):
- Added export and import options for the data config and the sound pack to manage game data in the data menu, copying the game's packs into the backups folder of your user data and back, and the game restarting after an import.
(The dev added "and" before "the game restarting" when committing it, 3b65d31.)

Q8 (the menu order and messages above), asked as a closing question, recommending them as written.
Dev: "keep them." Settled.
