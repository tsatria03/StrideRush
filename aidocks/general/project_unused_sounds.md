---
name: project_unused_sounds
description: sounds already in sdr/sounds that no code plays yet (as of 2026-12-06), with what the dev said each is for; check here before planning bonus rounds, password doors or an obstacle-passed cue
metadata:
  type: project
---

Rescanned 2026-12-06. Delete a line once its feature is built. None left: every sound in sdr/sounds is played.

Built in 4.1's code locked doors ([[project_passcode_doors_plan]]): the small paper (game/equipments/items/common/small_paper: break, get1-2, loop1-2, use1-2, the dev having split use.ogg) by game/paper.nvgt, and each door theme's pad (transitions/doors/general/<theme>/pad: enter1-5, fail, success) by the keypad in game/door.nvgt.

The secrecy is lifted (section 7, 2026-12-06): learn_hidden_folders is gone from learn_sounds_menu.nvgt and build/lang_template.py no longer leaves out "pad" and "small_paper", so both show in learn sounds and the language files, and the game documents describe code locked doors, small papers and the keypad (customizing_sounds names the pad folder).
