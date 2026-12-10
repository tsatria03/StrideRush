---
name: project_angelscript_name_clash
description: In AngelScript a global variable and a global function can't share a name; a tuning value and the function that computes from it need different names (hit twice in the mini run builds)
metadata:
  type: project
---

Compiling stops with "Name conflict. '<name>' is a global function." when a global variable (such as a tuning.nvgt value) and a global function share a name. It happened three times while building mini runs (2026-12-09): mini_game_armed (a list and its function), mini_double_percent (a [mini_runs] value and the function giving each level's share, renamed mini_double_chance()), swift_locksmith_digit_time (a [swift_locksmith] value and the function giving each level's digit time, renamed swift_locksmith_digit_ms()).

**Why:** globals and functions share one namespace; each mistake cost the dev a failed launch.

**How to apply:** before adding a function that computes from a tuning value, give it a different name from the value (a _chance, _ms or verb form), and grep src for the name first. Related: [[project_angelscript_reserved_words]].
