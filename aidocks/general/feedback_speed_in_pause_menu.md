---
name: feedback_speed_in_pause_menu
description: test steps read the speed, steps taken, health, lives, shield, lane and heart rate from view session statuses in the pause menu, never a "speed key" or "status keys" (dev, 2026-12-11)
metadata:
  type: feedback
---

The dev, 2026-12-11: "remember that you can only check your speed and steps taken in the pause menu. You mention speed keys a lot." Then, correcting the first version of this memory: "the speed and steps are here. Session statuses menu. You can check where you stand in this run right now, from your health, lives and shield to your lane, speed and heart rate."

**Why:** in the free run memory plan's Section 1b tests ([[project_free_run_memory_plan]]), Claude told the dev to check the speed "with your speed key", and in Section 1's tests health and lives "with your status keys". The player reads these from one place: the pause menu's "view session statuses" item (pause_menu.nvgt, session_status_lines()), whose list opens "Session statuses menu. You can check where you stand in this run right now, from your health, lives and shield to your lane, speed and heart rate."

**How to apply:** when a test step ([[feedback_test_steps_one_at_a_time]]) needs the speed, steps taken, health, lives, shield, lane or heart rate, say: open the pause menu, choose view session statuses, and read it there. In a free run, the console's view current setup also gives the running speed. Never name a key for reading them, and check the code ([[project_controls_plan]]) before naming any key for reading something else.
