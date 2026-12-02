---
name: project_death_results_plan
description: COMPLETE (2026-12-02, 3.6's 10th entry, 3 sections): view session results in the menu after a run ends, like the pause menu's results menu, and the Game tab's after-death copy and export setting folded into the Menu tab's; Q&A log
metadata:
  type: project
---

# Death results plan

Started with 3.6 at 9 of 10, after [[project_pause_results_plan]].

## Facts

- after_death_menu() (results_menu.nvgt): in a classic endless run, the results list first when "Show session results after dying" (show_death_results, now off by default) is on, then the question menu: copy and export (under "Show copy and export options after dying", show_death_copy_export, Game tab, off by default), replay run, return to game menu. Timed and rhythmic runs show their own results lists (timed_result_lines(), rhythm_result_lines()) under show_death_results, with only replay and return after. Escape says "canceled" and returns to the game menu.
- The pause menu's view session results (pause_menu.nvgt, pause_results_menu()): session statistics, copy session statistics to clipboard, export session statistics to file (each under the Menu tab's show_copy_options and show_export_options), back; both hidden, straight to the stats. copy_session_results() and export_session_results() take live, which picks "session statistics" (pause) or "session results" (after a death) in their confirmations.

## Q&A log

Claude suggested two 10th entries (2026-12-02): view session results in the death menu, since results after dying are now off by default and there's no other way to see them; and one set of copy and export settings, the death menu following the Menu tab's. The dev: "I think I like 1 and 2, but these could be merged features." Claude's merged shape: the death menu as view session results, replay run, return to game menu; view session results the pause menu's results menu with the run's final stats; the Game tab's "Show copy and export options after dying" removed; "Show session results after dying" kept (the stats still come up by themselves first); timed and rhythmic runs gaining view session results for their own results, which never had copy or export. The dev: "Yes, but do it in sections."

## Section plan (PLAN SETTLED 2026-12-02)

1. Classic endless runs: after_death_menu()'s question menu becomes view session results (first), replay run, return to game menu, its intro naming them; view session results opens the results menu (pause_results_menu() taking whether the run is live, so the stats are the run so far mid-run and the final ones after a death, and the confirmations say session statistics in both); show_copy_options and show_export_options cover it, both hidden going straight to the stats. show_death_copy_export removed (dec.nvgt, savefuncts.nvgt, the Game tab, reset settings); an old save's line is simply no longer read. Language synced.
2. Timed and rhythmic runs: view session results first in their end menu, opening their own results list (timed_result_lines() or rhythm_result_lines()), back to the menu on it.
3. Docks: readme.txt (the death paragraph, the Game tab line), endless_runs.txt, timed_runs.txt, rhythmic_steps.txt, statistics.txt; the changelog's 10th; 3.6 FULL at 10 of 10.

Q1 (Claude, 2026-12-02). The 10th entry: "Made it so the menu after a run ends now has view session results, which shows that run's results, and in endless runs lets you copy or export them, while the setting to show copy and export options after dying is gone, since the menu tab's copy and export settings now cover it." Recommended: as written.
A1 (dev): "Agreed." PLAN SETTLED (2026-12-02). Menus, so no test steps; the dev checks them.

## Build log

Section 1 BUILT (2026-12-02, on 7388293): show_death_copy_export removed (dec.nvgt, savefuncts.nvgt, the Game tab, reset settings). pause_menu.nvgt: pause_results_menu() became results_menu(bool live) (intro by live: so far, or from the run you just played), with open_session_results(live) (both copy and export hidden: straight to the stats) and show_session_statistics(live) (live: view_session_results(); else the final stats, "Session statistics menu. You can see the stats from the run you just played."); copy and export keep live for the content. results_menu.nvgt: after_death_menu() in a classic endless run: view session results first, then replay run and return to game menu, its intro naming them; the confirmations all say session statistics now. Language: 3 added, 6 removed (the old copy items, intro, confirmations and the Game tab label).
- The dev: view session results should only show when the results didn't come up by themselves; with "Show session results after dying" on, copy and export take its place (each unless the Menu tab hides it). Built: view_shown, copy_shown, export_shown in after_death_menu(), copy session statistics to clipboard and export session statistics to file (final stats), an intro for each case as a whole sentence.
- The dev checked it: "Much better. passed." Section 1 COMPLETE (2026-12-02).
Section 2 BUILT (2026-12-02): after_death_menu() offers view session results in a classic timed run or a counted rhythmic run whose results didn't come up first, opening timed_result_lines() ("Here are your results for this timed run.") or rhythm_result_lines() ("Here are your results for this rhythmic run."), back to the menu on it; with their results shown first, nothing in its place.
- The dev tested it by hand: passed. Section 2 COMPLETE (2026-12-02).
Section 3 BUILT (2026-12-02): readme.txt (the death paragraph, the Game tab's death settings line, the Menu tab line), endless_runs.txt, timed_runs.txt, rhythmic_steps.txt, statistics.txt; the changelog's 10th; 3.6's 1st entry trimmed of the removed copy and export setting. 3.6 FULL. PLAN COMPLETE (2026-12-02).
