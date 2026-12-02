---
name: project_pause_results_plan
description: OPEN (2026-12-02, for 3.6): the pause menu's results items grouped under a view results menu, the copy and export settings covering them; Q&A log
metadata:
  type: project
---

# Pause menu results plan

Started with 3.6 at 7 of 10, after the Menu tab's "Show clear options in menus", "Show copy options in menus" and "Show export options in menus" (3.6's 7th entry, which left the pause menu alone: "we can worry about the pause menu later").

## Facts

- pause_menu() (pause_menu.nvgt) lists resume run, view session statuses (every run), restart run, then, only while stats_counting (a classic endless run), view session results, copy session results to clipboard and export session results to file, then quit run. Copy and export come back to the pause menu on the item chosen, still paused.
- After a death, after_death_menu() (results_menu.nvgt) shows the results list (if "Show session results after dying" is on), then a separate question menu with copy and export (if "Show copy and export options after dying" is on), replay run and return to game menu. Not part of this plan.
- statistics_menu() (stats_menu.nvgt) is the model: its views, then clear, copy and export, then back, reopening on the item chosen.

## Q&A log

Q1 (dev, 2026-12-02, proposing the plan): section 1 the pause menu reordered to resume run, view session statuses, view session results, copy session results to clipboard, export session results to file, restart run, quit run; section 2 the three results items under one view results item, "inside that menu, you'll have session results, copy session results to clipboard, and export session results to file. It's like the stat buttons in the game menu"; section 3 the copy and export items hideable with the other copy and export items in menus; section 4 docks, 2 changelog entries.
A1 (Claude): merge sections 1 and 2, since section 1's order only lasts until section 2 replaces those items. The pause menu: resume run, view session statuses, view results (classic endless runs only), restart run, quit run; view results opens session results, copy session results to clipboard, export session results to file and back, copy and export returning to it still paused, back or escape returning to the pause menu on view results.
The dev: "Oh good idea. Both sections 1 and 2 can be merged."

## Section plan (PLAN SETTLED 2026-12-02)

1. The pause menu reorganized (see A1): resume run, view session statuses, view results (only while stats_counting), restart run, quit run; view results a menu of session results (view_session_results()), copy session results to clipboard, export session results to file and back, reopening on the item chosen, still paused; back or escape returns to the pause menu on view results.
2. show_copy_options and show_export_options also hide view results' copy and export; with both hidden, view results opens the results list directly (see A2).
3. Docks: the readme's pause menu paragraph and statistics.txt's session results line; the changelog's 8th: "Made it so the pause menu's session results, along with copying and exporting them, are now in a view results menu of their own, the way the statistics menu holds its own." and 9th, on top: "Made it so the settings to show copy and export options in menus now cover the pause menu's view results too." 3.6 to 9 of 10. No test steps (menus); the dev checks them.

Q2 (Claude, 2026-12-02). With both copy and export hidden, view results would hold only session results and back: keep the small menu anyway, or have view results open the results list directly. Recommended: open the list directly, as a menu of one choice is an extra step for nothing.
A2 (dev): "Show the results if both of the buttons are hidden like you said." With copy and export both hidden, view results opens the results list directly. PLAN SETTLED (2026-12-02).
The dev asked whether timed runs have results: only at their end (timed and rhythmic runs both, under "Show session results after dying"), never in the pause menu, as only classic endless runs count statistics. The dev: "We do not need the pause results for the other modes." view results stays classic endless only.
