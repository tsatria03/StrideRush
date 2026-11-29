---
name: project_unlock_announcements_plan
description: COMPLETE (2026-11-29, 3.1's 9th entry, 2 sections): announcing difficulty and mode unlocks earned in endless and timed runs, as practice already announces its unlocks; Q&A log
metadata:
  type: project
---

# Unlock announcements plan

The dev (2026-11-29): "You know how if a mode and or an obstical is unlocked, it announces it? I wish it did that when playing endless/timed runs for difficulties and game mode unlocks, if possible. Let me know how it work."

## Facts

- Practice announces at the pass that unlocks (practice_pass(), practice.nvgt): pracunlock (main/misc/global) and "Obstacle unlocked: Spikes are now available for practice." in the misc buffer, and for hazards first "Mode unlocked: Endless run is now available to play."
- Endless unlocks: count_difficulty_run() (difficulty.nvgt) adds one to difficulty_runs[level] at finish_run(), only on a death after a real door (run_door_passed); a quit or restart never counts. difficulty_unlock_runs 5 on a level opens the next level (medium to chaos); 5 easy opens timed runs (timed_mode_unlocked()); 5 hard opens free runs (free_mode_unlocked()).
- Timed unlocks: count_timed_run() (timerun.nvgt) adds one to timed_level_runs[level] at finish_run(), however the run ended but a quit or restart; timed_unlock_runs 3 opens the next timed level.
- So every one of these is earned at the run's end, after the death or finish, not mid-run as practice's are.

## Q&A log

Q1. How is it announced: after the run ends, before the results, pracunlock and a dialog per unlock ("Difficulty unlocked: Medium is now available to play.", "Mode unlocked: Timed run is now available to play."), recommended; or a buffer line like practice's?
A1 (dev): "I think I like the 2 dlg lines much better, but where would they go? Also do not play the pracunlock sound. THat's for practice only. I noticed the game mode unlocks also played that sound, unless it doesn't." Dialogs, one per unlock, no pracunlock. Placement explained (Q2). Practice's "Mode unlocked: Endless run" does play pracunlock, but it's earned in a practice run.

Q2. Where: after the death or finish sounds have played out, before the results menu (or the menu after it when the results are turned off), one dialog per unlock?
A2 (dev): "Yes that works."

Q3. The lines and the changelog: "Difficulty unlocked: Medium is now available to play." (endless, medium to chaos); "Timed difficulty unlocked: Medium is now available for timed runs."; "Mode unlocked: Timed run is now available to play." (5 easy); "Mode unlocked: Free run is now available to play." (5 hard); a difficulty before a mode. Changelog: "Added a message at the end of an endless or timed run that unlocks a difficulty or a mode, such as "Difficulty unlocked: Medium is now available to play.", before the session results." Two sections.
A3 (dev): "yes"

Change (dev, after settling): "I renamed the pracunlock sound to unloc.ogg. This sound will play for all game/mode unlocks, including practice." The file is main/misc/global/unlock.ogg. So every unlock plays it: practice's two lines (repointed from *pracunlock*) and each new dialog, the sound starting as its dialog opens. This replaces A1's "no pracunlock".

## Settled design

- count_difficulty_run() and count_timed_run() note each level or mode that their count has just opened (checked before and after the count), in a pending list, difficulty first.
- play_game() (menu.nvgt) shows each pending line in a dialog (dlgmessage_return(), Enter to close), after the death or finish sounds and before after_death_menu(), then clears the list, each with main/misc/global/unlock.ogg.
- Endless: difficulty_runs reaching difficulty_unlock_runs on a level opens the next (medium to chaos); easy opens timed runs; hard opens free runs. Timed: timed_level_runs reaching timed_unlock_runs opens the next timed level.

## Sections (PLAN SETTLED 2026-11-29)

1. Code: the pending unlock lines in difficulty.nvgt and timerun.nvgt, the dialogs with unlock.ogg in play_game(), practice's two lines repointed to *unlock*, template.lng.
   BUILT and tested 2026-11-29 (all 3 passed, with temporary overrides making every counted run announce, since removed: easy endless gave medium then timed runs; hard gave insane then free runs; an easy timed run that died gave timed medium, and a quit gave nothing). The dev's save has nearly everything unlocked, hence the overrides. The dev noted they never reach a timed run's finish line even unhit: a possible balance question for later.
2. WRITTEN 2026-11-29 (no tests for docks); PLAN COMPLETE. Also fixed difficulty.txt's stale "after completing" example. Docks: difficulty.txt, timed_runs.txt and free_runs.txt, then the changelog entry (3.1's 9th of 10).
