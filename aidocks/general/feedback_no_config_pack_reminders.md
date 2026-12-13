---
name: feedback_no_config_pack_reminders
description: never remind the dev to compile or pack the data config after changing modes.ini, keyboard.ini or joystick.ini; the release tool already tells them (dev, 2026-12-12)
metadata:
  type: feedback
---

The dev, 2026-12-12: "Please do not keep reminding me to pack the data config. The releaser already tells me to do that."

**Why:** after the minigame level gold plan and the info_lives_level rename ([[project_mini_level_gold_plan]]), Claude ended several reports with "remember to compile the data config from manage game data before your next release build". The release pipeline ([[project_build_pipeline]]) already prompts for it, so the reminder was noise.

**How to apply:** when a change touches data/assets/decompiled/config (data/config/decompiled until 2026-12-13; modes.ini, keyboard.ini, joystick.ini, achievements.ini), say what changed and nothing about compiling or packing it. Explaining how the loose file and the pack relate is fine only when the dev asks, or when it explains a test result.
