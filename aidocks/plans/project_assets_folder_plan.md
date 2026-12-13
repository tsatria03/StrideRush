---
name: project_assets_folder_plan
description: COMPLETE (2026-12-13, 5.2's 7th entry, 3 sections): the dev's reorg moving the loose sounds and config into sdr/data/assets/decompiled (audio and config) with one sdr/data/assets/compiled folder, and the code, build, docks and memory repointed to it; Q&A log
metadata:
  type: project
---

Status: COMPLETE (2026-12-13), 3 sections (the last docks only), 5.2's 7th entry. 5.2 is the last version ([[project_final_version]]), at 7 of 10.

The dev (2026-12-13): "Please rescan my data folder. I did a huge reorg that will need path repointing in the code."

## The reorg, as scanned (2026-12-13)

- sdr/sounds/ is gone. Its 1,174 loose sounds moved, unchanged, from sdr/sounds/decompiled/<path> to sdr/data/assets/decompiled/audio/<path> (game/ and main/ inside, as before). The file lists match one for one.
- The 4 config files moved from sdr/data/config/decompiled/<path> to sdr/data/assets/decompiled/config/<path> (game/achievements.ini, game/modes.ini, main/joystick.ini, main/keyboard.ini).
- sdr/data/assets/compiled/ is new and empty: the old packs (sounds/compiled/sounds.srf, data/config/compiled/config.srf) were gitignored and aren't there.
- sdr/data/lang/ is unchanged. sdr/ now holds data, docks, lib and sdr.py.
- Git shows 1,178 deletions and the new sdr/data/assets/ folder untracked; nothing committed.

## What points at the old paths

- Code: soundfuncts.nvgt (sound_loose_dir, sound_pack_path, comments); datafuncts.nvgt (config_loose_dir, config_pack_path, directory_create of both compiled folders, comments); modes.nvgt (modes_path); achievements.nvgt (achievements_path); contfuncts.nvgt (keyboard_ini_path); joystick.nvgt (joystick_ini_path); comments in sdr.nvgt, menu.nvgt, buffer.nvgt, dec.nvgt, environments.nvgt and tuning.nvgt.
- Build: tools.py (ASSET_FOLDERS still lists sounds; CONFIG_LOOSE, CONFIG_PACK, SOUNDS_LOOSE, SOUNDS_PACK; the PACKS names; the copy skipping sounds/decompiled; the bundle dropping data/config/decompiled); lang_template.py (SOUNDS_DIR); .gitignore (/sdr/data/config/compiled/, /sdr/sounds/compiled/); sdr.py's comment.
- Docks: readme.txt (the data folder and manage game data lines), customizing_sounds.txt, environments.txt, achievements.txt, game_values.txt, keyboard_and_joystick.txt. The old changelog line naming data/config/game is history and stays.
- CLAUDE.md (layout, the cwd trick, the sound rule, the rescan rule) and aidocks memories (sound layout, sound pack plan, config pack plan, build pipeline).

## Q&A log

Q1 (the compiled folder): keep two packs, config.srf and sounds.srf, side by side in sdr/data/assets/compiled, or merge them into one pack. Asked, recommending two packs.
Dev: "the compiled folders will hold audio.srf and config.srf. I mean the folders that are found in each category." Settled: two packs in sdr/data/assets/compiled, audio.srf packing decompiled/audio (the sound pack, renamed from sounds.srf) and config.srf packing decompiled/config; each pack's names stay relative to its own folder.

Q2 (the menu items' names): manage game data's compile sound pack and decompile sound pack keep their names, only the file becoming audio.srf, or become compile audio pack and decompile audio pack. Asked, recommending they keep their names.
Dev: "Yes. sound pack means the same thing." Settled: compile sound pack and decompile sound pack keep their names; only the file is audio.srf.

Q3 (a changelog entry): 5.1 players who decompiled their config have it in data/config/decompiled, which 5.2 would no longer read, so their edits would quietly stop working; the sound pack itself is new in 5.2, so its move needs no entry. One new entry, 5.2's 7th, saying the config and sounds now sit in the data folder's assets folder and an older decompiled config must be moved or decompiled again; or no entry, keeping the slot. Asked, recommending one entry.
Dev: "Yes. a new entry is highly recommended." Settled: one new entry, 5.2's 7th.

Q4 (the entry's wording), proposed: "Made it so the game's config and sounds now live together in the assets folder inside the data folder, loose in data/assets/decompiled and packed in data/assets/compiled, so if you decompiled your config before, move your files from data/config/decompiled into data/assets/decompiled/config to keep your changes." Asked. Dev: "yes." Settled.

## The plan

The player-facing messages name the folders in words ("the decompiled sounds folder", "the config pack"), so no message or language line changes. The installer and the other build files name no asset path.

Section 1, code: soundfuncts.nvgt's sound_loose_dir becomes data/assets/decompiled/audio/ and sound_pack_path data/assets/compiled/audio.srf; datafuncts.nvgt's config_loose_dir becomes data/assets/decompiled/config/ and config_pack_path data/assets/compiled/config.srf, both packs' directory_create() making data/assets/compiled; modes_path, achievements_path, keyboard_ini_path and joystick_ini_path move to data/assets/decompiled/config/...; the comments naming the old paths (sdr.nvgt, menu.nvgt, buffer.nvgt, dec.nvgt, environments.nvgt, tuning.nvgt, soundfuncts.nvgt, datafuncts.nvgt) updated.

Section 2, build and memory: tools.py's ASSET_FOLDERS drops sounds; CONFIG_LOOSE, CONFIG_PACK, SOUNDS_LOOSE and SOUNDS_PACK point into sdr/data/assets, the sound pack audio.srf; PACKS shows data/assets/compiled/config.srf and data/assets/compiled/audio.srf; the data folder's copy leaves out data/assets/decompiled entirely, both loose folders, replacing the sounds skip and the bundle's removal of data/config/decompiled; lang_template.py's SOUNDS_DIR becomes sdr/data/assets/decompiled/audio/game; .gitignore's two pack lines become /sdr/data/assets/compiled/; sdr.py's comment; CLAUDE.md (layout, cwd trick, the sound rule, the rescan rule) and the memories (sound layout, sound pack plan, config pack plan, build pipeline).

Section 3, docks only ([[feedback_docks_last_section]]): the changelog entry on top of 5.2; the paths in readme.txt, customizing_sounds.txt, environments.txt, achievements.txt, game_values.txt and keyboard_and_joystick.txt.

Section 1 built (2026-12-13, the dev: "Commited. ready for section 1.", after the sound move 333fbd3 and the config move and plan f705e87): the six path constants and the comments in 12 files; both compile paths make data/assets/compiled; decompile_config_pack() now makes every missing folder through make_sound_folders(), since a release has no data/assets/decompiled and the old one-level directory_create() could need three levels. Asked whether to keep that addition, recommending it; dev: "Keep it."
Section 1 tests (2026-12-13): Test 1 (menu music and sounds from the loose audio folder) passed.
The dev's suggestion during the tests, a compile saying a pack is already up to date, is its own plan at the dev's word ("that should be a seprat plan"): [[project_pack_up_to_date_plan]].
Test 2 (a debug run's sounds and bound keys, the config from the new folder) passed.
Test 3 (compile sound pack making data/assets/compiled/audio.srf) passed.
Test 4 (compile data config making config.srf beside it, bindings still working) passed. Section 1 passed (2026-12-13).
.gitignore moved into Section 1 (2026-12-13, dev: "modify the git ignore file"), since the new packs showed untracked: its two old pack lines and their comments became one, /sdr/data/assets/compiled/. Section 2 no longer touches it.

Section 2 built (2026-12-13, the dev: "ready for section 2o f the first plan.", after the plans' commit 5fe0b63): tools.py's ASSET_FOLDERS is data, docks and lib; PACKS_LOOSE (data/assets/decompiled) with CONFIG_LOOSE and SOUNDS_LOOSE inside it; CONFIG_PACK and SOUNDS_PACK (audio.srf) in data/assets/compiled; PACKS shows the new names; skip_loose_assets() leaves only data/assets/decompiled out of the data copy, replacing the sounds skip and the bundle's removal of the loose config. lang_template.py's SOUNDS_DIR and, found while building, its ACHIEVEMENTS_INI, which the scan had missed; a run of it changed nothing (0 added, 0 dropped), so both paths read. sdr.py's comment; CLAUDE.md (9,277 characters); notes in the sound layout, build pipeline, code map, sounds before features and config pack reminders memories, a paths-moved line at the end of the sound pack and config pack plans, and three index lines. Older plans keep their old paths as history.
Section 2 passed (2026-12-13): the dev built a release with it (11:14, after the 11:10 tools.py edit) and pointed at the portable copy's sdr folder: data/assets/compiled holds audio.srf (150,564,198 bytes) and config.srf, data/lang its two files, no data/assets/decompiled, no sounds folder, beside docks, lib and sdr.exe.

Section 3 built (2026-12-13, the dev: "ready.", after 2efbc71 and 66ff198): the entry on top of 5.2; readme.txt (the data folder line now saying the config files and sounds are in its assets folder, config.srf's and audio.srf's paths, the loose config path, the sounds line's folders as "its main folder" and "its game folder"); customizing_sounds.txt (the opening line, the heading "The sounds folder." now "The sound folders.", every path, the two parts line shortened the same way); the paths in environments.txt, achievements.txt, game_values.txt and keyboard_and_joystick.txt. No language file changes.

Changelog entry, 5.2's 7th (dev: "yes"; settled):
- Made it so the game's config and sounds now live together in the assets folder inside the data folder, loose in data/assets/decompiled and packed in data/assets/compiled, so if you decompiled your config before, move your files from data/config/decompiled into data/assets/decompiled/config to keep your changes.
