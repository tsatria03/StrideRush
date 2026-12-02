---
name: project_character_volume_plan
description: COMPLETE (2026-12-01, 3.4's 8th entry, 1 section): a game tab volume slider for the character's own sounds, the gender folder's; Q&A log
metadata:
  type: project
---

# Character volume plan

The dev (2026-12-01): "I have some more game setting suggestions for the prefferences menu. There should be a volume to adjust character sounds. One global volume. These will only cover the sounds found in the gender golder." Started on dfb05c1, 3.4 at 7 of 10.

## Facts

- The gender folder (voice_folder(), player.nvgt: main/misc/player/gender/male or female, by the character gender setting) holds death, hit, land, rise and swing clips; about 28 places play them, mostly p.play_stationary(get_pack_sound(voice_folder() + "*hit*"), false), the practice death's through dlgplay().
- The Game tab's volume sliders ([[project_volume_sliders_plan]]), in order: "Game ambience volume,", "Game footsteps volume,", "Game heartbeat volume,", "Game music volume,", each 0 to 100 percent for min_volume to 0 dB, saved on save settings in settings.srf. The footsteps one (footstep_volume, surface.nvgt) is passed as the volume of play_stationary_extended().

## Q&A log

Q1 (Claude, 2026-12-01). The slider: "Game character volume," in the Game tab, second, alphabetical between ambience and footsteps, 0 to 100 percent, starting at 100 (as loud as today), saved in settings.srf (character_volume), reset with reset settings; covering every gender folder clip, death, hit, land, rise and swing, wherever they play, the practice death's too. Changelog, 3.4's 8th: "Added a game character volume slider to the game tab of the settings menu, for your character's own sounds, such as jumping, landing, swinging, getting hit and dying." Recommended: as described.
A1 (dev): "Yes. that works. I don't think this needs a second section since the change logwill cover it."

## Section (PLAN SETTLED 2026-12-01)

1. The slider, every gender folder clip played at character_volume, and the docks: the settings docs' game tab line and 3.4's 8th entry as worded in Q1.

## Build log

Section 1 BUILT (2026-12-01, on 523f891): player.nvgt's character_volume (dB, 0 full) and play_voice(clip), playing the gender folder's clip through p.play_stationary_extended() at it; all 24 p.play_stationary(get_pack_sound(voice_folder() + "*clip*"), false) calls (hits in every obstacle, steps.nvgt's stumble and trip, the rise, the land, the swing, the deaths in endrun.nvgt and floor_breaker.nvgt) now play_voice(); the practice death's two dlgplay() deaths pass character_volume through dlgplay()'s new start_volume (dlgplayer.nvgt). Settings (settings_menu.nvgt): "Game character volume," second in the Game tab, new_char_vol carried across rebuilds, reset re-read, apply_volume_settings() gained it, reset_settings() sets 0; savefuncts.nvgt reads and writes character_volume. Docks: the readme's Game tab line (your character's own sounds, jumps, landings, swings, hits and deaths) and the 100 percent defaults; 3.4's 8th entry, 3.4 at 8 of 10.
- The dev tested it: "the volume test passed." PLAN COMPLETE (2026-12-01).
- After the commits (e4384d8, 1ac38c0), the dev: "take out the, game, prefix from the volume lables." The Game tab's sliders are "Ambience volume,", "Character volume,", "Footsteps volume,", "Heartbeat volume," and "Music volume," (the Sound tab's menu music and master game volume unchanged); the 8th entry now says "a character volume slider"; the language files follow.
- Asked whether the changelog should note the rename, the dev: "add a seprat entry, but first, make the menu music volume reset to 100percent if there's no save or if the settings are reset, then merge the second entry with the menu music." menu_music_start_volume (tuning.nvgt) and form_menu.nvgt's starting menumusvolume are 0 dB, 100 percent, for a missing settings file and reset settings; the readme's defaults line moves the menu music to the 100 percent group; 3.4's 9th entry: "Made it so the game tab's volume sliders in the settings menu no longer start with game, such as music volume, while the menu music now starts at full volume, 100 percent, when you first play or reset your settings." 3.4 at 9 of 10.
