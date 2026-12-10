---
name: project_data_menu_setting_plan
description: SETTLED (2026-12-09, 4.8's 8th entry, one go): a Menu tab checkable list, Shown menu items, alphabetical, in place of the four show checkboxes, adding the data menu (hidden by default), documentation menu, restart game and test speakers; Q&A log
metadata:
  type: project
---

# Data menu setting plan (Shown menu items)

Status: SETTLED (2026-12-09), waiting for the dev's commit before building. Follows [[project_data_menu_plan]].

The dev (2026-12-09): "I have one mor setting. Showing/hidding the data menu. I'm guessing it would go in the menu tab? I want it off by default. off=hidden."

## Q&A log

Q1 (Claude): a Menu tab checkbox "Show data menu in the main menu", last in the tab after "Show learn sounds in the game menu", saved in settings.srf as show_data_menu, false by default; while it's off the main menu leaves the data menu out (eight options, or six while the game checks for updates), and delete settings turns it back off like every setting; the readme's main menu count, its data menu line, its config paragraph and its user data section say to turn it on first; the entry, 4.8's 8th: "Added a setting to the menu tab to show the data menu in the main menu, hidden by default." (recommended).
The dev, before answering: "I have a much better idea. You know how there's a list for the menu nav modes? I was thinking there could be a checkable list for hiding menu items. What do you think? Example items can include the data, docks, clear/copy/export, learn sounds, etc." Claude: a good fit; the Buffer tab already uses checkable lists (create_list(..., true), space checks or unchecks); one list folds in the Menu tab's show clear, copy, export and learn sounds checkboxes, saving form controls, and their saved values (show_clear_options and the rest) stay as they are, so no save changes; show locked items stays a checkbox, being about locked choices, not menu items; the settings menu itself can never be hidden, or there'd be no way back. Q1 superseded.
Q2 (Claude): a checkable list "Shown menu items", checked meaning shown (so checking plays the enable sound and matches today's show settings), with: data menu (unchecked by default), documentation menu, learn sounds, clear options, copy options, export options (the last three unchecked by default, as now), test speakers; in place of the four show checkboxes (recommended); or "Hidden menu items", checked meaning hidden.
A2 (dev): "Put the list items in alphabetical order. Also, test speakers and restart will be included". Option (a), "Shown menu items", checked meaning shown, alphabetical (kept sorted as items are added, [[feedback_alphabetical_menus]]): clear options (off), copy options (off), data menu (off), documentation menu (on), export options (off), learn sounds (on), restart game (on), test speakers (on). It replaces the four show checkboxes, where the clear checkbox sits now.
Q3 (Claude): the entry, 4.8's 8th: "Made it so the menu tab's options to show clear, copy and export options and learn sounds are now one list of shown menu items, which can also hide the data menu, documentation menu, restart game and test speakers, with the data menu hidden by default." (recommended).
A3 (dev): "It's good." PLAN SETTLED (2026-12-09).

## One go

Code: settings_menu.nvgt's Menu tab: the clear, copy, export and learn sounds checkboxes become one checkable list, "Shown menu items" (create_list(..., true), as the Buffer tab's), its eight items alphabetical, read back into new_clear, new_copy, new_export and new_learn plus four new settings, show_data_menu (false), show_docs_menu, show_restart and show_test_speakers (true), saved and read in savefuncts.nvgt like the others, their defaults the code's so delete settings brings them back; the list from the main menu and from F2 alike, as the four checkboxes were. menu.nvgt's main menu leaves out the data menu, documentation menu, restart game and test speakers while they're hidden; the settings menu is never hidden. The language template refreshed.
Docks: the entry; the readme: the main menu's option count (now as many as are shown), the data menu line, the config paragraph and the user data section saying to show the data menu first, and the Menu tab's paragraph describing the list in place of the four show options.
