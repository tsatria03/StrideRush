---
name: project_gun_helper_plan
description: COMPLETE (2026-12-11, 4.9's 8th to 10th entries, 4 sections, the last docks only, the second the dev's reload lock: no switching weapons mid-reload): the dev's two suggestions, a gun helper in the player shop that reloads guns for you, and the pistol holding 10 loaded rounds instead of 50; Q&A log
metadata:
  type: project
---

Status: COMPLETE (2026-12-11), 4.9 FULL at 10 of 10. The plan was committed (950991b). Sections 1 and 2 built together at the dev's word ("Please do sections 1 and 2. They seem small."): gun_loaded_size(w) in weapons.nvgt over machine_gun_loaded and pistol_loaded; switch_weapon() for the weapon keys, ap_draw() waiting a reload out, fire_weapon() silent mid-reload. Both PASSED (2026-12-11, dev: "Now it works. passed."). Section 3 built (2026-12-11, after the dev committed bb2cfd8): gun_helper in every helper list at 1,800; begin_reload(w) split out of start_reload(); helper_reload() in weapons.nvgt, called from pack_helpers_update() after the ammo pack helper; the master helper's description says eleven other helpers. All 3 tests PASSED (2026-12-11: the helper reloads an empty pistol, off it leaves R to you, the master helper reloads and the shop lists it at 1,800). Section 4 written (2026-12-11, after the dev committed cf037e2): the three changelog entries (the lock's now saying fire or switch, since firing went silent mid-reload), weapons.txt, player_shop.txt, game_values.txt (machine_gun_loaded, pistol_loaded, gun_helper, thirteen helper prices), master_helpers.txt and master_helpers_deluxe.txt (eleven helpers, 23,050 less than buying them all, a Guns line, reloading in a flight), a new gun_helpers.txt, the language template refreshed. A Section 3 gap found and fixed here: modes.ini's shop_helper_prices still had 12 numbers, which mode_list() rejects for the wrong count, so the code defaults were silently used; 1800 added in the gun helper's place. COMPLETE, 4.9 at 10 of 10.

The dev, 2026-12-11: "I have 2 suggestions. Make a gun helper that auto reloads ammo based weapons in the helper shop. Make it so you can only have up to 10 loaded ammo in a pistol, not 50."

The code today:
- Both guns share one loaded size, gun_start_loaded (50, tuning.nvgt, modes.ini [weapons] gun_start_loaded). It's what a run starts with and what R reloads to (reload_weapon(), weapons.nvgt), and X reads "N out of 50 rounds loaded". The autopilot's ap_damage() and its ammo check (autopilot.nvgt) read it too.
- Helpers sit in the player shop's helpers tab: shop_helper_ids and shop_helper_prices (tuning.nvgt), helper_items (specials.nvgt), free_bought_ids (freebelt.nvgt), modes.ini [helpers] count:switch, the shop description (shop_menu.nvgt), a game document per helper. The ammo pack helper (2,250) opens your ammo packs into the held gun (specials.nvgt); the master helper and the master helper deluxe take over other helpers' jobs.
- Prices in use: 2,250, 2,500, 2,750, 3,000, 3,250, 3,500, 4,000, 4,500, 5,000, 5,500, 15,000, 20,000; every price must be unique ([[feedback_shop_prices]]).

## Q&A log

Q1 (pistol size): one loaded size per gun in modes.ini, pistol 10 and machine gun 50, replacing gun_start_loaded, so a run starts the pistol with 10 loaded and R fills it to 10? Recommended. Dev: "Yes." Settled: modes.ini [weapons] gets a loaded size per gun (pistol 10, machine gun 50) in place of gun_start_loaded; starts, reloads, X and the autopilot all read the held gun's own size; reserves stay 50.

Q2 (when it reloads): the gun helper reloads the gun you're holding the moment its last loaded round is fired, if it has reserve, with the normal reload sound and time, the same as pressing R? Recommended over topping up whenever it isn't full, which would cut into your firing. Dev: "It should reload when it's fully empty." Settled: it reloads the held gun once it has no loaded rounds left and has reserve, with the normal reload sound and time.

Q3 (price): 2,000 gold coins, the cheapest helper, since R already does its job by hand? Unused and a multiple of 25 ([[feedback_shop_prices]]). Recommended. Correction: 2,000 is the steel shield's price (items tab), so it was never free; Claude had checked only the helpers tab. Dev: "Is 1750 taken?" It is, the trampoline's (specials tab). Free nearby: 1,800, 1,900, 2,100 and the like. Claude recommended 1,800. Dev: "That's good. 1800" Settled: 1,800 gold coins.

Q4 (master helpers): the master helper and the master helper deluxe take the gun helper's job too, as they took the ammo pack and gold pack helpers' jobs? Recommended. Dev: "yes for both." Settled. No master code needed: helper_working() (specials.nvgt) is already true for any helper's job while either master helper is on, so only their shop descriptions and game documents change.

Q5 (any empty gun): the helper checks every frame, so it also reloads an empty gun you switch to, or one whose reserve an ammo pack just refilled, not only right after the last shot; silent apart from the reload and ping sounds, and it counts in reloads like R? Recommended. Dev: "yes." Settled.

## The settled plan

Section 1, the pistol's size (4.9's 8th entry):
- tuning.nvgt: gun_start_loaded gives way to machine_gun_loaded (50) and pistol_loaded (10), with gun_loaded_size(w) returning the held gun's own.
- modes.nvgt and modes.ini [weapons]: machine_gun_loaded and pistol_loaded in place of gun_start_loaded.
- weapons.nvgt: a run's start, start_reload()'s fully loaded check, reload_check()'s amount and X's "out of N" read gun_loaded_size(w).
- autopilot.nvgt: ap_damage()'s room and the ammo check read it too.

Section 3, the gun helper (4.9's 10th entry; built after the reload lock, Section 2 below):
- tuning.nvgt: gun_helper in shop_helper_ids at 1,800, alphabetically between gold_pack_helper and item_helper, its price at the same position; start_gun_helpers and start_gun_helper_on.
- specials.nvgt helper_items, freebelt.nvgt free_bought_ids (gun_helpers), modes.nvgt and modes.ini [helpers] gun_helper count:switch, inventory.nvgt's start give.
- shop_menu.nvgt description: "Reloads the gun you're holding whenever it runs empty while it's on."
- The job: a per-frame check, while helper_working("gun_helper"), that calls start_reload() when the held gun is a gun, isn't reloading, has nothing loaded and has reserve; silent apart from the reload and ping, counted in reloads.

Proposed changelog entries, newest on top:
- Added a gun helper to the helpers tab of the player shop for 1,800 gold coins, which reloads the gun you're holding whenever it runs empty, and both master helpers now do it for you too.
- Made it so the pistol now holds 10 loaded rounds instead of 50, with a loaded size for each gun in modes.ini.

Status: SETTLED (2026-12-11), waiting for the dev to commit it. Reopened the same day for the rule below.

## Reload lock (added 2026-12-11)

The dev: "A new global game rule, you cannot fire or switch weapons while a gun is reloading. This applies everywhere. This could be a third change log entry."

The code today: firing is already blocked (fire_weapon() plays the gun's empty sound while reloading). Switching isn't: draw_weapon() (weapons.nvgt) cancels the reload, cutting off its sound. Number keys call it from weapon_keys(); the autopilot (autopilot.nvgt) draws its own weapon; run starts, practice demos handing back and the free run's autopilot switch-off draw one for you.

Q6 (a blocked switch): a weapon key pressed while reloading does nothing but say "This weapon is still reloading.", the sentence R already uses, and the reload carries on; the game's own draws (a run starting, a demo handing over) still go through, and the autopilot waits for its reload before drawing? Recommended. Dev: "What does Cave defender say? Especially ffor the number row." CaveDefender (client weapon.nvgt, read only): its number row loop calls draw_weapon(), which first skips the weapon already held, then while is_reloading says "You can't switch weapons while reloading." and returns, so the reload carries on; its weapon menu goes through the same check. Its system re-arms go through a separate equip_weapon() that isn't gated and cancels any reload. Firing mid-reload just returns. Claude's new recommendation: take its sentence for the blocked switch, its held-weapon skip first (pressing your own gun's key stays silent), and its ungated game draws. Dev: "What do you mean? the game's own weapon draws aren't blocked." Claude named the three: a run's start (reset_weapons(), which clears reloading first anyway), a practice demo handing back (practice_demo.nvgt) and switching off the free run's autopilot (freerun.nvgt), each part of a hand-over rather than a switch, so they cancel the reload and draw at once. Dev: "yes." Settled.

Section 2, the reload lock (4.9's 9th entry):
- weapons.nvgt weapon_keys(): a weapon key for another weapon while reloading says "You can't switch weapons while reloading." and draws nothing; the held weapon's own key stays silent, as now. draw_weapon() itself stays ungated for the three game draws.
- autopilot.nvgt ap_draw(): returns while reloading, urgent or not, so it waits its reload out.
- Firing mid-reload: first left as it was (the empty sound); after trying it the dev said "it works, but I want the fireing keys to do nothing if a weapon is reloading." So fire_weapon() returns silently while reloading; an empty gun with no reload going still plays empty.

Proposed entry: Made it so you can no longer switch weapons while a gun is reloading, in every kind of run, so once a reload starts it always finishes.

Section order swapped (dev, 2026-12-11): "please make section 2 section 3, and make section 3 section 2." So the build runs pistol size, reload lock, gun helper, and the three entries go in that order, newest on top:
- Added a gun helper to the helpers tab of the player shop for 1,800 gold coins, which reloads the gun you're holding whenever it runs empty, and both master helpers now do it for you too.
- Made it so you can no longer switch weapons while a gun is reloading, in every kind of run, so once a reload starts it always finishes.
- Made it so the pistol now holds 10 loaded rounds instead of 50, with a loaded size for each gun in modes.ini.

Section 4, docks only (dev, 2026-12-11: "section 4 will strictly be docks right?" then "Yes. Remember to always save the last section for dock changes."; Sections 1 to 3 touch no docks):
- The three changelog entries above, under "New in 4.9.", in build order so the gun helper's is on top.
- game_values.txt: each gun's loaded size and the gun helper's price.
- The weapons document: the pistol's 10 rounds and the reload lock.
- A new gun_helpers.txt like ammo_pack_helpers.txt; master_helpers.txt and master_helpers_deluxe.txt naming the reloading job.
- The language template refreshed once (python build/lang_template.py, then the lng sync).
