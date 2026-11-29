---
name: project_hand_teleporter_plan
description: COMPLETE (2026-11-28, 3.1's 3rd entry, 2 sections): the player teleporter renamed the hand teleporter everywhere, after the dev renamed its sound folder, with old saves carried over; Q&A log
metadata:
  type: project
---

# Hand teleporter plan

The dev (2026-11-28) renamed game/equipments/items/common/player_teleporter to hand_teleporter (the same 10 sounds): "I named it to hand_teleporters on perpose, but the code/docks may need updating." The same sound drop added hand_glider and the voice swing1-3, which wait for plans of their own.

## Facts

- The name is in 29 places across 8 code files (teleporter.nvgt, spawner.nvgt, freebelt.nvgt, stats.nvgt, tuning.nvgt, inventory.nvgt, shop_menu.nvgt, stats_menu.nvgt), 6 in achievements.ini, and the documents difficulty.txt, inventory.txt and player_teleporters.txt (old changelog and finished todo lines are history and stay).
- Saved progress uses it: lifetime and session statistics as stat_player_teleporters_<x> and session_player_teleporters_<x> in game.srf, and the two achievements' earned flags as ach_player_teleporters_used_5 and ach_player_teleporters_used_50.

## Q&A log

Q1. How deep does the rename go: every id with a one-time carry-over of old saves (recommended), or only what players see and hear, the saved keys staying player_teleporter?
A1 (dev): "I highly recommend renaming it across the bord." Every id becomes hand_teleporter; loading a save copies the old statistics and earned achievements across.

Q2. The changelog wording: "Made it so the player teleporter is now called the hand teleporter everywhere, while your statistics and achievements for it carry over." Two sections.
A2 (dev): "that works for me."

## Settled design

- Every id and name becomes hand_teleporter (hand teleporter, hand teleporters): teleporter_folder, the item id, spawn and free run console names, shop ids, stat keys and labels, the two achievements' ids, stat and descriptions (names Beam Me Up and Teleport Junkie kept).
- A one-time carry-over in the game save's loading: each stat_player_teleporters_<x>, session_player_teleporters_<x> and ach_player_teleporters_used_<n> is read into its hand_teleporter key when the new one isn't there; the next save writes only the new keys.
- Learn sounds names come from the folder, so it needs nothing.
- History stays: old changelog and finished todo lines keep "player teleporter".

## Sections (PLAN SETTLED 2026-11-28)

1. Code: the renames in the 8 code files and achievements.ini, the carry-over in savefuncts.nvgt, template.lng.
   BUILT and tested 2026-11-28 (all 3 passed: on the belt, picked up and used; the items tab order and line; the statistics lines and Beam Me Up's description and earned state). old_save_key() in savefuncts.nvgt falls back to the old key only when the new one is missing; alphabetical lists re-sorted (shop items, free run item and lane lists). english.lng still holds the old lines for section 2.
2. WRITTEN 2026-11-28 (no tests for docks); PLAN COMPLETE. Also touched player_shop.txt (items re-sorted), english.lng's four lines, and build/lang_template.py's heading for teleporter.nvgt. Docks: player_teleporters.txt renamed hand_teleporters.txt and reworded, difficulty.txt and inventory.txt, then the changelog entry (3.1's 3rd of 10).
