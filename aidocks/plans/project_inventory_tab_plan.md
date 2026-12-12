---
name: project_inventory_tab_plan
description: COMPLETE (2026-12-11, 5.0's 14th and 15th entries, 2 sections): an Inventory tab in the settings menu, shown from F2 too, holding the two item giving checkboxes moved from the Game tab and a new side scrolling checkbox for the inventory's move sounds; Q&A log
metadata:
  type: project
---

Status: COMPLETE (2026-12-11), both sections at the dev's word ("Commited. Do sections 1 and 2.", after 559cbfd): the Inventory tab after Game, from F2 too; the two checkboxes moved; inventory_side_scrolling (dec.nvgt, true, saved) read by inventory.nvgt's pan; the readme's Game paragraph losing the two, an Inventory paragraph before Joystick, inventory in the F2 list; inventory.txt; both changelog entries, 5.0 at 15 of 20; the template refreshed. PASSED (2026-12-11, dev: "I tested this 1 too. All inv settings work the way I like. passed."). COMPLETE.

The dev, 2026-12-11: "Another settings suggestion. The following should belong in a new inventory tab. Enable item giving announcements Check Box Checked. Enable item giving sounds Check Box Checked. This tab can still be accessed with f2. Also, I need a setting similar to the sidescrolling menu checkbox, but for the inventory move sounds, but idk what to call that."

The code today (settings_menu.nvgt): "Enable item giving announcements" (item_collect_speech) and "Enable item giving sounds" (item_give_sounds) are in the Game tab, from F2 too; the Menu tab has "Enable side scrolling in menus" (side_scrolling, off by default), which pans menu sounds by the item's place (form_menu.nvgt). The inventory's move sound (inventory.nvgt, I and O) always pans by the item's place, now as wide as Character inventory in the Positioning tab allows. The tabs run General, Buffer, Game, Joystick, Keyboard, Menu, Positioning, Sound, Speech, Volume, Window.

## Q&A log

Q1 (the new checkbox): "Enable side scrolling in the inventory", matching the menu one's wording; on, the move sound pans by the item's place as now, off, it plays centred; on by default, since the inventory has always panned. Recommended. Dev: "Yes, exactly right." Settled.

Q2 (where and in what order): the Inventory tab between Game and Joystick, keeping the tabs alphabetical (General and Buffer aside), from F2 too; inside it, the item giving announcements, then the item giving sounds, then the new side scrolling. Recommended. Dev: "yes." Settled.

## The settled plan

Section 1, the tab: an Inventory tab between Game and Joystick, from the main menu and F2; "Enable item giving announcements" and "Enable item giving sounds" moved there from the Game tab, unchanged otherwise; "Enable side scrolling in the inventory", a saved bool on by default (preffs/settings.srf), read by the inventory's move sound (inventory.nvgt): off plays it centred.

Section 2, docks only ([[feedback_docks_last_section]]): the changelog entries; the readme's settings tabs (the Game tab paragraph losing the two, an Inventory paragraph, the F2 list), inventory.txt on side scrolling; the language template.

Proposed changelog entries, newest on top:
- Added an option to the inventory tab to turn off side scrolling in the inventory, so moving through your inventory plays its sound in the middle instead of from left to right, on by default.
- Added an inventory tab to the settings menu, there from F2 during a run too, which now holds the item giving announcement and sound settings that were in the game tab.

Status: SETTLED (2026-12-11), 2 sections, waiting for the dev to commit it.
