---
name: project_inventory_lock_plan
description: COMPLETE (2026-12-09, 4.6's 4th entry, 2 sections): the inventory keys (I, O, U and every other binding of them) do nothing in minigames and practice choices that don't need the inventory; Q&A log
metadata:
  type: project
---

# Inventory lock plan

The dev (2026-12-09, before the next minigame): "Before the next minigame, another rule. Your inventory keys will be disabled. I, O, and U, and any other keys that do the same thing. I'm not sure if this should also apply to practice, as I forgot if you start with any items."

## Today

- inventory_input() (inventory.nvgt): inventory_previous (Shift+Tab, I), inventory_next (Tab, O), item_use (Enter, U), and their joystick bindings.
- Mini runs start empty, nothing on the belt; only Doorway Dash, still to be built, will put keys and small papers on the belt, used from the inventory.
- Practice starts with 1 steel shield (practice_shields), worn with U, except hazards and floor breakers; keys and small papers come before real doors (real doors, code locked doors, mixed doors, mixed obstacles), each used from the inventory.

## Q&A log

Q1 (Claude): mini runs only, Doorway Dash excepted, practice unchanged (practice uses the inventory for its shield and its door items)? A1 (dev): "We could disable the inventory in the games that don't need them, same for practice runs."
Q2 (Claude): practice choices without door items would lose their starting steel shield too (nothing could wear it); keep the inventory only for the choices that bring keys or papers (real doors, code locked doors, mixed doors, mixed obstacles) and drop the shield everywhere else (recommended), or keep the shield and the inventory in every practice choice but those?
A2 (dev): "No I mean hazards and floor breakers do not need the inv." So: practice locks the inventory keys only for hazards and floor breakers (the two that start with no shield and bring no items); every other practice choice is unchanged. Mini runs lock them in every game except one that puts items on the belt (Doorway Dash, when built), a per-game flag like the weapons one.

## Sections

1. Code: inventory_off() (practice on hazards or floor breakers, or a mini run whose game has no items), checked first in inventory_input(), so inventory_previous, inventory_next and item_use do nothing, silently, on every binding.
2. Docks: the entry, mini_runs.txt, practice_runs.txt, inventory.txt.
Q3 (Claude): the entry: "Made it so the inventory keys now do nothing in minigames and practice runs that never give you anything to use, such as practicing hazards or floor breakers."
A3 (dev): "yes." PLAN SETTLED (2026-12-09): 2 sections, 4.6's 4th entry; the dev commits each section.

Section 1 BUILT (2026-12-09): inventory.nvgt: inventory_off() (a mini run whose game has no items, or practice on hazards or floor breakers), checked first in inventory_input(), so the three inventory actions do nothing on any binding. minirun.nvgt: mini_game_has_items (Steel Barrage and Breakthrough false) and mini_game_items().
Test step 1 (the dev, by hand: "No inv keys work." where they're off): PASSED.
Step 2 (practice on spikes: I lists the steel shield, U wears it): PASSED. SECTION 1 COMPLETE (2026-12-09).

Section 2 BUILT (2026-12-09): the entry on top of "New in 4.6." (4 of 10); mini_runs.txt, practice_runs.txt and inventory.txt say where the inventory keys do nothing. PLAN COMPLETE.
