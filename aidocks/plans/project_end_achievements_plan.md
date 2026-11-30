---
name: project_end_achievements_plan
description: COMPLETE (2026-11-29, 3.2's 1st entry, both sections built together at the dev's word): achievements earned as a run ends are announced in dialogs before the results, since their sound and buffer line get cut off; approach agreed, not yet planned in full; Q&A log
metadata:
  type: project
---

# End-of-run achievements plan

The dev (2026-11-29), testing the timed balance: "Sometimes they show up as you either dies, and or in this case, reach the finish line. The sound cuts off. I feel like they should show up as dlgs if that's the case. "Achievement unlocked: Beat the Clock. Reach the finish line of a timed run on easy."" Then: "Yes. please save the achievement bug for 3.2."

## Why it happens

- earn_achievement() (achievements.nvgt) plays achlife or achsession through p and speaks the line in the achievements buffer at once.
- Some are earned only as a run ends: the timed ones in check_timed_achievements(), from count_timed_run() inside finish_run(), after silence_run(); and endless ones on steps, time running or top speed from check_achievements() in end_run_stats(), after the run loop returns (a death, a finish or a quit).
- By then the run's audio is stopping and the unlock dialogs or results menu speak over the buffer line.

## Agreed approach (dev: "Yes.")

- Once a run has started to end (a flag set in silence_run() and cleared as a run starts, or the run no longer running, which covers a quit), earn_achievement() still earns and saves at once but queues its line instead of playing and speaking it.
- play_game() shows each queued achievement first, its achlife or achsession sound then a dialog with the same line, then the unlock dialogs (show_unlocks(), difficulty.nvgt), then the results. Achievements earned mid-run stay as they are.
- 3.2's first entry, after V3.10 is tagged. Still to settle: the changelog wording and sections.

## Q&A log

Q1. The changelog wording (3.2's first, opening it): "Fixed a bug where an achievement earned as a run ended, such as reaching a timed run's finish line, was cut off, so each one now comes in a dialog before your session results." Two sections, code then docks (achievements.txt).
A1 (dev): "Yes. Is the code small? If so, I suggest doing both sections."

## Built (2026-11-29)

- run_ending (achievements.nvgt), set in silence_run() (endrun.nvgt), cleared as a run starts (game.nvgt) and after show_end_achievements(); earn_achievement() queues the line (through translate(), so the template still finds it) and its clip while run_ending or !running; play_game() calls show_end_achievements() then show_unlocks().
- A first build named a variable sound, a type name, and failed to compile ("Illegal variable name 'sound'"); renamed clip ([[project_angelscript_reserved_words]]).
- Test 1 PASSED with a temporary override letting an earned timed achievement announce again (Beat the Clock at an easy finish), since removed.
- Docks: achievements.txt; changelog opened New in 3.2, build/version.txt 3.2.
