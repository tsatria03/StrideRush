---
name: project_mode_unlocks_plan
description: COMPLETE (2026-11-30, 3.3's 4th entry, 2 sections): how play game's modes and their classic and rhythmic steps lock and unlock again, after every mode was opened for now in 3.2; Q&A log
metadata:
  type: project
---

# Mode unlocks plan

The dev (2026-11-30, after rhythmic steps and the action grace): "Speaking of game modes, we can finally get back to those, as earlier we were juggeling a lot of things at once in the earlier 3.0 tags. How should the game modes/sub modes be unlocked/locked?"

## Facts

- Since 3.2's 8th entry every mode is open: endless_unlocked(), timed_mode_unlocked() and free_mode_unlocked() return true, the old rule kept in each comment, and the mode unlock lines were taken out ([[project_manual_step_mode_plan]] A8b).
- The old chain: endless opened with spikes in practice (5 hazards jumped); timed with medium (5 counted easy endless runs); free with insane (5 counted hard endless runs). The menus, lock lines and dialogs for it still exist (the lock reasons; show_unlocks()'s dialogs, [[project_unlock_announcements_plan]]).
- Rhythmic steps have always been open; each of the four (classic and rhythmic, endless and timed) has its own difficulty chain, 5 runs a level.
- The dev's earlier rules: free run always opens last ([[feedback_free_run_unlocks_last]], on hold while every mode is open); "every unlock should be 5"; no three dialogs from one run ("Oh no. I do not want 3 dlgs to pop up at once."). Two at once (medium and timed runs) was the old rule.
- Locks are worked out from counts already saved, so a returning player's progress opens whatever it has earned at once.

## Q&A log

Q1. The base chain: bring back the old one for the classic modes, endless after 5 practiced hazards, timed with medium, free with insane, and fit rhythmic steps in before free run (recommended); or start a new chain?
Dev: "Let's take this one step at a time. We can start with practice runs. WHat should it unlock?" So the chain is settled mode by mode, starting from practice.

Q2. What practice unlocks: classic endless run after 5 hazards jumped in practice, the same run that opens spikes, as before, since a hazard is the one obstacle that ends a run outright (recommended); or more practice first, such as 5 of each of hazards, spikes and mines?
Dev: "if it unlocked endless runs, that would be the classic teps right?" Claude: yes, practice is always classic; the steps menu would then list rhythmic steps as locked, saying what opens it (as asked in the stepping plan's A5).
A2 (dev): "Yes. Let's do that first. Do not build this yet. We still have to talk about the other unlocs." Practice opens classic endless after 5 hazards jumped, with spikes; nothing is built until every unlock is settled.

Q3. What classic endless unlocks: classic timed runs with medium, after 5 counted easy classic endless runs, two dialogs from that run (medium, then timed), as before (recommended); or timed later, such as with hard?
A3 (dev): "yes." Classic timed opens with medium, after 5 counted easy classic endless runs.

Q4. When rhythmic steps open in endless runs: with hard, after 5 counted medium classic endless runs, two dialogs (hard, then rhythmic endless), once a player can keep up with a faster belt (recommended); with medium, alongside timed (three dialogs from one run, ruled out); or after timed runs, such as 5 easy classic timed runs?
A4 (dev): "yes" Rhythmic steps in endless runs open with hard, after 5 counted medium classic endless runs.

Q5. When rhythmic steps open in timed runs: with rhythmic medium, after 5 counted easy rhythmic endless runs, two dialogs (rhythmic medium, then rhythmic timed), mirroring how classic timed opens with classic medium (recommended); or together with rhythmic endless?
A5 (dev): "yes" Rhythmic timed opens with rhythmic medium, after 5 counted easy rhythmic endless runs.

Q6. When free run opens, last of all: with rhythmic hard, after 5 counted medium rhythmic endless runs, two dialogs, since by then every other mode is open whichever way a player went (recommended); with classic insane as before, after 5 counted hard classic endless runs, which can come before rhythmic steps are touched and so isn't always last; or once both classic insane and rhythmic timed are open (the run that opens rhythmic timed could then bring three dialogs)?
A6 (dev): "If a user has to play rhythmic steps, that's fine. I want it that way." Free run opens with rhythmic hard, after 5 counted medium rhythmic endless runs.

Q7. Players who already had free run under the old rule (5 counted hard classic endless runs; 2.9 is the last public release, where that rule held) but no rhythmic progress: keep free run open for them, checked once from their saved counts, as timed levels opened under 3 runs were kept (recommended); or lock it until they earn it the new way?
A7 (dev): "yes." Free run is kept open, checked once on loading an older save, for anyone with 5 counted hard classic endless runs.

Q8. The changelog entry and sections: "Made it so play game's modes now open one after another again: endless runs once you've practiced hazards, timed runs with medium, rhythmic steps in endless runs with hard and in timed runs with rhythmic medium, and free runs last of all, with rhythmic hard, while anyone who already had free runs keeps them." Two sections: 1 the locks (mode and rhythmic locks, menu lines and dialogs, free run kept open), 2 docks.
A8 (dev): "That's perfect! I'll commit after you record it"

## Settled design

1. Practice run: open from the start.
2. Classic endless runs: after 5 hazards jumped in practice, the run that opens spikes (endless_unlocked() back to practice_unlocked(1)).
3. Classic timed runs: with classic medium, after 5 counted easy classic endless runs (difficulty_runs[0]).
4. Rhythmic steps in endless runs: with classic hard, after 5 counted medium classic endless runs (difficulty_runs[1]).
5. Rhythmic steps in timed runs: with rhythmic medium, after 5 counted easy rhythmic endless runs (rhythm_level_runs[0]).
6. Free run, last: with rhythmic hard, after 5 counted medium rhythmic endless runs (rhythm_level_runs[1]); kept open, checked once on loading an older save, for anyone with 5 counted hard classic endless runs (difficulty_runs[2]).
- No run brings more than two dialogs: each mode's dialog follows its difficulty's from the same run. Locked modes and rhythmic steps stay listed, saying what opens them, and choosing one says so and stays, as before ([[project_manual_step_mode_plan]] A5's wish). Unlocks are worked out from saved counts, so returning players keep what they've earned. Free run unlocks last again ([[feedback_free_run_unlocks_last]], off hold).

## Sections (PLAN SETTLED 2026-11-30)

1. The locks: the mode and rhythmic locks, their menu lines and unlock dialogs, free run kept open for returning players.
2. Docks, then the changelog entry (3.3's 4th): "Made it so play game's modes now open one after another again: endless runs once you've practiced hazards, timed runs with medium, rhythmic steps in endless runs with hard and in timed runs with rhythmic medium, and free runs last of all, with rhythmic hard, while anyone who already had free runs keeps them."

## Build log

Section 1 BUILT (2026-11-30, on c5c1046): endless_unlocked() back to practice_unlocked(1), with practice's "Mode unlocked: Endless run is now available to play." before the spikes line again; timed_mode_unlocked() back to difficulty_runs[0]; free_mode_unlocked() is free_kept_open or rhythm_level_runs[1], its lock line "... 5 medium rhythmic endless runs."; steps.nvgt's rhythmic_steps_unlocked() (timed: rhythm_level_runs[0]; endless: difficulty_runs[1]) and rhythmic_lock_reason() ("... 5 medium endless runs.", "... 5 easy rhythmic endless runs."); choose_steps() lists "Rhythmic steps. Unlocked after ..." while locked and says "Rhythmic steps are unlocked after ..." in a dialog, staying on it; count_difficulty_run() adds the mode's dialog after the difficulty's (Timed run, Rhythmic steps in endless runs, Rhythmic steps in timed runs, Free run unless kept open); readgame() sets free_kept_open once from difficulty_runs[2] when the save lacks mode_unlock_rule_3_3, both saved. Free and debug runs can always take rhythmic steps.
- Tests (2026-11-30), all 5 passed, each with a temporary line in readgame() faking one count at 4 (removed after): 1 practice's 5th hazard opening endless (mode line, then the queued spikes line); 2 classic easy's 5th counted run opening medium, then timed run; 3 classic medium's opening hard, then rhythmic steps in endless runs, the steps menu's locked line and dialog first; 4 rhythmic easy's opening rhythmic medium, then rhythmic steps in timed runs; 5 rhythmic medium's opening rhythmic hard, then free run (free_kept_open forced off for it). The dev's save ended with those counts at 5.

Section 2 BUILT (2026-11-30, on a7f5795, the dev's commit of section 1): endless_runs.txt (opens after 5 practiced hazards; 5 easy runs open timed runs and 5 medium rhythmic steps in endless runs), timed_runs.txt (opens with medium, its dialog), free_runs.txt (last, with rhythmic hard, its dialog, kept if already open), hazards.txt and practice_runs.txt (hazards open endless run too), rhythmic_steps.txt (classic always open; when rhythmic steps open in each mode, the locked line, the dialog; 5 medium rhythmic runs also open free run), difficulty.txt ("A run that also opens a mode tells you that next." back), the readme's quick start and play game line. Changelog: 3.3's 4th, on top. PLAN COMPLETE.
