---
name: project_mini_level_gold_plan
description: SETTLED (2026-12-12, for 5.1's 3rd entry, 2 sections): minigames paying gold only for each level reached, not for every obstacle cleared, the dev's idea; Q&A log
metadata:
  type: project
---

Status: SETTLED (2026-12-12), 2 sections, waiting for the dev to commit it. Nothing built yet.

The dev (2026-12-12): "You know how you earn gold every single time you pass an obstical ina minigame? I wish that was moved to earning it on every level instead. Hope this makes sence."

The code today: mini_pass() (minirun.nvgt), from stat_add(), pays mini_level times mini_obstacle_gold (modes.ini [mini_runs] gold_per_obstacle, 10) for every obstacle cleared, silently, then every mini_level_obstacles (level_obstacles, 5) a new level pays the new level times mini_level_gold (gold_per_level, 50) with levpass, the amount's coin sound and "Level X reached, gained Y." in the status buffer; hardcore multiplies both by gold_multipliers' second number (mini_pay()). A win multiplies the game's total by mini_win_multiplier. So from level L to L+1 today: 5 times 10L plus 50(L+1), 100L plus 50 in all.

## Q&A log

Q1 (how much a level pays once obstacles pay nothing): gold_per_level raised from 50 to 100, so a level pays 100(L+1), about what a level's obstacles and its bonus pay together today (100L plus 50), keeping minigames' earnings, records and the gold achievements where they are; or left at 50, roughly halving what minigames pay. Asked, recommending 100. The dev asked what that meant; Claude: both values are times the level, so today level 5's obstacles pay 5 times 10 each (250) and reaching level 6 pays 300, 550 in all, where at 100 reaching level 6 pays 600. Dev: "That works." Settled: gold_per_level 100, times the level reached. The dev asked about hardcore: gold_multipliers (modes.ini [difficulty], 1,2) still doubles it, reaching level 2 paying 400, level 6 1,200, level 21 4,200; the win's mini_win_multiplier (2) still doubles the game's total on top.

Q2 (gold_per_obstacle): kept in modes.ini at 0 by default, or removed. Recommended keeping it at 0. Dev: "I'd say keep it at 0, but what happends if someone changes it though? Would it just add on top of the 100 multiplier?" Claude: yes, on top: each obstacle pays the level times it, silently, as today, and each level still pays the level times gold_per_level; setting 10 and 50 back gives today's pay exactly. Settled: kept, 0 by default.

## The settled plan

Section 1, code: mini_obstacle_gold 0 and mini_level_gold 100 by default (tuning.nvgt), and modes.ini's [mini_runs] gold_per_obstacle=0 and gold_per_level=100; the comments in tuning.nvgt and minirun.nvgt (mini_pass()) saying a level pays and an obstacle pays only if gold_per_obstacle is set. mini_pass() itself unchanged, since mini_pay() returns at 0.

Section 2, docks only ([[feedback_docks_last_section]]): the changelog entry; the minigames document's gold paragraph; game_values.txt if it lists the two values; the language template if anything spoken changed.

Changelog entry, 5.1's 3rd (dev: "That's fine."):
- Made it so minigames now pay gold only when you reach a new level, twice as much as before, instead of paying a little for every obstacle you clear as well.

Status: SETTLED (2026-12-12), 2 sections (the last docks only), waiting for the dev to commit it.
