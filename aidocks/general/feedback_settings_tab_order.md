---
name: feedback_settings_tab_order
description: In every settings tab, lists come first, then checkboxes, then buttons; a new list goes after the tab's existing lists, before any checkbox
metadata:
  type: feedback
---

Every tab of the settings window is ordered lists first, then checkboxes, then buttons, and a new control joins its own group (a new list goes after the tab's last list, before the first checkbox).

**Why:** the dev (2026-12-09), when Shown menu items was built after the Menu tab's checkboxes: "Please put this list after the menu nav list. Recall that lists always come first." The code already said checkboxes come before buttons ([[project_data_menu_setting_plan]]).

**How to apply:** when adding any control to settings_menu.nvgt, create it where its group sits in that tab (creation order is the tab order), and describe the tab in the readme in the same order.
