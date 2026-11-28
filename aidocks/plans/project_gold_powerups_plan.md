---
name: project_gold_powerups_plan
description: COMPLETE (2026-11-28, 3.0's 16th entry, 2 sections): Golden Touch and Leaky Purse, an eighth powerup pair making opened gold packs pay double or half, left out of timed and practice runs, Golden Touch in the crystal's pool; the dev's first idea for more powerup pairs; Q&A log
metadata:
  type: project
---

# Gold powerups plan

The dev (2026-11-28): "I wanted to add some more powerup pares, but I'm not sure what would fit. Here are some examples we can discuss. gold coins, gaining twice the amount, and losing half the amount. Let me know if this should be refined."

Today there are 14 powerups in 7 pairs (speed, jumps, crouches, melee, guns, shield, health), good first, one running per kind, all 15 s (powerup_time), the power crystal starting only good ones (powerup.nvgt).

## Facts that shape it

- Gold packs are the only source of coins (goldpack.nvgt). They come in endless, debug and free runs, never in timed or practice runs (gold_packs_allowed()); an endless run adds to the saved coins and statistics, a free or debug run to run_coins.
- A pack pays when it's opened from the inventory (or by the gold pack helper), not when it's picked up, so the powerup has to be running at the moment of opening.

## Q&A log

Q1. What does the bad one's "losing half the amount" mean: gold packs pay half while it runs, or you lose half the coins you already have? (Recommended: packs pay half, mirroring the good one; losing saved coins would be far harsher than any other 15 s powerup.)
A1 (dev): "I was thinking that if you open a pack, you either gain half the amount, or gain double the amount." Packs opened while it runs pay double (good) or half (bad); coins you already have are never touched.

Q2. Their names? (Recommended: Golden Touch for double, Fool's Gold for half; not Gold Rush, too close to Rush Hour.)
A2 (dev): "I do not like the name for the bad powerup." Fool's Gold dropped; the bad one's name asked again (Q2b). Golden Touch not objected to.
Q2b. The bad one's name: Leaky Purse (recommended), Thin Purse, Light Purse or Lean Pickings?
A2b (dev): "I like, Leaky Purse." The pair is Golden Touch (good) and Leaky Purse (bad).

Q3. Should the gold pair come up in runs that never bring gold packs? (Recommended: leave it out of timed and practice runs through gold_packs_allowed(), as pick_powerup_event() already leaves out the shield pair with no shield worn.)
A3 (dev): "I agree with that." Left out where gold_packs_allowed() is false.

Q4. Can a power crystal start Golden Touch? (Recommended: yes, 1 of 8 good ones; the shop's runs all bring gold packs, and saving packs for a lucky crystal is a small tactic.)
A4 (dev): "I'd say yes."

Q5. The changelog wording: "Added a new pair of powerups, Golden Touch and Leaky Purse, which make the gold packs you open pay double or half while they run, and only come up in runs that bring gold packs." Two sections, code then docks.
A5 (dev): "That works, but I do have a question before you record the full plan."

Dev's question: "Does the gold powerups depend on the difficulty scaling? Let's say on chaos, you got 1500 gold. I'm guessing that would be halfed and or doubled right?"
Answer: yes. use_goldpacks() works out each pack as random(gold_pack_min_coins[level], gold_pack_max_coins[level]) times goldpack_percent() (an endless run's 10 percent at the start speed up to 100 at the top); the powerup applies last, to what the pack would have paid. Chaos's 1,500 becomes 3,000 or 750; chaos's full range 500 to 1,500 becomes 1,000 to 3,000 or 250 to 750; early in an endless run, when packs pay 10 percent, it doubles or halves that smaller amount. Applied per pack, so Leaky Purse's at-least-1 holds for each.
A6 (dev): "You can record the full thing."

## Settled design

- Golden Touch (good) and Leaky Purse (bad), an eighth kind of their own (powerup_kind_gold, powerup_kinds 8), one running at a time, 15 s like the rest.
- A gold pack opened while one runs pays double, or half rounded down with at least 1 coin, per pack, after the level's amount and goldpack_percent(). Coins you already have are never touched. Opening several at once changes each pack, and "You got N gold coins." says the changed total; coins_earned counts what you got.
- The pair is left out of pick_powerup_event() where gold_packs_allowed() is false (timed and practice runs), like the shield pair with no shield worn.
- A power crystal can start Golden Touch, 1 of 8 good ones, with the same gold_packs_allowed() check.
- The free run console's give powerup list picks the pair up from powerup_names. No new sounds.

## Sections (PLAN SETTLED 2026-11-28)

1. Code: the kind and two names in powerup.nvgt (powerup_names, powerup_name_kinds, powerup_kinds), the pick and crystal checks, the payout change in use_goldpacks(), and template.lng.
   BUILT and tested 2026-11-28 (all 3 passed, in a free run with the temporary unlock, since removed: the pair in give powerup; Golden Touch paid 200 to 600 on none; Leaky Purse 50 to 150 and wore off). powerup_gold() with powerup_gold_more and powerup_gold_less in tuning.nvgt; template.lng unchanged (powerup names never had lines).
2. WRITTEN 2026-11-28 (no tests for docks); PLAN COMPLETE. Docks: powerups.txt (the eighth pair), power_crystals.txt (eight good powerups), gold_packs.txt (double or half), then the changelog entry (3.0's 16th of 20): "Added a new pair of powerups, Golden Touch and Leaky Purse, which make the gold packs you open pay double or half while they run, and only come up in runs that bring gold packs."

