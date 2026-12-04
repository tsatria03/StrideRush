---
name: project_shop_selling_plan
description: COMPLETE (2026-12-03, 3.9's 1st and 2nd entries, 3 sections): selling in the player shop, buy or sell on entering, sell_percent in modes.ini (50, 1 to 100); Q&A log
metadata:
  type: project
---

# Shop selling plan

From the todo list (suggestion 3 for 3.9, [[project_suggestions]]). The dev (2026-12-03): "When you enter the player shop, you'll see buy and sell. The sell button will look exactly like buy, but instead of purchasing something, you'll sell something to get cash back. How much you get back can be configured in the modes.ini file, set to 50 by default. 50percent. it cannot go lower than 1percent. 100percent is the full amount."

## Facts

- shop_menu() (shop_menu.nvgt): pauses, says "You're now entering the player shop.", then one tabbed form_menu (character, helpers, items, powerups, specials; a hardcore run only character and items), each line "<name>, costs <price>. You can buy <n>. Description: ...", a pack menu for how many (shop_pack_menu()).
- Gold: shown_coins() and spend_coins() (goldpack.nvgt): saved coins in endless runs, run_coins in free, debug and hardcore runs.
- Character points aren't inventory items; they're player stats gone at the run's end (playerstats.nvgt).

## Q&A log

Q1 (Claude): the flow: entering the shop opens a small menu, "Would you like to buy or sell?", buy then sell then nothing else (escape leaves the shop); buy opens today's tabbed shop, sell a tabbed shop in the same shape; escape in either steps back to the buy or sell menu silently. sell_percent=50 in modes.ini's [shop], 1 to 100. Recommended.
A1 (dev): "the shop will say this. Welcome to the player shop. What would you like to do?" The buy or sell menu's intro; the rest of the flow agreed. The tabbed shops' intros then: "What would you like to buy?" and "What would you like to sell?"
Q2 (Claude): what can be sold: what you carry that the shop sells (items, specials, powerup tokens and crystals, helpers), never character points (not items) or things the shop doesn't sell (gold packs, keys); each tab lists only what you carry, "<name>, sells for <coins>. You have <n>. Description: ...", a tab with nothing to sell left out, and with nothing at all "You have nothing to sell." back on the buy or sell menu; the price sell_percent of the shop's, rounded down, at least 1 coin. Recommended.
A2 (dev): "I agree. You cannot sell character stats."
Q3 (Claude): how a sale works: a sell pack menu like the buy one (shop_pack_menu()): "<Name> menu. You have <n> to sell.", "Sell 1 hand teleporter for 750 gold coins" through the same pack sizes up to what you carry, then "Sell all hand teleporters for ..."; a size above what you carry says you don't have that many; a sale says "You sold 2 hand teleporters for 1,500 gold coins." with the shop's buy sound; the coins go where that run's spending comes from (saved coins in a standard endless run, the run's own in hardcore, free and debug runs), so hardcore sales never reach your savings; not counted as coins earned. Selling the last of a helper that's on switches it off, the last steel shield takes it off, as give_item() already does. Recommended.
A3 (dev): "yes".
Q4 (Claude): sections: 1 the buy or sell menu, the sell_percent value (tuning.nvgt, modes.ini [shop]); 2 the sell tabs, the sell pack menu and the sale; 3 docs (player_shop.txt, hardcore_runs.txt's shop part, game_values.txt). Entry, opening 3.9 (build/version.txt to 3.9): "Added selling to the player shop, chosen as you enter it, where you sell what you carry back for half of its price, which modes.ini can change." Recommended.
A4 (dev): "yes". PLAN SETTLED (2026-12-03).

## Section plan (SETTLED 2026-12-03)

1. The buy or sell menu: shop_menu() opens "Welcome to the player shop. What would you like to do?" (buy, sell; escape leaves); buy runs today's tabbed shop with "What would you like to buy?", escape stepping back; sell_percent=50 (tuning.nvgt, modes.ini [shop], 1 to 100) through the generators.
2. Selling: the sell tabbed shop ("What would you like to sell?", only carried things the shop sells, empty tabs left out, "You have nothing to sell."), lines "<name>, sells for <coins>. You have <n>. Description: ...", the sell pack menu ("<Name> menu. You have <n> to sell.", the pack sizes up to what you carry, sell all), the sale (give_item() negative, coins to the run's spending pot, not counted as earned, "You sold ...").
3. Docks: player_shop.txt, hardcore_runs.txt, game_values.txt; the entry opening 3.9, build/version.txt to 3.9.

## Build log

Section 1 BUILT (2026-12-03, on 98a47cb): shop_menu() now the buy or sell menu ("Welcome to the player shop. What would you like to do?", escape leaving, the entering and exiting speech and sounds around it); the old loop is shop_buy() ("What would you like to buy?", escape stepping back); shop_sell() a placeholder saying "You have nothing to sell." until section 2; sell_percent=50 (tuning.nvgt, [shop], 1 to 100, 281 keys matching). Language: 4 lines in, the old welcome out.
- Found: shop_error() isn't among build/lang_template.py's speaking calls, so its messages ("Error! You can't afford ...") never reached the language files. The dev: "That's okay." Folded into section 2: shop_error added to CALLS.
- Tests 1 and 2 passed (2026-12-03): the buy or sell menu, sell's placeholder; buy's tabbed shop, escape back to the buy or sell menu, then out of the shop. Section 1 COMPLETE.
Section 2 BUILT (2026-12-03, on 2e52fef): shop_sell() (tabs only for what you carry, helpers, items, powerups and specials, "What would you like to sell?", "You have nothing to sell." on the way in, back silently once all is sold), shop_sell_contents() and shop_sell_add(), sell_price() (sell_percent, rounded down, at least 1), shop_sell_pack_menu() (sizes up to what you carry, so no too-many error is needed, sell all, "You sold ..."), sell_coins() in goldpack.nvgt (saved coins in a standard endless run, the run's own otherwise, never coins earned); shop_error added to build/lang_template.py's CALLS.
- First launch failed: "Illegal variable name 'any'." (shop_sell(), any is a type in NVGT); renamed sellable.
- The dev: "the packs menu for the buyer should work like the seller where it's based on how many gold you have." shop_pack_menu() now lists only the sizes you can afford (then buy all), as the sell menu lists only what you carry; its can't-afford error stays as a guard. Changelog wording for it decided in section 3.
- Test 1 passed (the buy amounts only up to what you can afford). The dev: "the buy packs will be a seprat change log entry. in the dock section".
- Tests 2 and 3 passed (2026-12-03): the sell tabs only for what's carried, at half price, the sell amounts up to what's carried; a sale's coins added exactly, sell all's dialog and the step back. Section 2 COMPLETE.
Section 3 BUILT (2026-12-03, on 0ef72d1): player_shop.txt (the buy or sell question, buying's packs as far as you can afford, escape back to buy or sell, a Selling something part), hardcore_runs.txt (sales pay into the run's gold), game_values.txt (sell_percent); "New in 3.9." with two entries, the buy amounts one on top as the dev asked; build/version.txt 3.9; the todo item finished. PLAN COMPLETE (2026-12-03).
