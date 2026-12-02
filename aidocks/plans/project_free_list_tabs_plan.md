---
name: project_free_list_tabs_plan
description: COMPLETE (2026-12-01, 3.4's 5th to 7th entries, 4 sections): tabs for the free run console's last long lists, add obstacles, the combination choice and give powerup; Q&A log
metadata:
  type: project
---

# Free run list tabs plan

After the console tabs ([[project_free_console_tabs_plan]], complete), the dev (2026-12-01): "Does any other console option have a long list?" Claude found three over 10 lines: add obstacles (all obstacles plus up to 18 kinds), the combination choice inside it (9 pairs in both orders, 18, plus random combinations) and give powerup in modify player specials (16, 14 without a shield). Started on 1794791, 3.4 at 4 of 10.

## Q&A log

- Combinations: Claude said a tab per first obstacle wouldn't work (about a dozen tabs of one or two lines); the only grouping that holds is by order, as the debug choices have it ("combinations", "combinations, reversed", "combinations, mixed"; [[project_combined_obstacles_plan]]: the first order is each pair as first designed). Naming: forward offered; the dev asked about ascending and descending (Claude: those mean sorted order, not a pair's direction); then "I like reverse, but I want a different name for forward", asking whether combinations were forward first (both orders in real runs from 2.0; the first order was the plain debug choice). A1 (dev): "I'll do normal and reverse." Two tabs, normal and reverse, each starting with random combinations for that order, then its pairs.
- Give powerup: A2 (dev): "for powerups, good and bad could work." Two tabs, good and bad, 8 each (the shield pair only while you wear a shield).
- Add obstacles: the dev: "For obsticals, I'm not sure what to name the tabs".

Q3 (Claude, 2026-12-01). Add obstacles' tabs, two ways: by what each is (recommended): traps (barriers, floor breakers, force fields, hazards, mines, projectiles, spikes, trampolines, winds), walls and doors (fake doors, fake walls, real doors, real walls), creatures (animals, insects), transports (aircrafts, vehicles), combinations (on its own); or by how you get past: jumping, crouching, hands, weapons, lanes, combinations. Each tab starting with all for that tab. Recommended: by what each is, since a player looks for an obstacle by its name, not by how it's passed.
The dev asked how they're organized in the sounds folder: environments/<env>/traps (barriers, floor breakers, force fields, hazards, mines, projectiles, spikes, walls, winds, npc with animals and insects), transitions (doors real and fake, ladders, trampolines, slides, switches), transports (aircrafts, vehicles); Claude corrected its earlier mention of construction and creatures folders, and set out both groupings again. A3 (dev): "a specials tab should store this. Combinations". So add obstacles' tabs are traps (barriers, floor breakers, force fields, hazards, mines, projectiles, spikes, trampolines, winds), walls and doors (fake doors, fake walls, real doors, real walls), creatures (animals, insects), transports (aircrafts, vehicles), specials (combinations), each starting with all.

Q4 (Claude, 2026-12-01). To settle: section 1 the three lists in tabs (add obstacles as above; the combination choice in normal and reverse, each starting with random combinations; give powerup in good and bad; each reopening on its last tab and line, escape back as now); section 2 the docks: free_runs.txt's add obstacles, combination and give powerup lines, and 3.4's 5th entry: "Made it so the free run console's add obstacles, combinations and give powerup lists are now split into tabs, such as traps, walls and doors, creatures, transports and specials for obstacles, normal and reverse for combinations, and good and bad for powerups." Recommended: as worded.
The dev: "what about misc instead? For walls and doors, I need a better name for that. one worded". The combinations tab is misc; a one-word name for walls and doors to be chosen.
Claude offered structures, barricades, blockades, gateways, obstructions, recommending structures. A4 (dev): "I like that. structures". Add obstacles' tabs: traps, structures, creatures, transports, misc.

Q5 (Claude, 2026-12-01). To settle, as Q4 with the new names: section 1 the three lists in tabs; section 2 the docks and 3.4's 5th entry: "Made it so the free run console's add obstacles, combinations and give powerup lists are now split into tabs, such as traps, structures, creatures, transports and misc for obstacles, normal and reverse for combinations, and good and bad for powerups." Recommended: as worded.
The dev: "the tabs should be alphabetized". Add obstacles: creatures, misc, structures, transports, traps; combinations: normal, reverse; give powerup: bad, good. The 5th entry's lists follow the same order.
A5 (dev): "Last one. Rename misc to various, and put it at the botum." So add obstacles: creatures, structures, transports, traps, then various (combinations) last, as the item tabs' various is.

## Settled design (2026-12-01)

- Add obstacles: tabs creatures (animals, insects), structures (fake doors, fake walls, real doors, real walls), transports (aircrafts, vehicles), traps (barriers, floor breakers, force fields, hazards, mines, projectiles, spikes, trampolines, winds), various (combinations); each starting with all for that tab, then its kinds alphabetically; only the kinds the environment has, a tab with none left out.
- The combination choice: tabs normal (each pair in its first order) and reverse, each starting with random combinations for that order, then its pairs.
- Give powerup: tabs bad and good (alphabetical), the shield pair only while you wear a shield.
- Each reopens on its last tab and line; escape steps back as it does now.

## Sections (PLAN SETTLED 2026-12-01)

1. The three lists in tabs.
2. The docks: free_runs.txt's add obstacles, combination and give powerup lines; 3.4's 5th entry: "Made it so the free run console's add obstacles, combinations and give powerup lists are now split into tabs, such as creatures, structures, transports, traps and various for obstacles, normal and reverse for combinations, and bad and good for powerups."
The dev: "I recommend 3 change log entries because I need to test each tab individually." Q6 (Claude, 2026-12-01): four sections, one per list then the docks: 1. add obstacles' tabs; 2. the combination choice's tabs; 3. give powerup's tabs; 4. the docks, free_runs.txt and three 3.4 entries (5th to 7th), oldest first: "Made it so the free run console's add obstacles list is now split into tabs, creatures, structures, transports, traps and various, each starting with all, instead of one long list.", "Made it so choosing combinations in the free run console's add obstacles now splits the pairs into a normal tab and a reverse tab, each starting with random combinations.", "Made it so the free run console's give powerup list is now split into a bad tab and a good tab." Recommended: as worded.
A6 (dev): "yes".

## Sections, revised (PLAN SETTLED again 2026-12-01)

1. Add obstacles' tabs.
2. The combination choice's tabs.
3. Give powerup's tabs.
4. The docks: free_runs.txt and 3.4's 5th to 7th entries as worded in Q6.

## Build log

Section 1 BUILT (2026-12-01, on 7c60302): freebelt.nvgt. free_choose_kind("obstacle") now hands off to free_choose_obstacle(): tabs creatures, structures, transports, traps, various (free_obstacle_tab(): animals and insects; fake doors, fake walls, real doors, real walls; aircrafts and vehicles; combinations; the rest traps), each only with a kind this environment has, added by free_add_obstacle_tab() with the names written out, "Category" as the caption; each tab's first line all, id "all_<tab>", then its kinds; escape steps back to the console (no back item); it reopens on the last tab and line (free_kind_focus "obstacle tab" and "obstacle"); none at all says "This environment has no obstacles." as before. A tab's all is a new entry type: free_is_all() and free_all_tab() read it; free_pick_all(group, type) picks a random kind of that tab; free_kind_name() names it by free_tab_things() ("5 traps added", "Traps will now keep coming.", various as "various obstacles"); free_has_lane() asks a lane when the tab holds a lane kind (traps' barriers and trampolines, transports); no health question, as all obstacles had none; free_requeue() treats a continuous tab's all as covering its own kinds. Items and specials keep their single lists. The clear lists still show only single kinds and all obstacles, so a tab's all is cleared through all obstacles. Language: the intro "Choose the obstacle you'd like to add.", the tab names, various obstacle(s); english.lng synced.
- Then the dev, asking whether every obstacle can still be cleared (yes, clear obstacles' all obstacles), agreed: "Please add that." free_kinds_coming() lists a tab's all that's coming first, in tab order, as "traps, 10 left" (free_kind_name(), free_coming_text()); clearing it (free_clear_kind()) removes its batches and rule and takes that tab's kinds off the belt, "The traps have been cleared."; clearing all structures also drops a waiting real door.
- Test 1 passed (the five tabs, all creatures added and mixed, reopening on its tab and line, escape back, all traps asking a lane).
- Test 2 passed (clear obstacles listing traps, 10 left, and clearing it). All of section 1's tests passed (2026-12-01). Then the dev: "I just realized clear items should also work this way because they are tabbed."
  Claude explained add items isn't tabbed (only give, set and take items are), so clear items has no tab lines to show; the dev: "Oh I forgot about that. never mind what I said." Add items and clear items stay single lists.

Section 2 BUILT (2026-12-01, on 1227c21): the combination choice in free_add() (freebelt.nvgt) has tabs normal and reverse (combo_pair_first(): even pair numbers the first order, odd the reverse), each starting with random combinations for that order (free_pair_random_normal -2, free_pair_random_reverse -3), then the pairs this environment can make; "Category" caption; no back item, escape cancels with "canceled" as before; it reopens on the last tab and line (free_kind_focus "combination tab" and "combination"). choose_combo(only) (combo.nvgt) narrows a random pick to one order (1 normal, 2 reverse), and choose_free_run() (spawner.nvgt) passes it from free_pair_next; -1 still means either order. free_entry_name() says "5 normal combinations added." and "reverse combinations" for a random pick in one order. Language: normal, reverse, "normal *", "reverse *"; english.lng synced.
- Before section 2's test, the dev: "please make random combinations go last in each tab. Also rename it to random." Each tab lists its pairs, then random last. The 6th changelog entry's wording to say random rather than random combinations.
- Test 1 passed (normal and reverse tabs, random last, 5 reverse combinations all reversed, reopening on its tab and line, escape canceling). All of section 2's tests passed (2026-12-01).

Section 3 BUILT (2026-12-01, on 9ed8c3b): free_give_powerup() (freerun.nvgt) has tabs bad and good (each pair's even name good, odd bad), each sorted alphabetically, the shield pair only with a shield worn as before; "Category" caption; no back item, escape steps back to modify player specials; it reopens on the last tab and line (free_powerup_tab, free_powerup_line, reset with a new free run setup, starting on bad). Language: bad, good; english.lng synced.
- Test 1 passed (bad and good tabs, alphabetical, Rapid Fire started, reopening on its tab and line, escape back). All of section 3's tests passed (2026-12-01).

Section 4 DONE (2026-12-01, on f6a0de7): free_runs.txt: add items and specials list all first; a new line for add obstacles' tabs and what each holds, all a random kind of its tab, escape back, reopening; the lane line names all items and all in the transports or traps tab; combinations' normal and reverse tabs, each ending with random; the clear lists' tab all lines; give powerup's bad and good tabs, alphabetical. The changelog's 3.4 5th to 7th entries, newest on top (powerups, combinations with "each ending with random" as changed in section 2, obstacles); 3.4 at 7 of 10. PLAN COMPLETE.
