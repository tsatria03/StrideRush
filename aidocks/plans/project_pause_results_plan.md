---
name: project_pause_results_plan
description: COMPLETE (2026-12-02, 3.6's 8th and 9th entries, 3 sections): the pause menu's results items grouped under a view results menu, the copy and export settings covering them; Q&A log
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

## Build log

Section 1 BUILT (2026-12-02, on 0c60446): pause_menu.nvgt: view session results, copy and export replaced by one view results item (stats_counting only), after view session statuses; new pause_results_menu(): "Results menu. You can view your session results so far, or copy or export them here.", session results, copy session results to clipboard, export session results to file, back, reopening on the item chosen. Language: 3 lines added (view results, session results, the intro), view session results dropped.
- The dev's names: the pause item stays "view session results"; its menu's intro "Session results menu. You can view your session statistics so far, or copy or export them here."; inside, "session statistics", "copy session statistics to clipboard", "export session statistics to file", back. Language synced.
- Then the confirmations: copy_session_results() and export_session_results() (results_menu.nvgt) say "session statistics" when live (the pause menu), "session results" after a death, whole sentences each.
- Then: the results menu's intro begins "Results menu.", and view session results comes before view session statuses: resume run, view session results, view session statuses, restart run, quit run.
- The dev checked the menus: "Much better. My menu tests passed." Section 1 COMPLETE (2026-12-02).
Section 2 BUILT (2026-12-02): pause_results_menu() adds copy and export only under show_copy_options and show_export_options; with both hidden, view session results calls view_session_results() directly. F2 mid-run has the Menu tab, so a change there shows the next time view session results is chosen.
- The dev's tests of section 2 passed. Section 2 COMPLETE (2026-12-02). Then the statuses intro, from "Session statuses." to "Session statuses menu. You can check where you stand in this run right now here, from your health, lives and shield to your lane, speed and heart rate."
Section 3 BUILT (2026-12-02, on 0beaeb0): readme's pause menu paragraph (view session results after resume run, its results menu, straight to the stats with copy and export hidden) and Menu tab line (the pause menu's session results covered too); statistics.txt's copy and export line (session statistics in the pause menu, session results after a death); the changelog's 8th (the results menu, wording updated to the built names: "a results menu of their own, opened with view session results right after resume run") and 9th on top. Docks, no tests. 3.6 at 9 of 10. PLAN COMPLETE (2026-12-02).
