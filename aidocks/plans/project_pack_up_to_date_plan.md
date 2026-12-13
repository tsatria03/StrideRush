---
name: project_pack_up_to_date_plan
description: COMPLETE (2026-12-13, 5.2's 8th entry, 2 sections): compile sound pack and compile data config telling you when a pack is already up to date instead of compiling again, the dev's suggestion during the assets folder plan's tests; Q&A log
metadata:
  type: project
---

Status: COMPLETE (2026-12-13), 2 sections (the last docks only), 5.2's 8th entry. 5.2 is the last version ([[project_final_version]]), at 8 of 10.

Suggestion, to plan after Section 1's tests (dev, 2026-12-13): "If a compiled pack already exists for audio and config, then it should tell you instead of trying to re-compile again. I don't remember if simple fighter had something like this somewhere." SimpleFighter (packfuncts.nvgt) only asks "This sound pack already exists. Do you want to overwrite it?" with yes and no, which this game's compile question already covers ("This will replace the sound pack..."). The likely shape: tools.py's stale_loose_files() idea in the game, so a compile with a pack there and no loose file newer than it says the pack is already up to date and stops.
The dev also pointed at their Rhythm Rage port ([[reference_rhythmrage_port_readonly]]): its compile lists only source folders with no pack yet and says "There are no more packs to compile!" when none are left, an existence check with no dates, which here would stop a recompile after editing decompiled files.
The dev then recalled the downloaders: SimpleFighter's map downloader (map_server.nvgt download_map()) skips any map already in data/builder/maps/compiled and, with none left, says "You already have every map that's available to download."; the Rhythm Rage port's pack downloader likewise offers only packs you don't have by name. Both existence checks, the "already have it" message being the part to borrow.

The code today (after the assets folder plan's Section 1): menu.nvgt's compile_data_config() and compile_sounds() list the loose files, say so if there are none, ask "Are you sure ... This will replace the config pack / sound pack with the N files ...", then rebuild the pack from scratch. The release tool's build/tools.py stale_loose_files() already compares each loose file's modified time with the pack's, for its own warning.

## Q&A log

Q1 (what up to date means): the pack is there, it holds exactly the loose files' names (none added or removed since), and no loose file was changed after the pack was made (its modified time, as tools.py's stale_loose_files()); then compiling says the pack is already up to date and stops, with no question. Anything else compiles as today. Asked, recommending that.
Dev: "Yes, same for the data config". Settled: both compile sound pack and compile data config, the same three checks.

Q2 (decompiling too): decompile sound pack and decompile data config saying the loose files are already up to date when every file in the pack is already there loose and none of them is older than the pack, so decompiling would write nothing new, as the Rhythm Rage port's has_packs_to_decompile() hides its decompile; anything else asks and decompiles as today. Or compiling only. Asked, recommending compiling only: decompiling over edited loose files is how a player gets the pack's own files back, and an edited file is newer than the pack, so the check would block that restore; telling a same file from an edited one would mean reading both, about 150 MB for the sounds.
Dev: "agreed." Settled: compiling only; decompiling stays as it is.

Engine note: the legacy fork has file_get_date_modified() (its name is in C:\nvgt\nvgt.exe), the game's side of tools.py's os.path.getmtime(). A known limit: decompiling writes every loose file new, so a compile straight after one finds them all newer and compiles once more.

Q3 (a changelog entry): one entry, 5.2's 8th after the assets folder's 7th, covering both compile items; or none. Asked, recommending one entry.
Dev: "yes." Settled: one entry, 5.2's 8th.

Q4 (the entry's wording), proposed: "Made it so compile sound pack and compile data config, in manage game data in the data menu, now tell you when the pack is already up to date, with nothing added, removed or changed since it was made, instead of compiling it again." Asked.
Dev: "that works." Settled.

## The plan

Messages (Claude's choice, asked as a closing question): "The sound pack is already up to date." and "The config pack is already up to date.", through dlgmessage_return() like the other compile messages, which already call them the sound pack and the config pack.

Section 1, code: datafuncts.nvgt gains a check taking the loose names, the pack's own list of names, the loose folder and the pack path: up to date when the pack file exists, the two name lists match exactly (sorted, so order doesn't matter), and no loose file's file_get_date_modified() is later than the pack's. compile_sounds() and compile_data_config() in menu.nvgt run it after their "no files to compile" check and before the "Are you sure" question; up to date says its message and returns, the music never fading. The sound pack's names come from the open pack (sound_pack.list_files()), the config pack's from opening it (config_pack.list_files()).

Section 2, docks only ([[feedback_docks_last_section]]): the changelog entry on top of 5.2; the readme's manage game data lines on compiling; the language template refreshed for the two messages.

Section 1 built (2026-12-13, the dev: "ready.", after 300b6cb): datafuncts.nvgt's pack_up_to_date(loose names, pack names, loose folder, pack path): false with no pack list or no pack file, or a different count; then every loose name must be in the pack (a dictionary of its names) and none modified after it (file_get_date_modified() gives a timestamp, compared with its opCmp; it throws on a missing file, and every name checked was just listed from disk). compile_data_config() takes the names from config_pack.list_files() after open_config_pack(), compile_sounds() from sound_pack.list_files() while it is open; each says its message and returns before the question.

Changelog entry, 5.2's 8th (dev: "that works."; settled):
- Made it so compile sound pack and compile data config, in manage game data in the data menu, now tell you when the pack is already up to date, with nothing added, removed or changed since it was made, instead of compiling it again.

Q5 (the messages), asked as a closing question, recommending "The sound pack is already up to date." and "The config pack is already up to date."
Dev: "keep them." Settled.

Music (dev, 2026-12-13, before Section 1's tests: "Please make the menu music fade durring the compile/decompile steps. For example, after the user answers yes on the questions, and when it says it's already up to date."): all four items already faded the music after Yes, through their work and result (m.fade_music() after misc_confirm(), m.play_music() after the message), so that stays; the two up-to-date messages now fade it too and start it again after. Asked whether the "no files to compile" and "no pack to decompile" messages should fade as well, recommending yes.
Dev: "Yes." Built: the four nothing-to-do messages (no config files or sounds to compile, no config or sound pack to decompile) fade the music and start it again after, like the rest.
Section 1 passed (2026-12-13): the dev tested all four steps without them, "all passed" (both up-to-date messages with the music faded, a changed modes.ini compiling, then up to date again).
Section 2 built (2026-12-13, the dev: "Commited. ready for docks.", after 23147df): the entry on top of 5.2; readme.txt's compile data config line (an up-to-date pack is said so instead) and its sound line (compile sound pack packs them back, or says the pack is already up to date); the language template, english.lng synced with the two messages added.
