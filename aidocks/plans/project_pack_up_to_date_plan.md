---
name: project_pack_up_to_date_plan
description: PLANNING (2026-12-13): compile sound pack and compile data config telling you when a pack is already up to date instead of compiling again, the dev's suggestion during the assets folder plan's tests; Q&A log
metadata:
  type: project
---

Status: PLANNING (2026-12-13). Separate from [[project_assets_folder_plan]] at the dev's word: "For the extra pack checks, that should be a seprat plan." 5.2 is the last version ([[project_final_version]]), at 7 of 10 once the assets folder entry is in.

Suggestion, to plan after Section 1's tests (dev, 2026-12-13): "If a compiled pack already exists for audio and config, then it should tell you instead of trying to re-compile again. I don't remember if simple fighter had something like this somewhere." SimpleFighter (packfuncts.nvgt) only asks "This sound pack already exists. Do you want to overwrite it?" with yes and no, which this game's compile question already covers ("This will replace the sound pack..."). The likely shape: tools.py's stale_loose_files() idea in the game, so a compile with a pack there and no loose file newer than it says the pack is already up to date and stops.
The dev also pointed at their Rhythm Rage port ([[reference_rhythmrage_port_readonly]]): its compile lists only source folders with no pack yet and says "There are no more packs to compile!" when none are left, an existence check with no dates, which here would stop a recompile after editing decompiled files.
The dev then recalled the downloaders: SimpleFighter's map downloader (map_server.nvgt download_map()) skips any map already in data/builder/maps/compiled and, with none left, says "You already have every map that's available to download."; the Rhythm Rage port's pack downloader likewise offers only packs you don't have by name. Both existence checks, the "already have it" message being the part to borrow.

The code today (after the assets folder plan's Section 1): menu.nvgt's compile_data_config() and compile_sounds() list the loose files, say so if there are none, ask "Are you sure ... This will replace the config pack / sound pack with the N files ...", then rebuild the pack from scratch. The release tool's build/tools.py stale_loose_files() already compares each loose file's modified time with the pack's, for its own warning.

## Q&A log
