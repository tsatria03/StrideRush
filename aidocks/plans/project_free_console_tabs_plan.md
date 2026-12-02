---
name: project_free_console_tabs_plan
description: SETTLED (2026-12-01, for 3.4's 3rd entry, 2 sections): the free run console's long list split into tabs like the player shop's; Q&A log
metadata:
  type: project
---

# Free run console tabs plan

The dev (2026-12-01): "You know how the free run console hads loads of options? I wish it could work like the player shop where it could have tabs to seperate sections. Look at what that game offers, then we can plan an improved layout for it." Started on 3a94bec, 3.4 at 2 of 10.

## Facts

- The console (free_console(), freerun.nvgt) is one alphabetical form_menu list with back last, rebuilt each time it opens, opening on the line you last chose (free_console_focus) or its first. Standing still: modify autopilot difficulty (under auto control), modify autopilot mode, modify death mode, modify environment (with more than one), modify footsteps, modify heartbeat, modify player difficulty, modify practice hints, modify running speed, modify spacing, modify step mode, start running, view current setup (13 at most). Running adds add items, add obstacles, add specials, clear belt, clear items, clear obstacles, clear specials, modify ammo limits and modify ammo reserves (a gun drawn), modify player gold, health, inventory, lives, specials and stats, and modify shield strength (a shield in use), and drops start running (up to 29).
- The player shop (shop_menu.nvgt, [[project_shop_tabs_plan]]) uses form_menu's own tabs: m.add_tab(name) for each category (character, helpers, items, powerups, specials), m.add_item_to_tab(), m.set_active_tab_silent() to reopen on the last tab, m.selected_tab after a choice; no back items, escape steps back or leaves; it reopens on the same tab and line. The settled rule from that plan: form_menu tabs for menus you choose from, the form's own tab panel for windows you check or change.

## Q&A log

Q1 (Claude, 2026-12-01). The tabs, each alphabetical inside, only the tabs with something in them shown:
- run: start running (standing still), view current setup, and while running clear belt.
- belt (running): add items, add obstacles, add specials, clear items, clear obstacles, clear specials.
- player (running): modify ammo limits and ammo reserves (a gun drawn), modify player gold, health, inventory, lives, specials and stats, modify shield strength (a shield in use).
- settings: modify death mode, environment, footsteps, heartbeat, player difficulty, practice hints, running speed, spacing, step mode.
- autopilot: modify autopilot mode, and its difficulty under auto control.
As the shop: no back items, escape leaves the console; it reopens on the tab and line you last chose. Recommended: as listed.
The dev: "will these tabs be alplabetical? Same for the items inside it". Claude: the items yes; offered alphabetical tabs (autopilot, belt, player, run, settings). Then: "I don't like the tab name for the tab that has clear/start/view." Claude offered general, overview or actions, recommending general.
A1 (dev): "I like that. THat's it. It can go general first in the list, followed by the other tabs. The game prefferences tabs aren't exactly alphabetical either." So the tabs are general first, then autopilot, belt, player and settings (alphabetical after general), each shown only when it has something in it; the items inside each alphabetical; no back items, escape leaves; it reopens on the last tab and line, the first visit in a run on general.

Q2 (Claude, 2026-12-01). Two sections: 1. the tabs in free_console() (form_menu's add_tab() and add_item_to_tab(), the last tab and line kept, as the shop does); 2. the docks: free_runs.txt's console paragraphs by tab, and 3.4's 3rd changelog entry: "Made it so the free run console now groups its choices into tabs, like the player shop, with general first, then autopilot, belt, player and settings, instead of one long list." Recommended: as worded.
The dev asked for every tab, hidden ones too; Claude listed them (below). A2 (dev): "Yes. The game docks should be updated to outline when each item/tab appears in section 2."

## Settled design (2026-12-01)

- General, always: clear belt (running), start running (standing still), view current setup.
- Autopilot, always: modify autopilot difficulty (under auto control), modify autopilot mode.
- Belt, running only: add items, add obstacles, add specials, clear items, clear obstacles, clear specials.
- Player, running only: modify ammo limits (a gun drawn), modify ammo reserves (a gun drawn without unlimited rounds), modify player gold, health, inventory, lives, specials and stats, modify shield strength (a shield in use, on or off).
- Settings, always: modify death mode, modify environment (more than one), modify footsteps, heartbeat, player difficulty, practice hints, running speed, spacing, step mode.
- Tabs in that order (general first, the rest alphabetical), items alphabetical inside, a tab only when it has something; no back items, escape leaves; reopens on the last tab and line, a run's first visit on general.

## Sections (PLAN SETTLED 2026-12-01)

1. The tabs in free_console() (form_menu add_tab(), add_item_to_tab(), set_active_tab_silent(), selected_tab).
2. The docks: free_runs.txt's console described tab by tab, saying when each tab and item appears; the changelog's 3.4 3rd entry: "Made it so the free run console now groups its choices into tabs, like the player shop, with general first, then autopilot, belt, player and settings, instead of one long list."

## Build log

Section 1 BUILT (2026-12-01, on 64b6f25): free_console() (freerun.nvgt) builds each tab's lines with free_tab_item(labels, ids, label, id), in the settled order and conditions, then adds the tabs with m.add_tab() written out one by one (general, autopilot, belt only with lines, player only with lines, settings) and free_add_tab() putting each tab's lines in with add_item_to_tab(); m.tab_caption "Category", as the shop's (already in the language files). No back item: escape leaves. It reopens on free_console_tab (the tab's name, new, reset with free_console_focus for a new free run or a replay) and that tab's free_console_focus line (m.set_active_tab_silent(), run(focus, focus < 0, focus >= 0): the tab's name spoken when there's no last line in it, else just the line); a tab not shown now falls back to general. build/lang_template.py reads free_tab_item()'s third argument (CALLS), so the console lines stay in the template; it gained general, player and settings (autopilot and belt were already there), the rest only reordered; english.lng synced.
- Test 1a passed (standing still: general, autopilot and settings, no back items, escape closes).
- Test 1b passed (running: all five tabs with their lines).
- Test 2a passed (reopens on the last tab and line).
- Test 2b passed (after clear belt, back on general with its name spoken). All of section 1's tests passed (2026-12-01).
