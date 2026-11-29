---
name: project_hand_glider_plan
description: COMPLETE (2026-11-28, 3.1's 6th and 7th entries, 4 sections): hand gliders, "the portable version of slides", found in a lane on the belt and sold in the items tab, while the slide special leaves the shop; Q&A log
metadata:
  type: project
---

# Hand glider plan

The dev (2026-11-28): "hand gliders are basicly the portable version of slides." then "I think slides should be taken off the special shop, and yes, hand gliders will appear on the belt, and in the item shop." On the todo list as unfinished.

## Facts

- Sounds in game/equipments/items/common/hand_glider (64bfd2c): spawn, loop, get, break1-6 like the other lane items, plus start, move and stop like a slide's theme.
- A belt slide (slide.nvgt): belt-wide, start as you get on, move looping while it carries you, stop as you come off; for slide_min_time to slide_max_time on runtimer your step time is halved; no footsteps or heartbeat; jumping, crouching, hands, inventory and weapons blocked, lane switches allowed; obstacles pass harmlessly; items in your lane are caught; air powerups and real doors wait; a clear landing after.
- The slide special today (use_slide_item(), specials.nvgt, 1,250 in specials): refused in the air or where the environment has no slides, otherwise give_slide() starts a belt slide at once with a random theme from the environment.
- The hand glider's sounds sit in the items folder, not an environment's, so it would work in every environment.

## Q&A log

Q1. What does using one do? (Recommended: a glide that rides exactly like a belt slide, with the glider's start, move and stop: twice your speed for 2 to 4 s, obstacles harmless, your lane's items caught, lanes allowed, jumping, crouching, hands, weapons and inventory blocked, the same clear landing; refused in the air or while already riding, and kept.)
A1 (dev): "Exactly right. It acts similar to slides. WIth slides you need to run into them." The difference is only how it starts: a belt slide is run into, a glider is used from the inventory.

Q2. Its price in the items tab? (Recommended: 1,250, the slide special's price, freed when it leaves; items tab then ammo pack 500, hand glider 1,250, hand teleporter 1,500, health potion 1,000, life capsule 5,000, steel shield 2,000.)
A2 (dev): "I agree."

Q3. How often on the belt, and from when? (Recommended: about 1 in 16 like the hand teleporter, scaled down by level like slides and the survival items, joining at 300 ms with slides, chaos from the start; a random lane; caught on a slide and by the item helpers like any lane item.)
A3 (dev): "agreed"
Defaults stated: the slide special leaves specials (safety net and trampoline left); the free run console's give, set and take lists lose slides and gain hand gliders, with add items and its lane choice; give slide (a belt slide) stays in modify player specials; a glider breaks like any lane item.

Q4. Statistics? (Recommended: hand gliders picked up, broken and used, after the hand teleporter lines, endless runs only; no achievements for now.)
A4 (dev): "I want it to have achievements and stats if possible." Both: the three statistics, and achievements on them (Q5).

Q5. Which achievements? Claude first offered a pair (5 and 50 used, like the other items). Dev: "how many do slides have?" Claude: 12, on slides_ridden and slide_items_caught, three lifetime and three session each; asked whether glides should count toward the slide statistics.
A5 (dev): "Yes. They should be seprate." Glides never count toward slides_ridden or slide_items_caught; gliders get their own set (Q6).

Q6. The glider achievements, on hand_gliders_used: lifetime Pocket Slide 10 ("A glider rides like a slide, so save it for a stretch you'd rather skip."), Glider Pilot 50 ("Gliders come most often on easy and get rarer on each harder level. Keep one ready."), Sky King 250 ("The player shop sells gliders too, so a full purse means a long flight."); session Lift Off 3 ("Pick up every glider you hear, and use them as you need them."), Cloud Hopper 5 ("A glide can't start in the air or on another ride, so land first."), Wind Rider 10 ("Buy a few in the player shop before the belt gets busy."). Descriptions "Use %threshold% hand gliders over all your runs." and "Use %threshold% hand gliders in one run." Names checked against all 183.
A6 (dev): "those work"

Q7. The changelog wording, two entries: "Added hand gliders, a portable slide you find in a lane on the belt or buy in the player shop's items tab for 1,250 gold coins, which carries you like a slide when you use it, with statistics and achievements of their own." and "Removed slides from the player shop's specials, since hand gliders now do the same from the items tab." Four sections.
A7 (dev): "yes"

## Settled design

- Hand glider: a lane item (globals or game file of its own, the teleporter's pattern), sounds in game/equipments/items/common/hand_glider: spawn and loop in its lane, get on pickup with the give sound, break1-6 when run onto or hit.
- Used from the inventory, it starts a glide that rides like a belt slide: start, then move looping, then stop; step time halved for slide_min_time to slide_max_time; no footsteps or heartbeat; lanes allowed, jumping, crouching, hands, weapons and inventory blocked; obstacles harmless; your lane's items caught; air powerups and real doors wait; the clear landing. Works in every environment. Refused, kept, in the air or while already riding (a slide, a glide or a trampoline flight).
- Glides never count toward slides_ridden or slide_items_caught.
- About 1 in 16 spawns, scaled by the level like the survival items, joining at 300 ms with slides (chaos from the start); a random lane; caught on a slide and by the item helpers.
- 1,250 in the items tab, alphabetical after the ammo pack; the slide special leaves specials (safety net and trampoline left).
- Free run console: add items and its lane choice; give, set and take gain hand gliders and lose slides; give slide stays.
- Statistics hand_gliders_picked_up, hand_gliders_broken, hand_gliders_used after the hand teleporter lines, endless runs only; the six Q6 achievements.

## Sections (PLAN SETTLED 2026-11-28)

1. The glider: the item on the belt, pickup and breaking, the glide with its sounds, the refusals, the spawner and schedule.
   BUILT and tested 2026-11-28 (all 3 passed: on the belt; the glide; the refusals). glider.nvgt from teleporter.nvgt's pattern; a glide is a slide_obj with glide set (give_glide(), slide.nvgt), gliding skipping slides_ridden and slide_items_caught (slide_caught()). Found in test 3: the use key on a glider during a slide or glide was silent (sliding_item_note() only spoke for slides and trampolines); now "You're already gliding." or "You're already sliding.".
2. The shop and console: the items tab entry and description, the slide special removed, the free run console lists, template.lng.
   BUILT and tested 2026-11-28 (all 3 passed, temporary unlock since removed: the items and specials tabs, buying and gliding; add items, own lane and clear items; give, set and take without slides, and give slide still a belt slide). The slide item's use code (use_slide_item()) removed with it.
3. Statistics and achievements: the three statistics and the six achievements.
   BUILT and tested 2026-11-28 (all 3 passed: the six in the achievements menu; the statistics lines; Lift Off earned in an easy endless run with 3 bought gliders). achievements.ini now holds 189.
4. WRITTEN 2026-11-28 (no tests for docks); PLAN COMPLETE. Also touched difficulty.txt and lang_template.py's heading for glider.nvgt. Docks: a new hand_gliders.txt; slides.txt, player_shop.txt, inventory.txt, statistics.txt, free_runs.txt and any other mention of the slide special; the two changelog entries (3.1's 6th and 7th of 10); the todo item moved to finished.
