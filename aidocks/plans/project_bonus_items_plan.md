---
name: project_bonus_items_plan
description: COMPLETE (2026-12-08, 4.3's 8th to 10th entries, 4 sections): each bonus round brings one kind of item at random (ammo packs, gold packs, life capsules, steel shields, health potions or hand teleporters) or sometimes all of them, its lines naming the kind, and the bonus rounds debug choices split by kind; Q&A log
metadata:
  type: project
---

# Bonus items plan

The todo item: "Make each bonus round fill the belt with one kind of item at random, either ammo packs, gold packs, life capsules, steel shields, health potions or hand teleporters, or sometimes all of them at once." (the last two added 2026-12-08, A2) Follows [[project_bonus_rounds_plan]]; findings in [[project_todo_findings]] item 3.

The dev (2026-12-08): "Let's start another bonus items plan." The round's lines today, "Bonus round! Collect as many items as you can in 30 seconds!" and "Bonus round over! You collected 0 of 27 items!", should name the kind: "Bonus round! Collect as many ammo packs as you can in 30 seconds!" and "Bonus round over! You collected x of x ammo packs!" ("I'm not sure what it would say for the catch all option."). And the debug choices split by kind, each with a spread choice: "bonus rounds, all items", "bonus rounds, all items spread", "bonus rounds, ammo packs", "bonus rounds, ammo packs spread", and so on.

## The code today

- bonus.nvgt: bonus_item_kinds() gives six kinds (ammo packs, gold packs, steel shields, life capsules, health potions, hand teleporters; keys and hand gliders left out; a hardcore run drops the survival items), and bonus_place_item() picks one of them at random for every item, so every round is already "all". start_bonus_round() and end_bonus_round() speak the two lines.
- The debug choices (menu.nvgt): "bonus rounds" (bonus_debug 1: an empty belt with a round every bonus_debug_gap) and "bonus rounds, spread" (bonus_debug 2: the full game, every door and roll bringing a round), read in set_spawn_only() (spawner.nvgt).
- A free run's console has start bonus round (free_start_bonus()).
- item_plural() and item_display_name() (inventory.nvgt) give the spoken names.

## Q&A log

Q1 (Claude, 2026-12-08): what does the catch-all round say? Keep today's lines, "Bonus round! Collect as many items as you can in 30 seconds!" and "Bonus round over! You collected x of y items!" (recommended); a single-kind round names its kind, singular for 1 ("1 of 1 ammo pack"). A1 (dev): "yes".
Q2 (Claude): the todo named four kinds; where do health potions and hand teleporters go: only in all-items rounds (recommended), single-kind rounds too, or out? A2 (dev): "Oh, I meant to also include the 2 items I forgot in the todo list. Please edit that." So all six bonus kinds get single-kind rounds, and the todo item now names them. In a hardcore run the kinds are those it allows (ammo packs, gold packs, hand teleporters).
Q3 (Claude): how often is a round all items: a set chance in modes.ini (recommended, bonus_all_items_percent=25 in [bonus_rounds], 0 to 100; otherwise a single kind picked evenly), or an even pick with all items as a seventh choice? A3 (dev): "I want this tunable." So bonus_all_items_percent=25 in [bonus_rounds], 0 never and 100 always.
Q4 (Claude): 14 forced debug choices (all items and the six kinds, each plain and spread); keep the two current ones, the real game's random pick, as "bonus rounds, random" and "bonus rounds, random spread" (recommended), or drop them? A4 (dev): "Keep them, but rename it, Also put them last. I mean after steel shields for example." So the debug spawn menu's bonus choices run, as its alphabetical order has them: all items, ammo packs, gold packs, hand teleporters, health potions, life capsules, steel shields, then random last, each plain then spread (16 in all).
Q5 (Claude): the free run console's start bonus round: ask which kind (recommended: a small menu with the debug list, all items, the six kinds, random last, then the round starts; escape steps back, the last choice remembered, as the console's lane and pair menus do), or pick at random? A5 (dev): "Agreed. I forgot this also applies to free runs as well."

## Sections (proposed 2026-12-08)

1. Rounds by kind: bonus.nvgt rolls the round's kind as it starts (bonus_all_items_percent for all items, otherwise one of the run's allowed kinds evenly), brings only that kind, and its two lines name it; bonus_all_items_percent in tuning.nvgt, modes.nvgt and modes.ini; the language template refreshed.
2. The debug choices: the 16 in menu.nvgt, and set_spawn_only() (spawner.nvgt) reading the kind beside bonus_debug.
3. The free run console: start bonus round asks which kind (freerun.nvgt).
4. Docks: the changelog entry, bonus_rounds.txt, free_runs.txt, game_values.txt (the new value), the todo item moved to finished.
A6 (dev, on the sections): "Yes, but how many change log entries do you recommend?" Claude: two (Section 1's rounds by kind, Section 3's console choice; the debug choices are source only), so 4.3 reaches 9 of 10, leaving one for hidden achievements. Q7 (Claude): the entries:
- "Made it so each bonus round now brings one kind of item at random, such as ammo packs or health potions, or sometimes all of them at once, saying which as it starts and ends, with how often all of them come set in modes.ini."
- "Added a choice of item kind to start bonus round in a free run's console, from all items or any one kind to a random pick."
A7 (dev): "yes". PLAN SETTLED (2026-12-08). Section 4 uses them unchanged.

Section 1 BUILT (2026-12-08): bonus.nvgt: bonus_kind ("all" or a kind) and bonus_forced_kind ("" to roll; for Sections 2 and 3); roll_bonus_kind() (the forced kind if the run allows it, else all items at bonus_all_items_percent, else an allowed kind evenly), called in start_bonus_round(); bonus_place_item() brings only the round's kind; bonus_start_line() and bonus_end_line() write each kind's lines whole, for translation (18 new template lines); tuning.nvgt, modes.nvgt and modes.ini gain bonus_all_items_percent=25 (0 to 100), first in [bonus_rounds].
Test values (to undo): modes.ini bonus_all_items_percent=0, then 100.
CHANGED (dev, 2026-12-08, before the tests): "I think the chanse that a single item has to be collected should be lowered, and the chanse to collect all items should be higher." Claude recommended 50 (all items half the rounds, each of six kinds about 8 percent, 1 in 12; in hardcore's three, about 17 percent each). The dev: "yes". bonus_all_items_percent's default is 50 (tuning.nvgt now; modes.ini set to 50 when the test values are undone). This REPLACES A3's 25.
Test 1 (debug "bonus rounds", percent 0: each round names its kind, brings only it, ends naming it, kinds vary): PASSED. The dev asked why the total is always 27, not 30: items come only while they can reach you before the round ends (the original plan's rule), and travel is spawn_ahead_time (3000) plus the 5-step countdown, 3.25 s at the debug run's 50 ms top, so items at 0 to 26 s, 27 (26 on easy at 200 ms).
Test 2 (percent 100: every round says items, brings a mix, ends with x of 27 items): PASSED. SECTION 1 COMPLETE (2026-12-08). modes.ini set to the new default, bonus_all_items_percent=50.
CHANGED (dev, 2026-12-08, after Section 1's tests): "Instead of telling I collected x of x, it should just say collected x." (the dev had read 27 of 30 seconds' items as a bug). Claude agreed and added a perfect round line, since "27 of 27" was how you knew; the dev: "Yes exactly." bonus_end_line() now says "Bonus round over! You collected 18 ammo packs!" (singular for 1, "0 ammo packs" for none), or on a perfect round "Bonus round over! You collected every ammo pack!" ("every item" for all items); bonus_items_came still counts, for the line and the perfect rounds statistic. Template: 21 lines added, the 14 "of" lines dropped.
Test 3 (a round with some missed ends with just the count): PASSED. The dev: "THis will need it's own change log entry. We can do hidden achievements in another version." So three entries (4.3 full at 10), and hidden achievements wait for 4.4.
Q8 (Claude): the third entry: "Made it so a bonus round now ends by saying how many items you collected, or that you collected every one, instead of how many of them came." A8 (dev): "yes". Section 4 writes all three unchanged.
Test value (to undo): modes.ini bonus_item_gap=10000 (shipped 1000), so a round brings 3 items, for a perfect round.
Test 4 (3 items a round, all collected: the every line): PASSED. bonus_item_gap back to 1000. SECTION 1 COMPLETE with the ending change (2026-12-08).

Section 2 BUILT (2026-12-08): menu.nvgt adds the 16 choices from bonus_kind_ids ("bonus rounds, <kind>" and "bonus rounds, <kind> spread", ids bonus_rounds_<kind>[_spread], all items as "all"), and after the menu's sort moves the two random ones after the last bonus choice (steel shields); set_spawn_only() (spawner.nvgt) reads the kind and layout: bonus_debug 1 or 2 as before, bonus_forced_kind the kind (none for random). The old ids bonus_rounds and bonus_rounds_spread are gone, so a saved debug setup on them falls back to the list's default.
Test 1 (the 16 choices in order, random last; hand teleporters forced every round): PASSED.
Test 2 (all items spread: the full game, a round after every real door, all items, the run carrying on after): PASSED.
Test 3 (random: about half all items, the rest single kinds, varying): PASSED. SECTION 2 COMPLETE (2026-12-08). The dev asked whether the real game uses the random method: yes, an endless run's rounds always roll (bonus_forced_kind is reset to none by set_spawn_only() at every run's start).

Section 3 BUILT (2026-12-08): freerun.nvgt: start bonus round opens free_bonus_kind_menu(), "Choose which items the bonus round brings.": all items, each kind bonus_item_kinds() allows this run (hardcore leaves out the survival items), random, back; the cursor on the last pick (free_last_bonus_kind) until the game closes; a pick sets bonus_forced_kind (none for random) and calls free_start_bonus(); back or escape returns to the console.
Test 1 (standard free run: the menu lists all items, the six kinds, random, back; life capsules forced; the cursor back on it next time): PASSED.
Test 2 (hardcore free run: only all items, ammo packs, gold packs, hand teleporters, random, back; random never names a survival item): PASSED. SECTION 3 COMPLETE (2026-12-08).

Section 4 BUILT (2026-12-08): the three agreed entries on top of "New in 4.3.", newest first (the ending, the console choice, the rounds by kind), filling 4.3 at 10; bonus_rounds.txt (a round's kind, about half all items, its lines, the count or every line, modes.ini's new value, the console's kind menu), free_runs.txt (start bonus round asks which items), game_values.txt (bonus_all_items_percent); the todo item moved to finished. 4.3's section added to [[project_version_history]]. PLAN COMPLETE.
