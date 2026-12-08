---
name: project_bonus_items_plan
description: SETTLED (2026-12-08), not built, 4 sections: each bonus round brings one kind of item at random (ammo packs, gold packs, life capsules, steel shields, health potions or hand teleporters) or sometimes all of them, its lines naming the kind, and the bonus rounds debug choices split by kind; Q&A log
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
