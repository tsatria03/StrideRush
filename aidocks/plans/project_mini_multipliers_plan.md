---
name: project_mini_multipliers_plan
description: COMPLETE (2026-12-10, 4.9's 2nd entry, one go): two global [mini_runs] multipliers, obstacle damage and obstacle health, for every minigame, at the request of a player; hardcore doubles on top as it already does; Q&A log
metadata:
  type: project
---

# Minigame multipliers plan

Status: COMPLETE (2026-12-10), 4.9 at 2 of 10.

The dev (2026-12-10): "Do you think minigames could have a new global obstical hp/damage multiplier in the mini runs section? 2 seprat values. A player requested this because they think some of the obsticals do too little damage to you, or there hp is too low and you can kill them easyly. 1 is the default, but a multiplier of 2 or higher means it will take more health, and deal more damage to you. In hardcore, it's twice that of course. ... I know animals do like 10 damage on easy I think, but a mult of 2 makes them do 20, and increasing. On hardcore they do 40 and increasing."

The code today: a mini run's strength is mini_percent() (60 percent, easy's, times 1.1 per level past the first), read through level_percent() (difficulty.nvgt) by both level_damage(), every blow, and wall_spawn_hp() (wall.nvgt), every breakable obstacle's health; hardcore then multiplies each by survival_multiplier(damage_multipliers) and survival_multiplier(hp_multipliers) ([difficulty], 1 and 2), so hardcore's doubling comes on top of anything new by itself. An animal (animal_damage 10) does 6 at level 1 of a minigame (easy's 60 percent), 12 at level 1 in hardcore, rising 10 percent a level; with a multiplier of 2, 12 and 24.

## Q&A log

Q1 (Claude): two values in [mini_runs], damage_multiplier and hp_multiplier (named like [difficulty]'s damage_multipliers and hp_multipliers), each 1 by default, decimals allowed (such as 1.5) from 0.1 to 10; damage_multiplier scales every blow in a minigame (level_damage()), hp_multiplier every breakable obstacle's health (wall_spawn_hp()), both before hardcore's doubling; modes.ini only, no setting in the menus (recommended)?
The dev asked when comma pairs appear: standard and hardcore pairs came with hardcore (3.8), mostly in [difficulty], plus [mini_runs] speedup_periods; five-value lists are one per difficulty; other lists have their own lengths. Claude explained what pairs would mean here (standard, hardcore, with [difficulty]'s doubling still on top). A1 (dev): "I think it's easier to manage single values, not pared values." Q1's design stands as single values: damage_multiplier and hp_multiplier, 1 by default, 0.1 to 10.
Q2 (Claude): the entry, 4.9's 2nd: "Added damage and health multipliers for minigames to modes.ini, so obstacles can hit harder and take more to break, or less, while hardcore still doubles them."; game_values.txt lists both under mini runs (recommended).
A2 (dev): "That's good. WHen you build it, put the values to 2." Q3 (Claude): 2 as the shipped default for every player, so every minigame hits twice as hard and takes twice as much to break from now on (the entry then says so), or 2 only in the dev's modes.ini while testing, the game's default staying 1?
A3 (dev): "It should be 2 by default for both values." Both default to 2, in the code and the shipped modes.ini: every minigame hits twice as hard and its obstacles take twice as much to break (hardcore four times today's standard). The entry changes to say so: "Added damage and health multipliers for minigames to modes.ini, both set to 2, so obstacles in every minigame now hit twice as hard and take twice as much to break, while hardcore still doubles them." PLAN SETTLED (2026-12-10).

## One go

Code: tuning.nvgt mini_damage_multiplier = 2.0 and mini_hp_multiplier = 2.0; modes.nvgt reads [mini_runs] damage_multiplier and hp_multiplier (mode_double, 0.1 to 10); difficulty.nvgt's level_damage() and wall.nvgt's wall_spawn_hp() multiply by them in a mini run only, before hardcore's multiplier; modes.ini gains both lines. Docks: the entry; game_values.txt's [mini_runs] list gains both; mini_runs.txt's opening says twice easy's damage and toughness; each minigame document's level 1 damage doubled (razor's edge 12 to 24, blast radius 36 to 72, steel barrage 24 to 48, short circuit 18 to 36, wild stampede 6 to 12, bug hunt 12 to 24, sky climber 36 and 24 to 72 and 48, swift locksmith 42 to 84, leak patcher 30 and 15 to 60 and 30, quick swerve 48 to 96, fierce gust 3 to 6, road rage 24 and 3 to 48 and 6, takedown 24 and 3 to 48 and 6), and any toughness figures in the breaking games.
BUILT in one go (2026-12-10): tuning.nvgt's mini_damage_multiplier and mini_hp_multiplier (2.0); modes.nvgt reads [mini_runs] damage_multiplier and hp_multiplier (mode_double, 0.1 to 10, in the section's alphabetical order); minirun.nvgt's mini_damage_scale() and mini_hp_scale() (1 outside a mini run); level_damage() and wall_spawn_hp() multiply by them before hardcore's; modes.ini gains both at 2; the entry, 4.9's 2nd; game_values.txt lists both; mini_runs.txt says twice easy's damage and toughness; the 13 minigame documents with level 1 figures doubled (brutal breakthrough and crash course give none).
Tests (health format amount): 1 Wild Stampede standard, an animal 12 (988 of 1000); 2 hardcore, 24 (976); 3 a debug run's animal still 10 (190 of 200). All PASSED. PLAN COMPLETE (4.9 at 2 of 10).
