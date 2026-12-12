---
name: project_mini_totals_achievements_plan
description: COMPLETE (2026-12-11, 5.0's 4th to 6th entries, 5 sections, 3 entries, 43 achievements, a minigame statistics menu with 16 tabs): the todo list's two open items as one plan, minigame totals in lifetime statistics' minigames tab and achievements for the minigames; Q&A log
metadata:
  type: project
---

Status: COMPLETE (2026-12-11), 5.0 at 6 of 20. The plan was committed (55f8795). Section 1 built: mini_gold_total (saved, added in mini_pay() and the win payout, cleared with the records), mini_total_played(), mini_total_wins(hardcore_only), mini_games_won(hardcore_only), mini_highest_level(), mini_total_lines(in_copy) with copy wording (minigames played, minigames won in all, minigames won in hardcore, different minigames won, gold coins earned in minigames, highest minigame level reached), added before the minigame records in lifetime_stat_lines(). Both tests PASSED (2026-12-11: the six totals in the copy; the gold total and games played growing after a game). Section 2 built (after ef0fe0e): scope mini accepted, skipped by check_achievements(), read by achievement_progress() and the progress line through mini_stat_value() (stats mini_win_<id>, mini_hardcore_win_<id>, mini_games_won, mini_hardcore_games_won, mini_wins, mini_played, mini_gold, mini_best_level; a game's win counting any way, hardcore wins too) with mini_stat_unit(); check_mini_achievements() at the end of mini_end_records(); the achlife sound; the minigame achievements item in the achievements menu (its intro and empty dialog), achievement statistics' Complete and Incomplete tabs and the copy's achievement lines. PASSED (2026-12-11, dev: "The game still runs, so passed."); the choice of a game's plain win counting a hardcore win too was not settled after all: the dev asked what was meant, then: "Next time, if you make a choice for me, please ask yes or no if I want to change it." ([[feedback_ask_about_my_choices]]). Asked as a yes or no. Dev: "No. I'll leave it." Settled: a hardcore win counts for a game's plain win achievement too. Section 3 built (after f73979e): the 43 entries appended to achievements.ini (ids mini_win_<game>, mini_hardcore_win_<game>, mini_won_1/5/10/15, mini_hardcore_won_15, mini_wins_25/50, mini_played_10/50/100, mini_gold_10000/100000, mini_level_20; scope mini), the approved names, descriptions and hints word for word, checked by script against every existing achievement and minigame name; 268 in all, 88 hidden. The packed config.srf needs recompiling from manage game data. PASSED (2026-12-11, dev: "I tested this myself. I saw all the new achievements."). Section 4 built (after 2fb7572): the minigame statistics item after lifetime statistics (left out until mini run opens while locked items are hidden), build_minigame_tabs() with general (mini_total_lines()) then a tab per open game named as the minigame menu names it (mini_game_names), its records' lines; lifetime's minigames tab and open_stat_item()'s mini_ branch removed. Correction found while building: the setting is the Menu tab's show locked items (show_locked_items, dec.nvgt), OFF by default, and off HIDES locked items; Claude had told the dev in Q11 that by default all 16 tabs show, the reverse. Built to the setting as the minigame menu uses it; put to the dev as a yes or no. The dev asked whether that hides the minigame achievements item too (no, it always shows), whether the statistics item should hide (Claude: yes, before mini run it would hold only zeros and Razor's Edge), and what happens by default; Claude offered hiding the achievements item the same way. Dev: "Okay, in that case, you can leave the minigame ach item should stay as is." Settled: the statistics item and locked games' tabs follow show locked items as built; the minigame achievements item always shows. Open: the tabs are named as the minigame menu names them ("Razor's Edge"), where the other statistics tabs are lowercase; asked as a yes or no. The dev asked if that was consistent; Claude checked every add_tab() in the code, all lowercase. Dev: "yes." to lowercase: mini_game_names[g].lower(). Found: the minigame names aren't in template.lng at all (built from an array the script can't read), so neither form was translatable; a gap for the minigame menu too, flagged. Claude offered adding the 15 names to the template by hand in Section 5; dev: "yes." Then found: build/lang_template.py rewrites template.lng in full every run, so hand-written lines would vanish at the next refresh. Asked instead (yes or no): teach the script to read named string arrays (mini_game_names, each name and its lowercase tab form) as part of Section 5. Dev: "that's good." Settled: Section 5 adds an array scan to build/lang_template.py for mini_game_names, each name as written and lowercased. Section 4 PASSED (2026-12-11, both tests: the menu with general and lowercase game tabs; lifetime without its minigames tab). Section 5, docks, written (after 0c27b31): the three changelog entries; statistics.txt (a Minigame statistics section in place of Mini run records, lifetime at seven tabs), achievements.txt (minigame achievements, no names), mini_runs.txt (records in minigame statistics, minigame achievements); both todo items finished, the open section back to its placeholder; build/lang_template.py NAME_ARRAYS and scan_name_arrays() reading mini_game_names, each name as written and lowercased; the template refreshed, 221 lines added (the 43 achievements, the 30 names, the new menu text). COMPLETE, 5.0 at 6 of 20.

The dev, 2026-12-11: "I want to do both of the todo entries, but as one plan with sections." The todo items, from Claude's 5.0 suggestions 1 and 5 ([[project_suggestions]]):
- "Add achievements for the minigames, for each game on its own and for how you do across all of them, with some kept hidden until you earn them."
- "Add a general section to the minigames tab of your lifetime statistics, with totals across every minigame, such as games played, games won, gold earned and your highest level."
Claude's suggestion detail (not in the todo list, which never spoils achievements): per game, winning it and winning it in hardcore; across games, win 5, 10 or all 15, reach level 20 in any game; some hidden. Totals: games played, games won, wins in hardcore, gold earned in minigames, highest level anywhere.

The code today:
- Records (minirun.nvgt): per game, four ways (classic standard, classic hardcore, rhythmic standard, rhythmic hardcore, mini_slot()): mini_played, mini_wins, mini_best_level, mini_best_cleared, mini_best_gold, saved in saves/game.srf as mini_<record>_<game>_<way> (savefuncts.nvgt), counted by mini_end_records() as a game ends, cleared with the hardcore records. No total of gold earned in minigames is kept; player_coins and coins_earned don't separate it.
- Lifetime statistics (stats_menu.nvgt build_lifetime_tabs()): the minigames tab holds only the 15 game names, enter opening one's records (open_stat_item(), "mini_<g>").
- Achievements (achievements.nvgt, data/config/achievements.ini, 225 entries): stat, threshold, scope, hidden, name, description, hint. Scopes: lifetime (155), session (48), rhythm (7), rhythm_total (5), timed (5), hardcore (5); timed, hardcore and rhythm ones are checked as their runs end through their own *_stat_value(). None for minigames. Achievement statistics' tabs group session and lifetime.

## Q&A log

Q1 (where the totals go): the totals as plain lines at the top of the minigames tab, before the 15 game names, such as "games played, 42", so you hear them first without opening anything? Recommended over a "general" item that opens its own list. Dev: "What about a general item? I mean it would be a submenu inside the minigame tab." Claude: it fits the tab better than first thought, since every line there already opens a list; a "general" item first, before the 15 games, opening the totals the same way a game opens its records, with an intro such as "General minigame records menu."; asked the dev to confirm. The dev asked what was less consistent; Claude: its own plain lines, the only lines in the tab that open nothing. Dev: "Ah okay. In that case. We can do it that way as I said." Settled: a "general" item first in the minigames tab, opening the totals.

Q2 (the totals' lines): in this order: games played; games won; games won in hardcore; minigames won, as "4 of 15", counting each game once; gold coins earned in minigames; and highest level reached, with the game it was in, such as "level 23, in sky climber". All counted across every way of playing (classic, rhythmic, standard, hardcore). The gold total is new and starts at 0 for everyone, since minigame gold was never kept apart; the rest come from the records already saved, so they're right from the first look. Recommended. Dev: "agreed" Settled, a new saved mini gold total added to game.srf, counted as minigame gold is paid and cleared with the records.

Q3 (each game's own achievements): two per game, 30 in all: win it, and win it in hardcore, either steps; checked as a game ends, through a new "mini" scope as hardcore and timed ones have, and announced as dialogs before the results, as other end-of-run achievements are. Recommended. Dev: "I agree. 30 aches is good" Settled.

Q4 (across games, 13): minigames won (each game once) 1, 5, 10 and all 15; all 15 won in hardcore; games won in all 25 and 50; games played 10, 50 and 100; gold coins earned in minigames 10,000 and 100,000; and level 20 reached in any minigame. All read from the totals of Q2, so they match the general list. Level 25 or 30 left out, since a game ends at its rolled win level, 10 to 30, so a high level would depend on luck. Recommended. Dev: "agreed" Settled: 43 minigame achievements in all, 268 in the game.

Q5 (which are hidden): the hidden achievements plan ([[project_hidden_achievements_plan]]) hid the 22 tied to modes that open later, and the 50 mishaps. Mini run opens later too, so that rule taken strictly hides all 43, which leaves a whole mode with nothing visible to aim for. Claude recommends hiding the 16 hardcore ones (each game's hardcore win and all 15 in hardcore), since hardcore minigames open later still, and showing the other 27 as goals. Dev: "agreed" Settled: 16 hidden, 27 shown.

The code today for groups: achievement_in_group() (achievements_menu.nvgt) puts session, timed, rhythm and hardcore scopes in the session group, lifetime and rhythm_total in the lifetime group; the achievements menu lists session and lifetime achievements, and achievement statistics' complete and incomplete tabs hold the same two groups.

Q6 (where they're listed): a third group, minigame achievements, after session and lifetime in the achievements menu and in both achievement statistics tabs, holding all 43, rather than folding them into lifetime's 160 (each is a lasting record, so lifetime would be their natural home otherwise)? Recommended. Dev: "do you mean a minigames tab?" Claude: not a tab, a third item where the two groups are listed. Dev: "Oh I get it, so a menu item called minigame achievements." then "that works." Settled: a minigame achievements item in the achievements menu and in achievement statistics' Complete and Incomplete tabs.

Q7 (names, batch 1 of 3, the 15 wins): names checked against every achievement and minigame name; each described "Win <game>." with a hint naming actions, never keys ([[feedback_no_key_names_in_hints]]). Shown to the dev for approval. Found while checking: two achievements are both named Marathon (steps 100,000 lifetime, and a rhythmic one), flagged to the dev. Dev: "yes." Batch 1 APPROVED (name, game, hint; description "Win <game>."):
1. Edge Walker, Razor's Edge: Every spike swings on its own, so listen for its warning before you jump.
2. Bomb Squad, Blast Radius: A mine's ticking tells you how close it is, so jump when it's right in front of you.
3. Duck and Cover, Steel Barrage: Get down early, since a missile flies in faster than the belt moves.
4. Circuit Breaker, Short Circuit: A switch can be pressed on any warning, so there's no need to wait for the last one.
5. Herd Tamer, Wild Stampede: One clap scares a whole herd, as long as it comes in time.
6. Exterminator, Bug Hunt: Stay down until the insect is close enough to swat.
7. Wall Crusher, Brutal Breakthrough: Start hitting a wall as soon as it's in reach, since tougher walls take longer to break.
8. Peak Performer, Sky Climber: Keep your hands moving at a steady pace, as a ladder won't wait for long.
9. Battering Ram, Crash Course: Your furthest reaching weapons give you the most time on each door.
10. Master Key, Swift Locksmith: Pick up every key and small paper, since each door needs its own.
11. Leak Proof, Leak Patcher: Turn the wrench at a steady pace, as a rushed turn slips as surely as a slow one.
12. Dodge Master, Quick Swerve: When two barriers come side by side, the open lane is the only safe one.
13. Eye of the Storm, Fierce Gust: Keep track of which lane a wind is drifting toward, not just where it is now.
14. Road Warrior, Road Rage: A vehicle drifts toward your lane, so shoot it or step aside before it gets there.
15. Sky Hunter, Takedown: Jump to hit a hovering helicopter, and be out of its lane when it lands.

Q8 (names, batch 2 of 3, the 15 hardcore wins, hidden; description "Win <game> in hardcore."): shown to the dev. Dev: "that works." Batch 2 APPROVED:
1. Steel Nerves, Razor's Edge: With no warning notes, the spike's own swing is the only cue you get.
2. Defused, Blast Radius: Without warnings, count on the mine's ticking alone to time your jump.
3. Iron Dome, Steel Barrage: A missile's own sound is all you'll hear, so crouch the moment it starts closing in.
4. High Voltage, Short Circuit: Listen for the field's hum, since no warning tells you when it's in reach.
5. Beast Master, Wild Stampede: The herd's own calls are your only warning, so clap as soon as they're close.
6. Hive Breaker, Bug Hunt: Every sting hurts twice as much, so get down early and stay down.
7. Unstoppable Force, Brutal Breakthrough: Walls are twice as tough, so keep swinging from the moment one is in reach.
8. Peak Conqueror, Sky Climber: A fall hurts twice as much, so never let a rung's time run out.
9. Siege Breaker, Crash Course: Doors are twice as tough, so your strongest weapon is worth the switch.
10. Vault Breaker, Swift Locksmith: Codes grow longer in hardcore, so read your paper before the door is close.
11. Counterclockwise, Leak Patcher: In hardcore, every pipe turns the other way round.
12. Untouchable, Quick Swerve: Barriers come closer together, so be ready to switch lanes again straight away.
13. Hurricane Rider, Fierce Gust: Every wind hits twice as hard, so don't let one catch you.
14. Highway Legend, Road Rage: Vehicles are twice as tough, so start shooting the moment one is in reach.
15. Flying Ace, Takedown: Helicopters are twice as tough, so every jump needs to count.

Q9 (names, batch 3 of 3, the 13 across games): shown to the dev. Dev: "that works." Batch 3 APPROVED (name: description. hint):
1. Game On: Win a minigame. Start with the first minigame, where you only have to jump.
2. Well Rounded: Win 5 different minigames. Each new minigame opens as you play, so keep moving down the list.
3. Jack of All Trades: Win 10 different minigames. Each game tests one skill, so practice the obstacle first if one keeps beating you.
4. Grand Champion: Win all 15 minigames. Every minigame counts once, however you step.
5. All-Star Legend (hidden): Win all 15 minigames in hardcore. Every minigame counts once in hardcore, however you step.
6. Serial Winner: Win 25 minigames. Winning the same minigame again counts every time.
7. Trophy Cabinet: Win 50 minigames. Your favorite minigame can carry you a long way here.
8. Game Night: Play 10 minigames. Every game counts, whether you win, lose or quit.
9. Arcade Regular: Play 50 minigames. (Game Night's hint.)
10. Arcade Legend: Play 100 minigames. (Game Night's hint.)
11. Prize Money: Earn 10,000 gold coins in minigames. Hardcore pays twice the gold, and a win doubles everything you've earned.
12. Grand Prize: Earn 100,000 gold coins in minigames. (Prize Money's hint.)
13. Level Headed: Reach level 20 in any minigame. Only minigames whose last level is 20 or more can get you there.

## The settled plan

Section 1, the totals:
- minirun.nvgt: a saved mini gold total (saves/game.srf, savefuncts.nvgt), added wherever minigame gold is paid (mini_pay() and the win's payout), cleared with the minigame records; total functions over the records: games played, games won, games won in hardcore, minigames won and minigames won in hardcore (each game once, of 15), highest best level with its game.
- stats_menu.nvgt: a "general" item first in the minigames tab, opening the six lines (games played; games won; games won in hardcore; minigames won, "4 of 15"; gold coins earned in minigames; highest level reached, "level 23, in sky climber") with an intro such as "General minigame records menu."; the same lines in lifetime statistics' copy and export, before each game's records.

Section 2, the achievement engine:
- achievements.nvgt: a "mini" scope accepted, read through mini_stat_value() (minirun.nvgt): each game's win and hardcore win (any steps), the across-games totals; checked as a game ends from mini_end_records(), after its records, never for a game left during its demo, announced as the end-of-run dialogs before the results; earned ones already met (a game won before this version) unlock at the end of the next minigame.
- achievements_menu.nvgt: a "mini" group in achievement_in_group(); a minigame achievements item after lifetime in the achievements menu, and in achievement statistics' Complete and Incomplete tabs (stats_menu.nvgt) with its counts.

Section 3, achievements.ini: the 43 entries above (scope mini, hidden true on the 15 hardcore wins and All-Star Legend), after the existing 225, 268 in all.

Section 4, docks only ([[feedback_docks_last_section]]): the changelog entries; statistics.txt and mini_runs.txt (the general item); achievements.txt (the minigame group, never naming one, [[feedback_no_achievement_spoilers]]); both todo items finished; the language template refreshed.

Proposed changelog entries, newest on top:
- Added 43 achievements for the minigames, some hidden until you earn them, listed under minigame achievements in the achievements menu and your achievement statistics.
- Added a general item to the minigames tab of your lifetime statistics, with totals across every minigame, such as games played and won, gold coins earned in minigames and your highest level.

Status: SETTLED (2026-12-11), 4 sections, waiting for the dev to commit it. Reopened before the commit for the change below.

## Minigame statistics menu (added 2026-12-11, before the plan was committed)

The dev: "Please save the docks for section 5. I have something in mind for section 4. I was thinking that we would have a menu called minigame statistics after lifetime statistics. in this menu, we could have 16 tabs. One for general, and 1 for each minigame. What do you think?"
Settled: docks move to Section 5.
Claude: a better fit than the general item: show_stat_tabs() (stats_menu.nvgt) already builds a tabbed reader from a builder, so a build_minigame_tabs() gives a General tab with the six totals and a tab per game holding its records' lines straight away, no Enter needed, where today each game's records sit one Enter deep in lifetime's minigames tab. 16 tabs is many to arrow through, but they follow the minigame menu's order (practice's), so they're where a player expects.

Q10 (lifetime's minigames tab): the new menu replaces it, so lifetime statistics loses its minigames tab and the general item of Q1 becomes the new menu's General tab; minigame records stay in lifetime statistics' copy and export as today? Recommended. Dev: "That works." Settled.

Q11 (locked games): the Menu tab's hide locked items setting ([[project_hide_locked_items_plan]]) applies here too: while it's on, the minigame statistics item is left out until mini run opens, and a locked minigame's tab is left out until it opens; while it's off (the default), all 16 tabs show, a locked game's at zero. Recommended. Dev: "I completely agree." Settled, through mini_mode_unlocked() and mini_game_open() (minirun.nvgt), the checks the minigame menu uses (Claude had called it mini_game_unlocked() in chat).

## The settled plan, as revised (supersedes the 4-section layout above)

Section 1, the totals: the saved mini gold total (saves/game.srf), added wherever minigame gold is paid and cleared with the minigame records; total functions over the records (games played, won, won in hardcore, minigames won and won in hardcore each once of 15, highest best level with its game); the totals added to lifetime statistics' copy and export, before each game's records.

Section 2, the achievement engine: the "mini" scope through mini_stat_value(), checked from mini_end_records() after the records (never for a game left during its demo), announced as end-of-run dialogs; the "mini" group in achievement_in_group(); the minigame achievements item in the achievements menu and in achievement statistics' Complete and Incomplete tabs.

Section 3, achievements.ini: the 43 approved entries, 16 hidden, 268 in all.

Section 4, the minigame statistics menu: an item after lifetime statistics in the statistics menu, opening show_stat_tabs() with a build_minigame_tabs(): a General tab with the six totals (games played; games won; games won in hardcore; minigames won, "4 of 15"; gold coins earned in minigames; highest level reached, "level 23, in sky climber"), then a tab per game in the minigame menu's order with its records' lines; lifetime statistics' minigames tab and the "mini_" ids in open_stat_item() removed; with hide locked items on, the item left out until mini run opens and a locked game's tab until it opens.

Section 5, docks only ([[feedback_docks_last_section]]): the changelog entries; statistics.txt and mini_runs.txt (the new menu, the records' move); achievements.txt (the minigame group, never naming one); both todo items finished; the language template refreshed.

Proposed changelog entries, newest on top:
- Added a minigame statistics menu after lifetime statistics, with a general tab of totals across every minigame, such as games played and won, gold coins earned and your highest level, and a tab for each minigame's records, which move there from lifetime statistics.
- Added 43 achievements for the minigames, some hidden until you earn them, listed under minigame achievements in the achievements menu and your achievement statistics.

Dev: "I think we will need 3 change log entries, not 2. Also add the minigame stat menu to my todo list." Added to the todo list: "Add a minigame statistics menu after lifetime statistics, with a general tab and a tab for each minigame's records." Three entries, newest on top in build order:
- Added a minigame statistics menu after lifetime statistics, with a general tab of totals across every minigame, such as games played and won, gold coins earned and your highest level.
- Made it so each minigame's records now have their own tab in the minigame statistics menu, instead of the minigames tab of lifetime statistics.
- Added 43 achievements for the minigames, some hidden until you earn them, listed under minigame achievements in the achievements menu and your achievement statistics.
Open: the todo list's earlier general section item now describes the old idea (a general section in lifetime's minigames tab); asked the dev whether to remove it, since the new item covers it. Dev: "yes" Removed; the todo list holds the achievements item and the minigame statistics menu item.

Status: SETTLED again (2026-12-11), 5 sections, waiting for the dev to commit it.
