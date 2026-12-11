---
name: feedback_docks_last_section
description: every multi-section plan ends with a docks-only section (changelog entries, game documents, game_values, language template); the code sections before it touch no docks (dev, 2026-12-11)
metadata:
  type: feedback
---

The dev, 2026-12-11, on the gun helper plan ([[project_gun_helper_plan]]): "Remember to always save the last section for dock changes."

**Why:** docks written after every code section is tested never need rewriting when a test changes how something works, and the language template (build/lang_template.py) is refreshed once, catching every new sentence together.

**How to apply:** when laying out a plan's sections ([[feedback_describe_dont_show_code]]), make the last one docks only: the changelog entries in build order ([[feedback_changelog_rules]]), the game documents in sdr/docks/lang/english/game/, game_values.txt, then the language template refresh. The code sections before it list no docks. A one-section change still gets its docks after its test, as its own step.
