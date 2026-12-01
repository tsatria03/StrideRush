---
name: feedback_call_them_debug_options
description: The source-only speed, spawn and run-ending menus are called the "debug options", not testing menus
metadata:
  type: feedback
---

The source-only menus shown before a run (speed, spawn, and "end the run when out of lives?"; SCRIPT_COMPILED hides them in releases) are called the debug options (dev, 2026-11-03: "the debug options, which by the way is what we should call it to make it clearer"). Older memories and plans call them the "testing menus" or "testing spawn menu"; that means the same thing.

**Why:** "testing" was easy to confuse with the dev's test steps for each build section, and with features that also exist in releases (such as the play-again prompt).

**How to apply:** say "debug options" in chat, test steps, code comments, menu intro text and new memories. Related: [[project_menus_plan]], [[feedback_test_steps_one_at_a_time]].

NEVER IN THE LANGUAGE FILES (dev, 2026-11-30, after the debug speed keys' lines reached template.lng: "debug stuff is never supposed to go there."): build/lang_template.py leaves out only the function body right after a comment starting "DEBUG OPTION". So every function holding debug text gets its own "/* DEBUG OPTION: ... */" comment directly above it, wherever it lives (menu.nvgt's debug menus, game.nvgt's debug_speed_keys()), and after building, check template.lng and english.lng gained no debug lines.
