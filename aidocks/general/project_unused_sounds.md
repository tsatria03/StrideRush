---
name: project_unused_sounds
description: sounds already in sdr/sounds that no code plays yet (as of 2026-12-06), with what the dev said each is for; check here before planning bonus rounds, password doors or an obstacle-passed cue
metadata:
  type: project
---

Rescanned 2026-12-06 (after pipes, 4.0 at 11 of 20). Delete a line once its feature is built.

- main/misc/global/bonusget.ogg: plays when a bonus round starts (dev, 2026-12-06). For the todo item "mini bonus rounds where you go at top speed, and collect as many items as you can for up to 30 seconds."
- main/misc/global/bonuspass.ogg: plays when a bonus round is over (dev, 2026-12-06).
- game/equipments/items/common/small_paper/: break, get1-2, loop1-2, use; laid out like the other belt items (keys, ammo packs). For the todo item "password protected doors that you must type codes in order to pass. A slip of paper with the code is required." get (picked up), loop (on the belt) and break (run over or hit) as every belt item's; use.ogg plays when you read the paper, which gives a randomly generated 3 to 6 digit code (dev, 2026-12-06).
- main/misc/global/obspass.ogg: added as pass.ogg (2026-12-05), renamed obspass in dd237a4. Plays for passing every obstacle successfully, practice runs included (dev, 2026-12-06: "the obspass.ogg sound plays for passing every obstical successfully, including in practice runs"). The clean-pass stats in timed_pass_stats (tuning.nvgt), reached through stat_add(), are the likely hook.
