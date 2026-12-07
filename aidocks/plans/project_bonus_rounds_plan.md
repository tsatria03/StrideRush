---
name: project_bonus_rounds_plan
description: COMPLETE (2026-12-06, 4.0's 16th to 19th entries, 5 sections): bonus rounds in endless runs, top speed, items only, by hand, after real doors then on a timer; a player's request; Q&A log
metadata:
  type: project
---

# Bonus rounds plan

The todo item (the dev, from a player's request): "Add mini bonus rounds where you go at top speed, and collect as many items as you can for up to 30 seconds." The dev (2026-12-06): "I want to plan the bonus round. This is a player request from smeone else."

## Facts

- Sounds ([[project_unused_sounds]]): main/misc/global/bonusget.ogg plays when a bonus round starts, bonuspass.ogg when it's over.
- Real doors come at speed marks every door_section_ms (spawner.nvgt), so getting through one is a natural milestone; endless runs count difficulty unlocks by them.
- Items on the belt: ammo packs, gold packs, keys, steel shields, life capsules, health potions, hand gliders, hand teleporters (free_item_ids); the item helper picks up your lane's.
- Each level has a top speed (difficulty_top_step_times: easy 200 ms up to chaos 50).

## Q&A log

Q1 (Claude): when one happens: only in endless runs (classic and rhythmic, standard and hardcore), with a chance after you get through a real door (bonus_round_chance, 25 percent), never two in a row back to back, and never in practice, timed or free runs (a free run's console could add one later). Recommended.
A1 (dev): "They just said they wanted one in general, but told me to figure out how it could work myself." The dev's draft: "I was thinking every 1 to 2 minutes at first, but perhaps tying it to doors might be a better idea. Also, when it happends, it will announce it in a buffer with the sounds. Same for when it's over, and how many items you manage to collect. Your footsteps and heartbeat will be automaticly silenced in that area, and come back when it's done. The min time should be 10 seconds in the config, and the max time is 60." "We can add this to free runs in one of the building sections." "I agree. Endless runs only." So: endless runs only (free runs added in a later build section); the real door trigger; spoken start and end lines with bonusget and bonuspass, the end saying how many items you collected; footsteps and heartbeat silent during it.
Q2 (Claude): the length: each round lasts bonus_round_time, 30 seconds by default, which modes.ini allows from 10 to 60 seconds. Recommended over a random length between a min and a max.
A2 (dev): "I meant a fixed length, not a random 1." So bonus_round_time=30 seconds, 10 to 60 in modes.ini.
Q3 (Claude): during the round: the belt jumps to the level's top speed (easy 5 steps a second up to chaos 20) and goes back to where it was after; the belt is cleared of what was coming and only items come, in random lanes, about one every few steps, picked up with a hand as usual (switching lanes to reach them); no obstacles, so nothing can hurt you. Recommended.
A3 (dev): "Pure belt spawned items, excluding powerups, slides and trampolines. You cannot use any helpers in this area to avoid cheating. This also means the items and helper tabs will be hidden in the shop." So: top speed, belt cleared, only items, no obstacles; every helper idle during the round (the master helpers too); the player shop hides its items and helpers tabs while one runs.
Q4 (Claude): which items: ammo packs, gold packs, steel shields, life capsules, health potions, hand gliders and hand teleporters, each an equal share, but no keys (they belong to real doors); in a hardcore run only the kinds hardcore allows (ammo packs, gold packs, hand teleporters). Everything you collect is kept, as any pickup is, which is the round's reward. Recommended.
A4 (dev): "yes."
Q5 (Claude): the lines, one sentence each, in the misc buffer, with the sounds: at the start bonusget and "Bonus round, collect as many items as you can in 30 seconds." (the round's length), and at the end bonuspass and "Bonus round over, you collected 12 of 20 items." (of those that came), "1 item" for one. Recommended.
The dev asked whether "12 of 20" needs a cap. Claude: no cap; the total comes from the round's length and the item spacing; spacing by time keeps counts the same on every level (one a second, 30 in a 30-second round), while higher levels stay harder since items pass faster. A5 (dev): "Yes." So bonus_item_gap=1000 ms, and the lines as proposed.
Q6 (Claude): the trigger: after you get through a real door, a bonus_round_chance of 25 percent (0 to 100 in modes.ini, 0 never); the speed-ups pause during the round, and after it the belt is cleared again and spawning starts fresh from you at your old speed, so no obstacle is waiting right at the end. Recommended.
A6 (dev): "That works." The dev asked whether items are collected by hand or automatically; Claude recommended hands (the skill, a hand's window is at least half a second at any speed, helpers already off for the same reason). The dev: "yes".
Q7 (Claude): statistics and achievements: bonus rounds played and bonus items collected (session and lifetime, the items also counting as picked up as usual), and the best bonus round, the most items collected in one; achievements: Bonus Hunter (play 10 bonus rounds), Sticky Fingers (collect 20 items in one bonus round), Clean Sweep (collect every item in a bonus round), Treasure Trove (500 bonus items over all your runs). Recommended.
A7 (dev): "I like that."
Q8 (Claude): rhythmic steps: during the round your stepping pauses and the belt carries you, as on a slide, since the footsteps are silent and the speed is the level's top; your steps start fresh after it. Recommended.
A8 (dev): "yes" (after asking whether it lets you take a break from moving yourself: yes, the belt carries you, hands and lanes still work).
Q9 (Claude): free runs: a console choice in the belt tab, start bonus round, only once you're running, starting one at once with the run's own speed and settings (the same rules: helpers off, items only); and the sections: 1 the round itself in endless runs with [bonus_rounds] in modes.ini (bonus_round_chance 25, bonus_round_time 30000 ms from 10000 to 60000, bonus_item_gap 1000 ms); 2 statistics and achievements; 3 free runs; 4 docs (a new bonus_rounds.txt and the documents it touches), entries and the todo item. Entries: "Added bonus rounds to endless runs, which can start after you get through a real door, taking you to your level's top speed for 30 seconds with only items on the belt, so you can grab as many as you can."; "Added bonus rounds played, bonus items collected and your best bonus round to your statistics, along with 4 achievements for bonus rounds."; "Added start bonus round to the free run console, so you can play a bonus round whenever you like."; "Added a bonus rounds section to modes.ini, where you can change how often they come, how long they last and how often items come in them." Recommended.
The dev asked what "based on doors" means. Claude: a real door at every 50 ms speed mark, about one every 50 seconds, 5 or 6 a run, a 25 percent roll after each; but doors stop at the level's top speed, so bonus rounds would stop. The dev: "I want to switch to the time based method after crossing every real door." So once the run has no more real doors to come, a roll every bonus_roll_time (50000 ms, as the doors' pace) with the same chance.
Q9 restated (Claude): as above, with bonus_roll_time=50000 (10000 to 600000) added to [bonus_rounds], and entry 1 now "Added bonus rounds to endless runs, which can start after you get through a real door, or now and then once you're past the last one, taking you to your level's top speed for 30 seconds with only items on the belt, so you can grab as many as you can."
The dev asked whether 50 seconds is when one starts; Claude: how often the chance is rolled, about one round every 3 and a half minutes at top speed on average. A9 (dev): "yes". PLAN SETTLED (2026-12-06).

## Final design

- Endless runs only (classic and rhythmic, standard and hardcore); free runs through the console (section 3). Never practice or timed runs.
- Trigger: after you get through a real door, bonus_round_chance (25 percent, 0 to 100, 0 never); once no real door is left to come (the level's top speed passed its last mark), a roll every bonus_roll_time (50000 ms, 10000 to 600000) with the same chance.
- Start: bonusget and "Bonus round, collect as many items as you can in 30 seconds." in the misc buffer (the round's length). The belt is cleared; it jumps to the level's top speed; the speed-ups pause; footsteps and heartbeat go silent; on rhythmic steps your stepping pauses and the belt carries you.
- During: only belt items, one every bonus_item_gap (1000 ms), in random lanes: ammo packs, gold packs, steel shields, life capsules, health potions and hand teleporters, an equal share each; no keys, hand gliders, powerups, slides, trampolines or obstacles; in hardcore only ammo packs, gold packs and hand teleporters. Collected by hand as usual and kept. Every helper idle (master helpers too); the player shop hides its items and helpers tabs.
- Length: bonus_round_time (30000 ms, 10000 to 60000), fixed.
- End: bonuspass and "Bonus round over, you collected 12 of 30 items." ("1 item" for one); the belt is cleared and spawning starts fresh from you at your old speed; footsteps, heartbeat and stepping come back.
- Statistics: bonus rounds played, bonus items collected (items also count as picked up), best bonus round (most items in one). Achievements: Bonus Hunter (10 rounds), Sticky Fingers (20 items in one round), Clean Sweep (every item in a round), Treasure Trove (500 bonus items over all your runs).
- Free runs: start bonus round in the console's belt tab once you're running, at once, at the run's own speed and settings.

## Entries (4.0, 14 to 17 of 20)

1. Added bonus rounds to endless runs, which can start after you get through a real door, or now and then once you're past the last one, taking you to your level's top speed for 30 seconds with only items on the belt, so you can grab as many as you can.
2. Added bonus rounds played, bonus items collected and your best bonus round to your statistics, along with 4 achievements for bonus rounds.
3. Added start bonus round to the free run console, so you can play a bonus round whenever you like.
4. Added a bonus rounds section to modes.ini, where you can change how often they come, how long they last and how often items come in them.

## Section plan (SETTLED 2026-12-06)

1. The round itself: the trigger (doors, then the timer), the start and end with their sounds and lines, the cleared belt, top speed with the speed-ups paused, the item belt (one a second, the mix, hardcore's kinds), and [bonus_rounds] in modes.ini.
2. The round's rules: helpers idle, the shop's items and helpers tabs hidden, footsteps and heartbeat silent, and rhythmic steps carried.
3. Statistics and achievements.
4. Free runs.
5. Docs: bonus_rounds.txt (new) and the documents it touches; the four entries; the todo item finished.
The dev: "You might wanna split the sections if section 1 is large." Section 1 split in two: the round itself, then its rules; five sections now.

Section 1 BUILT (2026-12-06): game/bonus.nvgt; bonus_door_passed() from finish_door_move(); bonus_update() each frame (rolls once bonus_doors_done(), a due round waits for bonus_free(), items while they can arrive before the end, the end); spawn_check() and speedup_check() wait during a round; bonus_clear_belt() gives a placed but unreached real door and its key back to the marks; bonus_item_counted() from stat_add() counts *_picked_up; [bonus_rounds] in modes.ini.
The dev: "Is it possible to add a bonus round option to the debugger? ... it will not start right away. Just like in the real door option there are 2 types". Built: debug spawn choices "bonus rounds" (an empty belt, a round 5 seconds after the start and after each round) and "bonus rounds, spread" (the full game, every door and roll bringing a round); bonus_debug from set_spawn_only(). The test value bonus_round_chance=100 went back to 25.
The dev: "Please break the 1 centince rule. It should say Bonus round! Followd by the next centence". Lines now "Bonus round! Collect as many items as you can in 30 seconds!" and "Bonus round over! You collected 12 of 27 items!"
The dev: "use exclaimmes for each centince. I mean all 4." Both sentences of both lines end in exclamation marks.
Section 1 TESTED (2026-12-06): both debug choices, bonus rounds and bonus rounds, spread.
The dev: "I just realized that hand gliders can help collect items for you if you are in the correct lanes. Disable that in the round." Added to section 2: a hand glider can't be used during a round (it stays in your inventory for after), and a round already waits until you're off any glide or slide (bonus_free()).

Section 2 BUILT (2026-12-06): helper_working() false during a round (every helper, master helpers included); the shop's buy and sell menus leave out the helpers and items tabs; a hand glider says "You can't glide during a bonus round." and stays; heartbeat_check() and the footstep stay silent; rhythm_paused() includes a round, so the belt carries you.
The dev asked whether trampolines collect items: no (a flight passes over items, neither taking nor breaking them; hands still grab), so no rule. Section 2 TESTED (2026-12-06): helpers, the shop tabs and gliders, and silence with the rhythmic carry.

Section 3 BUILT (2026-12-06): stat_keys bonus_rounds_played, bonus_items_collected, bonus_best_round (a highest, stat_highest()) and bonus_perfect_rounds (for Clean Sweep, also listed); counted at a round's end; statistics lines after air powerups; belt_step_time() keeps a round's borrowed top speed out of top_speed and its achievements; 4 achievements (217 to 221), bonus_round_20 session-scoped on the best round; their units.
The dev, testing section 3: "why are bonus rounds giving hand gliders?" Claude: they were in the agreed mix, kept for after. The dev: "Please remove them. They are useless in that area." Removed from bonus_item_kinds(); six kinds now.
Section 3 TESTED (2026-12-06): the statistics (top speed unaffected) and the achievements; the test value bonus_round_chance=100 back to 25.

Section 4 BUILT (2026-12-06): the console's belt tab has start bonus round after clear specials, once you're running and while no round is on or due; it sets bonus_due, so the round starts as soon as you're free and says its own line; bonus_update() runs in free runs with no rolls; the round's top speed is the free run's level's, or 20 steps a second with none.
Section 4 TESTED (2026-12-06): the console's start bonus round.

Section 5 BUILT (2026-12-06): bonus_rounds.txt (new); endless_runs, statistics, player_shop, hand_gliders, free_runs, rhythmic_steps and hardcore_runs updated; the four entries (4.0 at 17 of 20); the todo item finished. PLAN COMPLETE.
