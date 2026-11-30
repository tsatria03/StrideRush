---
name: project_pack_steps_plan
description: COMPLETE (2026-11-29, 3.2's 4th entry, both sections at the dev's word, tested; dev: "I quite like it"): the shop's pack menus counting 1 to 10 in ones, then tens, then hundreds, up to 1,000; Q&A log
metadata:
  type: project
---

# Pack steps plan

The dev (2026-11-29): "You know how the pack menus have 1, 5, 10, 25, etc? I wish they worked like this. 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 20, 30, etc I hope you see the pattern. I want it to stop at 1000."

## Facts

- shop_pack_sizes in tuning.nvgt is {1, 5, 10, 25, 50, 100, 250, 500, 1000} today (500 and 1000 added in 3.0, 250 after), then buy all; shop_pack_menu() (shop_menu.nvgt) builds one line per size with thousands_text().
- A purchase keeps you on its line; holding enter repeats a pack at the key repeat rate.

## Q&A log

Q1. The list: 1 to 10 in ones, 20 to 100 in tens, 200 to 1,000 in hundreds, 28 packs, then buy all, in every pack menu? (Noted: 29 lines to arrow through.)
A1 (dev): "That is exactly what I mean. Also we always have the buy all just en case. I figured this way is better because sometimes I want to buy like 3 of something."

Q2. The changelog wording (3.2's 4th): "Made it so the player shop's pack menus now count from 1 to 10 in ones, then in tens up to 100 and hundreds up to 1,000, so you can buy just the amount you want, such as 3, while buy all stays last." Both sections?
A2 (dev): "Yes, do both, then I'll test. Also update the player shop docks if it mentions packs."

## Built (2026-11-29)

- shop_pack_sizes written out as the 28 sizes (tuning.nvgt); shop_menu.nvgt's comment. Docks: player_shop.txt and player_stats.txt's pack lists, the changelog.
