---
name: project_mini_demo_plan
description: COMPLETE (2026-12-11, 5.0's 2nd and 3rd entries, 3 sections): minigame demos, the practice demo's autopilot playing a minigame's level 0 before your turn at level 1, skip minigame demo in the pause menu; a todo item from Claude's 5.0 suggestions; Q&A log
metadata:
  type: project
---

Status: COMPLETE (2026-12-11), 5.0 at 3 of 20. Section 1 built: mini_scale_level() in every formula, mini_start() at level 0 for a demo, mini_pass() counting the demo's 5 and paying nothing, mini_demo_handover() from practice_demo_end() (level 1, health, reset_weapons(), easy's start speed and the speed-up clock, "Your turn." in the status buffer), Shift+L, Y and the records silent for a demo, the demo question after standard or hardcore in menu.nvgt. The retry question is held back for minigames until Section 2. PASSED (2026-12-11, dev: "section 1 fully passed. it worked."); replays keep showing the demo, as restarts do, the dev raising nothing. Section 2 built (after 9d9ae66): the setting renamed, the retry question back for minigames (Yes keeps level 0), skip minigame demo in the pause menu, a minigame replay clearing practice_demo_wanted in menu.nvgt. PASSED (2026-12-11, dev: "section 2 passed. I manually tested it."). Section 3, docks, written (after 5ddc1e8): the two changelog entries, mini_runs.txt's being shown what to do, practice_runs.txt and readme.txt naming the renamed setting, the todo item finished, the language template refreshed. COMPLETE, 5.0 at 3 of 20.

From Claude's 5.0 mini run suggestions ([[project_suggestions]], 4): the dev liked minigame demos and had it added to the todo list ("Add demos to the minigames, where you can watch a game being played for a while before it's your turn, as practice demos do."), then asked how it would work.

The code today: practice_demo.nvgt (practice_demo_wanted, practice_demo_active, practice_demo_check() waiting until you're safely past, practice_demo_skip() from the pause menu, "Watch how it's done." and "Your turn."), asked by choose_practice_demo() in menu.nvgt ("Would you like to be shown what to do first?", Yes then No, cursor on No), the autopilot at none so it never fails, a Game tab setting for retry options after a demo. minirun.nvgt: mini_level starts at 1, every mini_level_obstacles (5) cleared raises it and pays; most scaling reads mini_level - 1 (strength, spacing, speed-ups, ladder rungs, wrench turns, code digits, hovers, beats, doubling).

## Q&A log

Claude's outline (2026-12-11): after the game and standard or hardcore, practice's question; on Yes the autopilot plays at none with your keys off; one level, 5 obstacles; "Your turn." once safely past; the demo's obstacles earn nothing and set no record; skip in the pause menu, restart shows it again, the retry options setting applies. Open point: the hand-over, recommended as counts reset and the belt carrying on.

Dev: "I completely agree. The pause menu would say skip minigame demo. Also, is it possible for it to not play at level 1? It would be cool if it played at level 0. on level 1, you do the minigame yourself."
Settled: the pause menu item is "Skip minigame demo".
Claude: yes. The demo is level 0; its 5 obstacles take you to level 1, which is where your turn starts, so the hand-over reset falls out of the level counter itself. Level 0 plays with level 1's values: every scaling formula reads a scale level of at least 1 (mini_level - 1 would go to -1 at level 0, making things easier than level 1, fewer rungs or digits than the first level, even below the minimum), so what you watch is exactly what you'll face. Level 0 pays no gold, counts no obstacles toward records, and reaching level 1 says "Your turn." in place of "Level 1 reached". Shift+L during the demo says level 0 of the win level.

Q1 (level 0's values): level 0 plays exactly as level 1 does, same speed, strength and spacing, so the demo shows what your turn brings? Recommended over level 0 being easier. Dev: "THat works. Also shift L will not work in minigame demos." Settled: level 0 plays with level 1's values (a scale level of at least 1 for every formula); Shift+L does nothing during a minigame demo (no "Level 0 of N" line after all).

Q2 (Y in a demo): Y does nothing during a minigame demo too, since the demo earns nothing, the same as Shift+L? Recommended over it saying 0 earned and your saved total. Dev: "agreed." Settled: Y does nothing during a minigame demo.

The code today for the demo's end: practice_demo_end() (practice_demo.nvgt), with the Game tab's "Show retry options after a practice demo" (show_demo_options) on, pauses and asks "Would you like it shown again?" Yes, No, Cancel: Yes plays another round of the demo, No hands over, Cancel leaves for the game menu.

Q3 (retry options): minigame demos ask the same question at their end, Yes playing level 0 again, through the same one setting renamed "Show retry options after a practice or minigame demo"? Recommended over a second checkbox. Dev: "agreed. have a shaired setting for both. show retry options after a minigame or practice demo for example." Settled: one shared setting, renamed "Show retry options after a minigame or practice demo"; a minigame demo's Yes plays level 0 again.

Q4 (when it's asked): "Would you like to be shown what to do first?" every time you start a minigame, as practice asks every time, right after standard or hardcore (or after the game itself while hardcore isn't open), the cursor on No, escape stepping back silently? Recommended. Dev: "agreed." Settled; choose_practice_demo() serves both.

Q5 (a fresh start at your turn): at "Your turn.", your health, weapons and ammo are set back to the game's start (full health, the game's first weapon drawn as a practice demo hands it back, guns full), so nothing the demo did carries into level 1? Recommended. Dev: "agreed." Settled. The belt's speed-up clock and the pass sound's climb start over at your turn too, and the game's records (time, obstacles, gold) count from there.

## The settled plan

Section 1, the demo itself:
- minirun.nvgt: a scale level of at least 1 read by every formula in place of mini_level; a demo game starts at mini_level 0, pays nothing and keeps no records; its 5th obstacle takes you to level 1 with "Your turn." in place of "Level 1 reached", then the fresh start (full health, the game's start weapon drawn, guns full, the speed-up clock, the pass sound's climb and the game's time from zero).
- practice_demo.nvgt: the demo state shared by both modes, the autopilot at none, your gameplay keys off; Shift+L and Y silent during a minigame demo.
- menu.nvgt: choose_practice_demo() asked after standard or hardcore (or after the game while hardcore isn't open), every time, cursor on No, escape stepping back silently; restart run shows the demo again.

Section 2, retry and skip:
- The shared setting renamed "Show retry options after a minigame or practice demo"; at a minigame demo's end, Yes plays level 0 again (the level held at 0), No hands over, Cancel leaves.
- pause_menu.nvgt: "Skip minigame demo" in a minigame demo, as skip practice demo is in a practice one.
- Replay after a game ends (the question after a win or death) clears the demo choice, so it goes straight to level 1; restart run in the pause menu still shows the demo again, as practice's does. The dev asked what the replay point was, then how practice demos work (restart run shows it again, a practice death sets you down without it, the game menu forgets the choice), then for a recommendation: replay skips it (you've seen it and played), restart keeps it (often used mid-demo, matching practice). Dev: "I agree with that."

Section 3, docks only ([[feedback_docks_last_section]]): the changelog entries, mini_runs.txt, wherever the settings document names the retry setting, the language template.

Proposed changelog entries, newest on top:
- Added minigame demos, so you can watch a minigame being played at level 0 before your own turn starts at level 1, with skip minigame demo in the pause menu.
- Made it so show retry options after a practice demo, in the game tab of the settings menu, is now called show retry options after a minigame or practice demo, and works for both.

Status: SETTLED (2026-12-11), 3 sections, waiting for the dev to commit it.
