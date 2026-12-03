---
name: project_defaults_section_plan
description: COMPLETE (2026-12-02, 3.7's 2nd to 6th entries, 5 sections): a [defaults] section in modes.ini for what a run or a new save starts with; Q&A log
metadata:
  type: project
---

# Defaults section plan

Opened 3.7's planning after the ducking and practice cheer entry (3.7 at 1 of 10).

## Facts

- reset_run() (game.nvgt) starts every run: lives (starting_lives), health (player_hp), reset_player_stats() (all five at 0, playerstats.nvgt), reset_weapons() (guns gun_start_loaded and gun_start_reserve, the fist drawn by name, the sword under auto control, none in a practice run needing no weapons), clear_inventory() (empty), run_coins 0.
- weapon_names: bat, boot, club, dagger, fist, hammer, knife, sword, machine_gun, pistol; the fist is 5.
- player_coins (goldpack.nvgt) is lifetime, saved in saves/game.srf (savefuncts.nvgt), read only when the save has it; clear all progress sets it to 0 (achievements_menu.nvgt). Free and debug runs use run_coins.
- Already in modes.ini: player_hp and starting_lives under [lives], gun_start_loaded and gun_start_reserve under [weapons], shield_hp (a shield's full strength, 400) under [items].

## Q&A log

The dev (2026-12-02): modes.ini is missing useful values, wanting a separate section, drafting [defaults] with player_hp (moved), player_gold=0, player_lives (moved) and player_drawn_weapon=1 (1 to 10 in weapon order).
Claude: the fist, 5, is drawn now, not the bat; gold is lifetime, so player_gold could only be a new save's coins. Candidates: player_hp, starting_lives as player_lives, gun_start_loaded and gun_start_reserve moved; player_drawn_weapon, player_gold, a starting count per inventory item, the five starting character stats added. Left out: practice_lives and practice_shields (practice only), shield_hp (full strength, not a start), the lane. Recommended all of it.
The dev: "I'd say yes", asking what a new save means for gold, and whether shield hp is already in the file.
Claude: a new save is no saved coins yet, a first launch or after clear all progress; shield_hp is in [items] and stays there.
Claude asked whether clear all progress should use player_gold too (recommended yes).
The dev: "Lets say I set the gold to 500, that means my save would have to be cleared for it to take effect? It will not add to the todoal?"
Claude: yes as proposed, an existing save keeps its total untouched; the other shape, adding it each run, gives free gold every run. Recommended the new-save shape, asked again about clear all progress.
A1 (dev): "yes": player_gold is the coins a first launch starts with and clear all progress sets them back to; an existing total is never touched.
Q2 (Claude): which runs [defaults] covers. Recommended: endless, timed, free and debug runs; practice keeps its own practice_lives and practice_shields and starts with no extra items or stats; under auto control the autopilot still draws the sword.
A2 (dev): "yes".
Q3 (Claude): the layout: every key starts player_, one value per line (no lists): player_hp and player_lives (moved, starting_lives renamed), player_gun_loaded and player_gun_reserve (moved from gun_start_loaded and gun_start_reserve), player_drawn_weapon=5, player_gold=0, the five stats (player_attack, player_defence, player_max_health, player_max_shield_strength, player_shield_defence), and one count per belt and shop item (player_ammo_packs, player_gold_packs, player_hand_gliders, player_hand_teleporters, player_health_potions, player_life_capsules, player_safety_nets, player_steel_shields, player_trampolines), all 0; alphabetical as every section. Powerup tokens, helpers and keys left for the next question.
The dev: "Actually, I prefer that the ineventory items appear in an inventory section. What do you think?"
Claude: agreed; [inventory] (not [items], which already holds the belt's spawn rates), keys the bare item names (ammo_packs=0 and so on, no player_ prefix, the section saying whose they are); [defaults] keeps the 11 others. Asked to confirm.
The dev: "Yes. In that case the defaultssection should be renamed. What names do you suggest?"
Claude: [player] recommended, its keys dropping player_ like [inventory]'s (attack, defence, drawn_weapon, gold, gun_loaded, gun_reserve, hp, lives, max_health, max_shield_strength, shield_defence); also offered [start] and [character].
A3 (dev): "I like player." [player] and [inventory] settled as laid out. The dev: "Also isn't the life section for capsules though?"
Q4 (Claude): [lives] is "your lives and health" today (game_values.txt), holding player_hp and starting_lives with the capsule's two; [items] already holds every other item's amounts (ammo_pack_min and max, health_potion_min and max_percent, teleport times, shield_hp) beside life_capsule_chance. Recommended moving life_capsule_min_lives and life_capsule_max_lives into [items] and removing [lives].
A4 (dev): "yes": the capsule pair moves to [items], [lives] goes.
Q5 (Claude): powerup tokens, helpers and keys. Recommended: the nine shop_powerup_ids in [inventory] (golden_touch_tokens, long_crouch_tokens, moon_jump_tokens, power_crystals, quick_swings_tokens, rapid_fire_tokens, slow_motion_tokens, sturdy_shield_tokens, tough_hide_tokens), since they're inventory items; helpers left out (not inventory items, they work from the first step, reset_helpers()); keys left out (their colors come from the sound folders, keys.nvgt, so no fixed names, and they'd skip the one key per section).
The dev: "Do you mean they wouldn't be in modes.ini? Or would they be in a different section"
Claude: no starting count anywhere for helpers or keys; their existing values stay (key_reach_time in [doors], shop_helper_prices in [shop]). Offered the other shape for helpers: one line each, 0 or 1, in [player] (an owned helper from the first step). Still recommended leaving both out; asked again.
A5 (dev): "I also want the helper lines, but set it to 0." The nine tokens join [inventory] (18 lines); helpers get starting lines, all 0; keys get none.
Q6 (Claude): where the helper lines go. Recommended a [helpers] section of its own, beside [player] and [inventory], keyed by shop_helper_ids (ammo_pack_helper through powerup_helper, the _helper kept so they don't read like [inventory]'s items), each 0 or 1, rather than 11 lines in [player].
A6 (dev): "Yes. I'm guessing the powerup tokens would go in powerup_tokens?"
Claude: agreed (Claude had them in [inventory]): [powerup_tokens], like the shop's powerups tab, [powerups] already holding the powerups' own values; the nine keep their full plural names (golden_touch_tokens ... power_crystals), the crystal there too as the tab has it; [inventory] back to its 9 lines. Four new sections then: [player], [inventory], [helpers], [powerup_tokens]. Asked to confirm.
A7 (dev): "yes".
Q7 (Claude): where the four go in the file. Recommended first, before [belt], in the order [player], [inventory], [powerup_tokens], [helpers] (you, what you carry, then what works for you), since they're what a player most likely changes.
A8 (dev): "That works."
Finding (Claude): gun_start_loaded is also every gun's magazine size: reloads fill to it (weapons.nvgt), the X readout says "out of" it, and the autopilot reads it (autopilot.nvgt). gun_start_reserve is only the start (and free runs' starting reserve, free_reserve_set).
Q8 (Claude): recommended leaving gun_start_loaded in [weapons] as the magazine (a gun always starts full), only the reserve moving to [player] as gun_reserve; the other shape, a separate starting load capped at the magazine, adds a value for little.
A9 (dev): "yes": gun_start_loaded stays in [weapons]; [player] has gun_reserve (10 lines).
Q9 (Claude): the ranges. [player]: hp 1 to 100,000 and lives 1 to 1,000 (kept), gun_reserve 0 to 100,000 (kept; a start above gun_max_reserve is allowed, packs just never add past it), drawn_weapon 1 to 10, gold 0 to 1,000,000 (free_max_gold), the five stats 0 to 1,000 each. [inventory] and [powerup_tokens] 0 to 1,000 each (free_max_amount). [helpers] true or false, like the file's ladder_grab_run_up, rather than 0 or 1, all false. Recommended as listed.
A10 (dev): "Yes."
Q10 (Claude): the section plan and the changelog entry. Code variable names kept (starting_lives, player_hp, gun_start_reserve); only the ini keys change. drawn_weapon applies to practice runs that use weapons too, but only to endless, timed, free and debug runs for everything else in the four sections. Entry: "Added player, inventory, powerup tokens and helpers sections to modes.ini, setting the health, lives, gun reserves, gold, drawn weapon, stats, items, tokens and helpers you start with, while the lives section is gone, its health and lives moving to player along with the gun reserves from weapons, and its life capsule values to items, so if you changed any of these, move it to its new section."
A11 (dev): "Yes, but because we are adding several sections to the mode file. THere should be several entris." Section plan and the practice drawn weapon agreed.
Q11 (Claude): four entries, one per section, the moves in the player one (3.7 then at 5 of 10), newest on top so helpers lead:
- "Added a helpers section to modes.ini, setting which helpers you start every run but practice with, none by default."
- "Added a powerup tokens section to modes.ini, setting how many of each powerup token and power crystals you start every run but practice with."
- "Added an inventory section to modes.ini, setting how many of each item, from ammo packs to trampolines, you start every run but practice with."
- "Added a player section to modes.ini, first in the file, setting the health, lives, gun reserves, drawn weapon and stats you start a run with and the gold a new game starts with, while the lives section is gone, its health and lives moving to player along with the gun reserves from weapons, and its life capsule values to items, so if you changed any of these, move it to its new section."
The dev: "you said true/false for helpers, but what happends if you have multiple helpers? example, multiple item helpers"
Finding (Claude): helpers are inventory items with a count (specials.nvgt), never used up; each is one on or off switch (helpers_on), toggled with the use key, starting off when bought; a second of the same does nothing more. Recommended keeping true or false (one or none), since a count above 1 would promise something that doesn't happen. Whether a starting helper begins on is the next question.
The dev: "What about a colan pare for them? example, item_helper=5:false."
Claude: workable (a new count:switch line type in the loader and writer, 0 to 1,000 and true or false), but the count past 1 still does nothing, so it's two values where one choice matters: whether the helper starts on. Recommended one true or false meaning a single helper already switched on (true) or none (false), since a helper you'd have to switch on every run is what the shop already gives. Asked which.
A12 (dev): "I like the colan pares because players can purchase multiple of the same helper for what ever reason." [helpers] lines are count:switch, the count 0 to 1,000, the switch true or false, all 0:false; a switch with a count of 0 is ignored; a line not of that shape is ignored like any other.
Q12 (Claude): the helpers entry reworded: "Added a helpers section to modes.ini, setting how many of each helper you start every run but practice with, and whether it starts switched on, none by default." The other three as in Q11; on a yes the plan is settled.
A13 (dev): "Yes. Also look at simple fighter for the colan pare writer." PLAN SETTLED (2026-12-02).
Claude: SimpleFighter's closest shape is weapon.nvgt's "refchance" (80:true): string_split on ":", the first part a number, the second compared to "true"; its weapon writer joins parts with ":". Adapted strictly to modes.ini's rules: exactly two parts, the count through mode_parse() in range, the switch exactly true or false, else the whole line is ignored; written back as count + ":" + true or false.

## Section plan (SETTLED 2026-12-02, split into 5 by the dev: "please split section 1 into several sections, like4 for example. 5 is docks.")

Each code section adds its values to tuning.nvgt and the generator tables, regenerates the loader in modes.nvgt and modes.ini (the new sections first, in the order [player], [inventory], [powerup_tokens], [helpers] as they come), and ends with test steps.
1. [player]: hp, lives and gun_reserve moved in (player_hp, starting_lives, gun_start_reserve; code names kept), drawn_weapon, gold and the five stats added; [lives] removed, its capsule pair into [items]. reset_weapons() draws drawn_weapon (the autopilot's sword and the no-weapon practices kept, weapon practices included); reset_run() gives the stats outside practice; player_gold when the save has no coins and on clear all progress.
2. [inventory]: the nine item counts, given in reset_run() outside practice, after clear_inventory().
3. [powerup_tokens]: the nine token and crystal counts, given the same way.
4. [helpers], and steel_shields in [inventory] as count:switch too: the new mode_count_switch() line type (count:switch, after SimpleFighter's refchance, strict), the eleven helpers given the same way, set_helper() for a true switch with a count above 0.
5. Docks: game_values.txt (the four sections first, the colon pair explained, Lives gone, Items and Weapons updated), the changelog's four 3.7 entries (3.7 at 5 of 10); plan COMPLETE.

## Build log

Section 1 BUILT (2026-12-02, on 9d71b37): tuning.nvgt start_weapon (5), start_gold and start_attack, start_defence, start_max_health, start_max_shield, start_shield_defence (0); the generators map ini keys to code names (modes_table.py's VAR: hp, lives, gun_reserve, drawn_weapon, gold and the stats); [player] first in modes.ini, [lives] gone, its capsule pair in [items], gun_start_reserve out of [weapons] (247 keys, loader and ini matching). reset_weapons() draws start_weapon - 1 (the sword under auto control, none in a no-weapon practice); reset_player_stats() gives the start stats outside practice; readgame() sets player_coins to start_gold when the save has none; clear all progress sets it to start_gold.
- Tests 1 to 3 passed (2026-12-02): drawn_weapon=10 and lives=3 gave the pistol and 3 lives in a debug run, the pistol and practice's own 1 life in the weapon practice, and back to 5 and 1 the fist and 1 life. The dev cleared their progress with gold=100000000: no gold, since it's past gold's agreed 1,000,000 cap, so the line was ignored (working as built). Q (Claude): raise gold's cap to 1,000,000,000, which start_gold's int still holds (recommended).
- A (dev): "Yes please. Also look at game_values.txt, that's what says 100000000" (the shop prices' cap; gold isn't in the document until section 5). gold's cap raised to 1,000,000,000 (modes.nvgt regenerated; modes.ini rewritten with the game's values, so the dev's own gold line went back to 0).
- Gold test passed (2026-12-02): gold=100000000, relaunch, clear all progress, Y in an endless run said 100,000,000 (Y in debug and free runs reads the run's own coins, and clearing progress keeps unlocks). gold put back to 0. Section 1 COMPLETE.
Section 2 BUILT (2026-12-02, on 1275e23): tuning.nvgt start_ammo_packs through start_trampolines (0); VAR maps each [inventory] key to start_<key>; [inventory] second in modes.ini (256 keys matching); give_start_items() in inventory.nvgt, called in reset_run() after give_debug_shield(), nothing in practice, the cursor on the first item.
- The dev: "Please put safety nets and trampolines in a specials section. These aren't items that appear on the belt." [specials] (safety_nets, trampolines) third, after [inventory] (now 7 lines), in the same give_start_items(); section 5 gains a fifth entry, and the inventory entry says "from ammo packs to steel shields".
- The dev: "Let's settle the wording now for the section 5 docks". Q (Claude): five entries, newest on top: helpers and powerup tokens as in Q12 and Q11; "Added a specials section to modes.ini, setting how many safety nets and trampolines you start every run but practice with."; inventory "... how many of each item, from ammo packs to steel shields, you start every run but practice with."; player as in Q11 (3.7 at 6 of 10).
- A (dev): "yes." The five entries settled for section 5.
- Tests 1 to 3 passed (2026-12-02, values set by Claude): 3 health potions and 2 trampolines in a debug run's inventory; none in a spikes practice, only its shield; 2 steel shields carried, not worn. Values restored. Section 2 COMPLETE.
- The dev: "I just realized shields can be toggled on and off while you have one. This might also need a colan pare as well." Finding (Claude): a steel shield, like a helper, stays in the inventory while on (shield.nvgt, toggle_shield()), so count:switch fits. Q (Claude): steel_shields=0:false in [inventory]; true puts the current shield on at full strength as the run starts, silently like a starting helper; built in section 4 with the helpers, the line type named for both (mode_count_switch(), not mode_helper()); the inventory entry gains "and whether a steel shield starts on". Recommended.
- A (dev): "yes". steel_shields becomes count:switch in section 4 (mode_count_switch(), shared with the helpers), a true switch wearing the current shield silently at full strength; the inventory entry as reworded.
Section 3 BUILT (2026-12-02, on 6671dae): tuning.nvgt start_golden_touch_tokens through start_tough_hide_tokens (0); [powerup_tokens] fourth in modes.ini, after [specials] (265 keys matching); give_start_items() gives them too.
- Tests 1 and 2 passed (2026-12-02): 2 Moon Jump tokens and a power crystal in a debug run, a token starting Moon Jump; none in a spikes practice. Values restored. Section 3 COMPLETE.
Section 4 BUILT (2026-12-02, on 2bc4220): mode_count_switch() in modes.nvgt (exactly two parts, the count via mode_parse() in range, the switch true or false any case, else both kept; written as count:switch); the generators' cswitch kind with SW naming each switch variable; tuning.nvgt start_steel_shield_on and, per helper, start_<helper>s and start_<helper>_on; steel_shields=0:false in [inventory] and [helpers] fifth (276 keys matching); give_start_items() gives the helpers, set_helper() for a true switch, and puts the first steel shield on with toggle_shield(true), its new quiet parameter (no sound or speech).
- Tests 1 to 3 passed (2026-12-02): item_helper=2:true and animal_helper=1:false gave 2 item helpers on, picking up lane items, and 1 animal helper off; steel_shields=2:true put one on silently at full strength; item_helper=3 and door_helper=2:yes were ignored. Values restored. Section 4 COMPLETE.
Section 5 BUILT (2026-12-02, on e5b1405): game_values.txt regenerated (Player, Inventory, Specials, Powerup tokens and Helpers first, the count and switch explained in How the file works, Lives gone, its capsule pair under Items, gun_start_loaded as the reload's fill); the five 3.7 entries (3.7 at 6 of 10). PLAN COMPLETE (2026-12-02).
