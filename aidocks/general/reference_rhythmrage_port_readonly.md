---
name: reference_rhythmrage_port_readonly
description: The dev's NVGT port of Rhythm Rage at ports/RhythmRage-NVGT, read only; on the miniaudio NVGT engine, not the legacy fork; not the dev's own game (ported with permission), so never named in committed files
metadata:
  type: reference
---

C:\Users\tonys\OneDrive\Documents\github\tsatria03\ports\RhythmRage-NVGT is the dev's port of Rhythm Rage to NVGT (dev, 2026-12-13): "this one uses the mini audio nvgt engine, but you can still use it as refference. The game is not mine, but I was allowed to port it to nvgt."

- Read only, like the other reference repos ([[reference_simplefighter_readonly]]).
- Its engine is upstream NVGT with miniaudio, not this game's legacy BASS fork ([[project_engine_pinned_nvgt]]), so check any sound or pack call against C:\nvgt before borrowing it.
- It isn't the dev's own game, so never name it in code, data, build files or docks ([[feedback_no_game_names_in_code]], [[feedback_dont_name_others_games]]); provenance goes only in aidocks.
- Useful so far: src/includes/game.nvgt's pack compile and decompile (has_packs_to_compile(), compilepacks()), which list only source folders with no pack yet and say "There are no more packs to compile!" when none are left, checking existence only, not dates.
