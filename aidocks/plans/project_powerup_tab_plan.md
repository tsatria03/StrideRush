---
name: project_powerup_tab_plan
description: COMPLETE (2026-11-28, 3.0's 17th and 18th entries, 3 sections): a powerups tab in the player shop with a token for each of the 8 good powerups (75 to 325) and the power crystal moved in as a bundle of every good powerup at 750; Q&A log
metadata:
  type: project
---

# Powerup tab plan

The dev (2026-11-28): "Do you remember when we thought about powerup tokens, but then replaced them with cristels instead? I was thinking of adding a new shop tab called powerups. What do you think that tab should have?"

## Background

- 2.8's shop items plan, Q11: Claude proposed a powerups category selling the good powerups one by one, each its own price, kept in the inventory and used for its 15 seconds. The dev chose one item instead: "I want an item that lets you use a random good powerup if you press the use key", which became the power crystal (750, specials).
- Today there are 8 good powerups (Slow Motion, Moon Jump, Long Crouch, Quick Swings, Rapid Fire, Sturdy Shield, Tough Hide, Golden Touch); the bad ones are never wanted.
- Prices must be unique, new ones in 250 steps ([[feedback_shop_prices]]). Taken today: 25, 50, 100, 150, 200, 500, 750, 1000, 1250, 1500, 1750, 2000, 2250, 2500, 2750, 3000, 3250, 3500, 4000, 4500, 5000, 5500, 10000, 15000, 20000.

## Q&A log

Q1. What does the tab hold? (Recommended: the 8 good powerups one by one, plus the power crystal moved from specials; no bad ones.)
Dev, before answering: "What powerups only work depending on context?"
Answer: two the game already keeps out when useless: Sturdy Shield (only with a shield worn, pick_powerup_event() and the crystal) and Golden Touch (only where gold packs come, which every shop run does). Four that depend on what you do: Quick Swings (a melee weapon drawn) and Rapid Fire (a gun drawn) through current_fire_gap(); Moon Jump only while jumping; Long Crouch only while crouching. Tough Hide does little while a worn shield takes the blows (shield_absorb() comes first). Slow Motion is capped at start_step_time, so at 500 ms (easy's start, or the slowest free or debug speed) it does nothing.
Dev: "What do you recommend?" Claude: all 8, since a bought one is chosen for your situation; the crystal moved in as the cheap gamble beside them; specials keep the safety net, slide and trampoline; no bad ones; the two that can be useless when used (Sturdy Shield with no shield, Slow Motion at 500 ms) refused and kept, as a slide is while sliding.
A1 (dev): "yes". The powerups tab holds the 8 good powerups one by one and the power crystal, moved from specials.

Q2. What are the bought ones called? (Recommended: "<powerup> token", such as Slow Motion token, the original idea's word; not the bare name, which sounds like a running powerup, nor "crystal", too close to the power crystal.)
A2 (dev): "I like the word token, so yes." Slow Motion token, Slow Motion tokens, and so on.

Q3. Prices: 250 steps leave only 250 free below the helpers' 2,250, so let tokens use 100 steps between the crystal and the helpers (800 to 1,700), or keep 250 steps (3,750 to 6,500)? (Recommended: 100 steps, as an exception for this tab.)
A3 (dev): "Actually, modify your price plan. It can be 25 or higher, but never the same price as other items." The 250-step rule is relaxed for good (feedback_shop_prices updated): any multiple of 25, never a price another thing has.

Q4. Token prices? Claude first proposed 800 to 1,400, between the crystal and the helpers.
Dev: "I was thinking these tokens would be way cheeper, think of the character tab." Claude's second set, cheapest for the most limited: Long Crouch 75, Moon Jump 125, Quick Swings 175, Rapid Fire 225, Sturdy Shield 250, Tough Hide 275, Slow Motion 300, Golden Touch 325.
A4 (dev): "the prices work." Open point raised: the crystal at 750 would cost more than any token while giving a random one.

Q5. The power crystal's role: the bundle (every good powerup that can work, all at once, 15 s, still 750; the eight as tokens cost 1,775), retired, or random at 350? Every free price up to 325 is now taken. (Recommended: the bundle.)
Dev: "Do you mean it would work like the master helper deluxe?" Claude: the same idea as the master helpers, but used up after its 15 s; it clears running bad ones, since each replaces its pair; a running good one restarts rather than stacking; still refused while the last crystal's powerups run.
A5 (dev): "I like your recommendation a lot better." The crystal becomes the bundle at 750.

Q6. When is a token refused and kept? (Recommended: only when it can't do anything: a Sturdy Shield token with no shield on, "You need to wear a shield to use a Sturdy Shield token."; a Slow Motion token at the slowest belt, 500 ms, "The belt can't go any slower."; every other token just starts. The crystal leaves those two out the same way, and is refused if nothing is left.)
A6 (dev): "agreed"

Q7. Where does the tab go? (Recommended: character, helpers, items, powerups, specials, keeping character first and then alphabetical.) Claude also proposed the tokens cheapest to dearest inside it, then the crystal, wrongly calling that their usual powerup order.
A7 (dev): "agreed". Placement settled; the inside order reopened as Q7b after Claude's correction.
Q7b. The tab's inside order: alphabetical like the helpers and items tabs (recommended), cheapest to dearest, or the usual powerup order, the crystal last in the last two?
A7b (dev): "I want them alphabetical". Golden Touch, Long Crouch, Moon Jump tokens, power crystal, Quick Swings, Rapid Fire, Slow Motion, Sturdy Shield, Tough Hide tokens.
Defaults stated: a token whose powerup runs restarts its 15 s, and one replaces its running bad partner; free run console modify player specials gives, sets or takes tokens; a new powerup tokens game document, and power_crystals.txt rewritten.

Q8. The shop descriptions: Golden Touch token "Starts Golden Touch for 15 seconds, so the gold packs you open pay double."; Long Crouch "... so your crouches last twice as long."; Moon Jump "... so your jumps last longer."; power crystal "Starts every good powerup that can work right then, all at once, for 15 seconds."; Quick Swings "... so your melee weapons swing twice as fast."; Rapid Fire "... so your guns fire twice as fast."; Slow Motion "... so the belt runs slower."; Sturdy Shield "... so hits do half damage to your shield."; Tough Hide "... so hits do half damage to your health." (each "Starts <name> for 15 seconds, so ...")
A8 (dev): "they sound right"

Q9. The changelog wording, two entries: "Added a powerups tab to the player shop, between items and specials, which sells a token for each good powerup, from 75 to 325 gold coins, that starts that powerup for 15 seconds when you use it." and "Made it so the power crystal, now in the player shop's powerups tab, starts every good powerup that can work right then, all at once, instead of one at random." Three sections.
A9 (dev): "that sounds good. 2 entries."

## Settled design

- A powerups tab in the player shop: character, helpers, items, powerups, specials. Specials keeps the safety net, slide and trampoline.
- Inside it, alphabetical: Golden Touch token 325, Long Crouch token 75, Moon Jump token 125, power crystal 750, Quick Swings token 175, Rapid Fire token 225, Slow Motion token 300, Sturdy Shield token 250, Tough Hide token 275. Each with its Q8 description.
- A token waits in the inventory and, used, starts its powerup for powerup_time (15 s) through apply_powerup(), with powerget and its name, then is used up. Its powerup running restarts the time; its bad partner running is replaced.
- Refused and kept only when it can't do anything: a Sturdy Shield token with no shield on ("You need to wear a shield to use a Sturdy Shield token."), a Slow Motion token while the belt is at start_step_time ("The belt can't go any slower.").
- The power crystal becomes the bundle: every good powerup that can work right then, all at once, for 15 s, leaving out the same two; refused while the last crystal's powerups run (crystal_active() widened from one kind to all it started), and refused if nothing is left. Price stays 750.
- Free run console: modify player specials gives, sets or takes the tokens (free_bought_ids, names, singulars).
- Nothing in the belt changes: tokens are only ever bought.

## Sections (PLAN SETTLED 2026-11-28)

1. Tokens: the eight item ids, their names and plurals (inventory.nvgt), using them with the two refusals (powerup.nvgt), the powerups tab and its ids, prices and descriptions (tuning.nvgt, shop_menu.nvgt), the free run console lists (freebelt.nvgt), template.lng.
   BUILT and tested 2026-11-28 (both passed, in a free run with the temporary unlock, since removed: the tab with every token bought and used; the Slow Motion refusal at 500 ms and the Sturdy Shield refusal with no shield, then Sturdy Shield starting with one). Token ids come from powerup_names (powerup_token_index()).
2. The power crystal: the bundle in use_power_crystal() and crystal_active(), moved from shop_special_ids into the powerups tab, its new description, template.lng.
   BUILT and tested 2026-11-28 (all 3 passed, temporary unlock since removed). Changed during testing, at the dev's word: the crystal first spoke every name ("Slow Motion, Moon Jump, ..."); dev: "I like the bundle, but I do not like it announceing every powerup. It should be replaced with a short centince instead." Now "Your power crystal started N powerups.", and its powerups ending together say one "Your power crystal wore off." instead of a line each (dev: "I do not want seprat buffer lines."). crystal_kinds[] with one shared crystal_end; apply_powerup(index, say).
3. WRITTEN 2026-11-28 (no tests for docks); PLAN COMPLETE. Also touched inventory.txt's pointer line; the free run console's tokens are in modify player inventory (the give, set and take items lists), not modify player specials as the defaults first said. Docks: a new powerup tokens game document; power_crystals.txt rewritten for the bundle; player_shop.txt (five tabs, a Powerups section), powerups.txt, free_runs.txt; the two changelog entries (3.0's 17th and 18th of 20); move the two todo list entries (powerups tab, crystal), added as Unfinished on 2026-11-28, to its finished section, restoring the empty section's placeholder line.
