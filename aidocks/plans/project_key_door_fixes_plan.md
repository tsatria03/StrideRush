---
name: project_key_door_fixes_plan
description: COMPLETE (2026-12-08, 4.3's 1st and 2nd entries, 3 sections): fixes for the two key and door bugs (keys come where no door can, and a bonus round places a key again that you already picked up), the todo list's keys item; 3 sections; Q&A log
metadata:
  type: project
---

# Key and door fixes plan

The todo item: "Make keys stop appearing on the belt once every door has been opened, in every kind of run." The dev (2026-12-08): "I want to fix those bugs now, but we can make one plan." The bugs are in [[project_todo_findings]] (item 2), confirmed by the dev: "Those are the exact bugs I found too. All the abuv."

## The bugs, in the code

Bug 1, keys where no door can come. key_due() (spawner.nvgt) asks only whether key or paper sounds exist anywhere, but a real door spawns only where doors_available() (door.nvgt) finds the current environment's door sounds. In an environment without doors (uncharted had none, 2026-11-19 to 2026-11-29), each key came on time, its door waited at its mark, and the keys for later doors kept coming; back in default, the waiting doors came one after another. bonus_doors_done() (bonus.nvgt) also counts a doorless environment as "no door left". Hidden now, since default is the only environment, but any new environment without door sounds brings it back.

Bug 2, a bonus round puts back what you already have. bonus_clear_belt() (bonus.nvgt) resets next_key_door to next_door_mark whenever it's behind, so the next door's key is placed again even when you've already picked it up. clear_run_objects() also empties the lock queues (clear_door_locks()), so a code locked door whose paper you already hold comes back key locked (take_door_lock() gives a key lock when the queue is empty), and you have no key for it. Papers share the queue, so both bugs cover code locked doors too.

## Sections (proposed)

Section 1, keys and doors in pairs. A key or paper comes only where its door can (the current environment has door sounds), and the next one waits until its door has been placed, so it's always key, door, key, door, never two keys ahead. bonus_doors_done() only counts the doors as done once the marks are past the level's top speed, wherever you are. Files: spawner.nvgt (key_due(), door_mark_type()), bonus.nvgt.

Section 2, a bonus round keeps what you hold. When the belt is cleared for a round, a key or paper still on the belt is placed again before its door, but one you already picked up isn't, and its door keeps its lock (a code locked door stays code locked with the same code). Files: bonus.nvgt, spawner.nvgt (the lock queue), keys.nvgt and paper.nvgt (whether the next door's item was picked up).

Section 3, docks. The changelog's "New in 4.3." block with the agreed entries, build/version.txt to 4.3, and the todo list's keys item moved to the finished section.

## Q&A log

Q1 (Claude, 2026-12-08): when several door marks pass in an environment with no doors, what happens to the missed doors once you're back where doors exist? Catch up (recommended: every missed door still comes, as key then door pairs at normal spacing, so every run keeps the same number of doors and bonus round chances), skip (only the latest comes), or borrow (a doorless environment uses default's door sounds).
A1 (dev): "catch up". So Section 1: the missed doors come back as key, door, key, door at the normal spawn spacing, never two keys ahead.

Section 2 needed no question: a key or paper still on the belt is placed again, one you hold isn't, and one broken or missed before the round stays lost, as now.

Q2 (Claude): the changelog entries, for the "New in 4.3." block:
- "Fixed a bug where keys and small papers could keep turning up with no door to use them on, so each one now comes just before its own door."
- "Fixed a bug where a bonus round could put a key you'd already picked up back on the belt, or turn a code locked door into a key locked one while you held its paper."
A2 (dev): "yes." PLAN SETTLED (2026-12-08). Section 3 uses these unchanged.

Section 1 BUILT (2026-12-08): key_due() needs doors_available() and next_key_door == next_door_mark; door_mark_type()'s door needs its key placed (next_key_door < next_door_mark, or no key or paper sounds at all); new doors_somewhere() (here, or an environment the run can still switch to) replaces doors_available() in bonus_doors_done(). Test setup (to undo after the tests): the dev put uncharted back (audio and platforms only); Claude copied default's traps/hazards into it so endless runs can switch there, and set modes.ini's env_switch_min_time and env_switch_max_time to 10000.
Test 1 (endless on easy, switching every 10 s): the dev: "I think it worked. WHen it switched to unchrated, it spawned a key. I'm guessing that was from default?" Claude found why: the next spawn's type is picked when the one before it is placed, so a key or door picked in default can be placed just after a switch. A key placed that way is harmless (its door waits), but a real door was lost (no door theme there) with its mark already used and its lock left in the queue for the next door, so the key you held had no door and the next door could take the wrong lock. ADDED to Section 1: place_obstacle() gives a lost real door's mark back (marks runs only: all and the two spread choices), so it comes once doors can. Claude also found a third key source: an item pair's second item (spawn_items()) can be a key at any time ("keys always can"), even after the last door and where there are no doors.
Q3 (Claude): should a pair's second item still be allowed to be a key? Only while a real door is still to come and this environment has doors (recommended: spare keys still help after a broken one, but stop with the doors), or never. A3 (dev): "I agree with you." ADDED to Section 1: spawn_items() leaves keys out of the second item's kinds unless doors_available() and next_door_mark >= run_top_step_time().
Q4 (Claude): spare keys still come while doors are left, so entry 1's "each one now comes just before its own door" no longer fits; proposed: "Fixed a bug where keys and small papers could keep turning up with no door to use them on, even after a run's last door, so now they only come while a door is still on its way." A4 (dev): "yes". This REPLACES entry 1 from A2; entry 2 is unchanged.
Test 1 retest (with the lost door and spare key changes): PASSED (dev: "passed"). SECTION 1 COMPLETE (2026-12-08). Test setup undone: the copied hazards removed from uncharted, modes.ini's switch times back to 60000 and 120000; uncharted itself is the dev's (untracked, audio and platforms only).

Q5 (Claude, Section 2, 2026-12-08): putting back exactly what was on the belt means rebuilding the lock queue in order (a standing door and the next key can both be out, thanks to the pairing); simpler: a round also waits until no key or paper is on the belt ahead and no real door is standing ahead (usually a few seconds), so nothing door-related is ever cleared, the lock queue is kept, and the put-back code goes. Recommended waiting, over the settled put-back. A5 (dev): "it should wait". This REPLACES Section 2's put-back.
Section 2 BUILT (2026-12-08): bonus.nvgt: bonus_free() also needs !bonus_door_ahead() (an unspent key or paper, or a standing real door); bonus_clear_belt() keeps door_locks, door_codes and paper_codes across clear_run_objects(), and the mark give-back and key reset are gone.
Test values (to undo): modes.ini bonus_round_chance=100, code_locked_percents=0 for test 1, then 100 for test 2.
Test 1 (key locked: the round waits while the key is ahead, starts once it's picked up, no second key after, the held key opens the next door): PASSED (dev: "passed").
Test 2 (code locked: the round waits for the paper, no second paper after, the door stays code locked and the held paper's code opens it): PASSED (dev: "passed"). SECTION 2 COMPLETE (2026-12-08). Test values put back (bonus_round_chance=25, code_locked_percents=20,30,40,50,60).
Section 3 BUILT (2026-12-08): changelog "New in 4.3." with the two agreed entries (the bonus round fix on top, as the newer), build/version.txt 4.3, the todo list's keys item moved to the top of the finished section; game docs: bonus_rounds.txt (a round also waits until no key, small paper or real door is ahead, and what you hold stays yours) and keys.txt (spare keys beside another item only while a real door is still to come). PLAN COMPLETE.
