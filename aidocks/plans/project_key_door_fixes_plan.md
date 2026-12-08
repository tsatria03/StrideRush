---
name: project_key_door_fixes_plan
description: SETTLED (2026-12-08), not built: fixes for the two key and door bugs (keys come where no door can, and a bonus round places a key again that you already picked up), the todo list's keys item; 3 sections; Q&A log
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
