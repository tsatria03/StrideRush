---
name: project_practice_after_demo_plan
description: COMPLETE (2026-12-08, 4.3's 5th and 6th entries, 3 sections): two practice todo items, practice hints coming back once a demo hands over, and the pass sound rising in pitch in practice runs; 1 per build section plus docks; Q&A log
metadata:
  type: project
---

# Practice after demo plan

The todo items: "Make practice hints come back in practice demos once it's your turn to play." and "Make the pass sound rise in pitch in practice runs too, as you keep getting past obstacles." The dev (2026-12-08): "Let's do the 2 practice items, but 1 per build section." Findings in [[project_todo_findings]] items 4 and 5. Both reverse earlier choices: [[project_practice_demo_plan]] (no hints after a demo, but mixed obstacles) and [[project_obstacle_pass_plan]] (the pass sound flat in practice, "so you learn its normal sound").

## The code today

- Hints: practice_demo_quiet() (practice_demo.nvgt) is true during a demo and, once it's been seen (practice_demo_seen), for the rest of the run, except mixed obstacles; practice_hints_on() (freerun.nvgt) returns false while it's true. The rhythmic steps choice's walking lesson has its own checks in steps.nvgt: rhythm_hint() uses practice_demo_quiet(), and rhythm_lesson_step() stops its every-5-steps encouragement and its closing line once practice_demo_seen. practice_hint() returns early during a demo, so no hint counts advance there.
- Pitch: pass_pitch() (stats.nvgt) returns 100 in any practice run. The climb (pass_streak_start) starts at the first pass, resets each run in reset_spawner(), and drops hit_pitch_drop cents on any blow or practice death (drop_pass_pitch()). A demo is the autopilot at none, so it never drops.

## Sections (proposed)

Section 1, hints after a demo: once a demo hands over ("Your turn."), the run's practice hints start as in a run without a demo, the rhythmic lesson's hints and encouragement too. Files: practice_demo.nvgt, steps.nvgt.

Section 2, the pass pitch in practice: pass_pitch() climbs in practice runs as in every other run. Files: stats.nvgt (and practice_demo.nvgt for the handover).

Section 3, docks: the changelog entries, the practice documents, and both todo items moved to finished.

## Q&A log

Q1 (Claude, 2026-12-08): the rhythmic steps choice's walking lesson has six stepping hints and a word of encouragement every 5 good steps up to the closing line at 50, both off after a demo today (steps.nvgt). Both come back (recommended), or only the hints? A1 (dev): "both comes back." So Section 1 lifts all three demo checks (practice_hints_on(), rhythm_hint(), rhythm_lesson_step()) once the demo has handed over.
Q2 (Claude): a demo never makes a mistake, so the climb rises steadily through it; at the handover, start over (recommended: your first pass at the normal pitch, the climb yours to earn) or carry on? A2 (dev): "what you recommend". So Section 2 calls reset_pass_streak() in practice_demo_end() at "Your turn.".
Q3 (Claude): the changelog entries:
- "Made it so practice hints now come back once a practice demo hands the run over to you, along with the rhythmic steps lesson's hints and encouragement."
- "Made it so the pass sound now rises in pitch in practice runs too, as you keep getting past obstacles, starting over when a practice demo hands the run over to you."
A3 (dev): "yes". PLAN SETTLED (2026-12-08). Section 3 uses them unchanged (4.3's 5th and 6th).

Section 1 BUILT (2026-12-08): practice_demo_quiet() (practice_demo.nvgt) is now practice_run and practice_demo_active only; practice_demo_seen removed (its declaration, its sets in practice_demo_begin() and practice_demo_end(), and its read in rhythm_lesson_step(), steps.nvgt); comments in practice_demo.nvgt, steps.nvgt and freerun.nvgt updated.
Test 1 (hazards with a demo: no hints while it plays; after "Your turn." the hazard hint for the first 5, then the closing line): PASSED.
Test 2 (rhythmic steps with a demo: nothing while it plays; after "Your turn." the stepping hints and the encouragement every 5 good steps, counted from your own first step): PASSED. SECTION 1 COMPLETE (2026-12-08).

Section 2 BUILT (2026-12-08): pass_pitch() (stats.nvgt) no longer returns 100 in practice; practice_demo_end() (practice_demo.nvgt) calls reset_pass_streak() at the handover.
Test value (to undo): modes.ini pass_pitch_time=30000 (shipped 300000), so the climb is heard within a practice run.
Test 1 (hazards, no demo: the first pass at normal pitch, climbing over about 30 s, lower after a hit or fall and climbing on): PASSED.
Test 2 (hazards with a demo: the pitch climbs through it; after "Your turn." the first pass back at normal, climbing again): PASSED. SECTION 2 COMPLETE (2026-12-08). Test value put back (pass_pitch_time=300000).

Section 3 BUILT (2026-12-08): the two agreed entries on top of "New in 4.3." (the pass pitch, built second, on top; 6 of 10); practice_runs.txt (after a demo the hints start from the beginning, the lesson's too, and the pass sound starts again at its normal pitch; the pass sound climbs and drops as in an endless run) and game_values.txt ("It never climbs in a practice run." became it climbs in practice too, starting over at a demo's handover); both todo items moved to finished. PLAN COMPLETE.
