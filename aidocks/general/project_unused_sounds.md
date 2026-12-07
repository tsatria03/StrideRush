---
name: project_unused_sounds
description: sounds already in sdr/sounds that no code plays yet (as of 2026-12-06), with what the dev said each is for; check here before planning bonus rounds, password doors or an obstacle-passed cue
metadata:
  type: project
---

Rescanned 2026-12-06 (after pipes, 4.0 at 11 of 20). Delete a line once its feature is built.

- game/equipments/items/common/small_paper/: break, get1-2, loop1-2, use; laid out like the other belt items (keys, ammo packs). For the todo item "password protected doors that you must type codes in order to pass. A slip of paper with the code is required." get (picked up), loop (on the belt) and break (run over or hit) as every belt item's; use.ogg plays when you read the paper, which gives a randomly generated 3 to 6 digit code (dev, 2026-12-06).
- game/environments/<env>/transitions/doors/general/<theme>/pad/: enter1-5, fail, success, one keypad inside each door theme (reorganized by the dev 2026-12-06 from doors/keypad/pad to pad4; the door's own clips moved to <theme>/main/). For the password doors todo item, with the small paper. The dev: enter1-5 play at random for each digit typed, 1 to 0 on the number row or the numpad; each door's pad is the one in its own theme.

Keep the keypads secret (dev, 2026-12-06: "Do not mention the pads in that last entry. I don't want players to know that yet."): no changelog entry, game document or readme mentions pads, keypads or password doors until they're built and the dev says so; customizing_sounds.txt only names a door theme's main folder.
Hidden until then (dev, 2026-12-06): learn_hidden_folders in learn_sounds_menu.nvgt skips "pad" and "small_paper", and build/lang_template.py leaves both out of the language files. Take them out of both when password doors are built.
