---
name: project_todo_findings
description: What the code does today for each of the five open todo items (added 2026-12-07), and the two key and door bugs the dev confirmed (2026-12-08); read before planning any of them, no plan exists yet
metadata:
  type: project
---

The dev asked Claude to look at each todo item in the code (2026-12-08), then said "Do not plan anything yet." These are the findings. No plan is started; wait for the dev's go-ahead.

1. Hide locked menu items (a settings option). DONE in 4.3 by [[project_hide_locked_items_plan]] (off by default). Locked items show in menu.nvgt's mode menu (endless, timed, free), steps menu (rhythmic), hardcore choice, difficulty menu and practice menu, each reading "Unlocked ..." and explaining why in a dialog that keeps focus on it; the achievements menu shows "name, locked". Open points: the intro counts ("3 of 5 unlocked"), whether achievements are covered. The checkbox fits the Menu tab (settings_menu.nvgt) beside the show clear, copy and export options.

2. Keys after every door has opened. DONE in 4.3 by [[project_key_door_fixes_plan]] (also found: a door lost at an environment switch, and spare keys in item pairs). CONFIRMED BUGS (dev, 2026-12-08: "Those are the exact bugs I found too. All the abuv."):
- Environment mismatch: key_due() (spawner.nvgt) checks only door_items_available(), never the current environment, while a door spawns only where doors_available() (door.nvgt) finds the current environment's door sounds. In an environment without doors (uncharted, 2026-11-19 to 2026-11-29, had none) keys kept coming, the doors piled up at their marks and came in a burst back in default. Latent now (default is the only environment); bonus_doors_done() (bonus.nvgt) also counts a doorless environment as "no doors left".
- Bonus round: bonus_clear_belt() (bonus.nvgt) resets next_key_door to next_door_mark whenever it's behind, even when the key for that door was already picked up, so a duplicate key comes. It also empties the lock queues through clear_run_objects().
- Papers for code locked doors share the queue, so both bugs cover them. Key and door marks have always used the same top speed (min_step_time, then run_top_step_time together on 2026-11-09).

3. Bonus round items by kind. DONE in 4.3 by [[project_bonus_items_plan]] (all six kinds get single rounds). bonus_item_kinds() picks each item's kind at random from six (ammo, gold, shields, capsules, potions, teleporters; keys and gliders left out; hardcore drops survival items), so every round is already "all". The todo names four kinds; potions and teleporters would come only in "all".

4. Practice hints after a demo. DONE in 4.3 by [[project_practice_after_demo_plan]]. Deliberate today: practice_demo_quiet() (practice_demo.nvgt) turns hints off after a demo except in mixed obstacles; the rhythmic lesson has its own quiet check in steps.nvgt. Hint counts don't advance during a demo, so your turn would start fresh.

5. Rising pass pitch in practice. DONE in 4.3 by [[project_practice_after_demo_plan]]. Deliberate today: pass_pitch() (stats.nvgt) returns 100 in practice "so you learn its normal sound" ([[project_obstacle_pass_plan]]). Open point: whether a demo's passes build the climb.

Related: [[project_suggestions]], [[project_bonus_rounds_plan]], [[project_practice_demo_plan]].
