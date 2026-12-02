---
name: project_character_volume_plan
description: SETTLED (2026-12-01, for 3.4's 8th entry, 1 section): a game tab volume slider for the character's own sounds, the gender folder's; Q&A log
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
