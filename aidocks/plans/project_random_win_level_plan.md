---
name: project_random_win_level_plan
description: COMPLETE (2026-12-10, 4.9's 6th entry, 2 sections): each minigame's win level rolled as it starts, its own win_level plus or minus [mini_runs] win_level_spread (5), kept within 10 to 30, a player's request; Q&A log
metadata:
  type: project
---

# Random win level plan

Status: COMPLETE (2026-12-10), 4.9 at 6 of 10.

The dev: "Another player request. Someone wanted something like the following. min_win_level=x max_win_level=x. The min and max means random ranges. Each game can have one, between 10 and 50 for example. Acording to the player, this adds varriety so a minigame is not fixed to a certain level. What do you think?"

The code today: each game's section has one win_level (tuning.nvgt, Sky Climber 10 up to Wild Stampede and Fierce Gust 30), read by mini_win_level() (minirun.nvgt) when a level is reached (mini_pass()) and by Shift+L ("Level 5 of 25"). modes.nvgt already has mode_int_pair() for min and max keys.

Claude's notes: rolled once as a game starts and kept for that game (Shift+L and the win both read the rolled level); the unlock chain still works, since a win opens the next game whatever level it came at; strength rises 10 percent a level compounding from twice easy's (the new multipliers), so at level 30 every blow is about 20 times its full-strength damage and at 50 about 130 times: a barrier, 80, would do about 1,580 at level 30, more than your 1,000 health, so the top of a wide range can be unwinnable in practice; gold grows with the level, so a high roll pays more.

## Q&A log

Q1 (Claude): win_level replaced by min_win_level and max_win_level in every game's section, both defaulting to today's win level (so nothing changes until someone widens a range), each 2 to 1,000 with max never below min; rolled as each game starts, the same roll through any replay of that game? or a fresh roll on each replay (recommended: fresh, as the variety is the point)?
A1 (dev): "I like option a." A fresh roll every time a game starts, replays included. The dev then: "Should it stay between 10 and 30? Also, instead of each mini game section repeating the same values, I was thinking it could be a global value in the mini runs section, and removed out of each minigame section. What do you think?"
Claude: 10 to 30 is the right outer range (past 30 the compounding strength makes most games unwinnable). A single global range loses each game's own tuning, though: today's levels follow how long and hard each obstacle is (Sky Climber 10, its ladders growing a rung a level, so a roll of 30 means climbs of 35 or more rungs; Wild Stampede and Fierce Gust 30, their light hits, so a roll of 10 makes them quick). Q2 (Claude): (a) one global spread in [mini_runs], win_level_spread=5, each game rolling its own level plus or minus it, kept within 10 to 30 (Razor's Edge 20 to 30, Sky Climber always 10 to 15, Fierce Gust 25 to 30), each game keeping its win_level (recommended); (b) a global min_win_level and max_win_level, 10 and 30, every game's own win_level removed.
A2 (dev): "Yes." Option (a): win_level_spread=5 in [mini_runs] (0 to 20), each game rolling its own win_level plus or minus the spread, kept within 10 to 30, every game's win_level kept.
The dev asked how strong each 5 levels are (61 percent stronger every 5, from 120 percent at level 1 to 1,904 at 30, hardcore double), level 30 on hardcore (3,807 percent: a barrier 3,045), and fake wall and door toughness at levels 1 and 30 (walls 60 to 72, doors 120 to 144 at level 1 standard; walls 7,615 to 9,518, doors 15,229 to 19,036 at level 30 standard, hardcore double). The dev has an idea to make weapons more useful in the breaking minigames and Bug Hunt, to plan after this one.
Q3 (Claude): the entry, 4.9's 6th: "Made it so each minigame's winning level is now picked at random every time you play, within 5 levels of its usual one, with a new spread value in modes.ini, and shift plus L tells you which level wins."; docks: each minigame document's Winning section gives its range ("Reach a level from 20 to 30, picked at random each game, to win"), mini_runs.txt explains the roll, game_values.txt lists win_level_spread and calls each game's win_level the middle of its range (recommended).
A3 (dev): "that's good." PLAN SETTLED (2026-12-10).

## Section 1: code

tuning.nvgt mini_win_level_spread = 5, mini_win_floor 10 and mini_win_ceiling 30 kept as constants in the code (not in modes.ini); modes.nvgt reads [mini_runs] win_level_spread (0 to 20); minirun.nvgt: mini_target_level, rolled in mini_start() (every start and replay) as random(win_level - spread, win_level + spread) clamped to 10 to 30, widened to take in the game's own win_level when a player set it outside that band (so a custom win_level of 50 with spread 0 still means 50), mini_win_level() returning it in a mini run, the game's own level kept as mini_base_win_level() for the docs and the roll; modes.ini gains win_level_spread=5. Each game's win_level stays in its section.

## Section 2: docks

The entry, 4.9's 6th; each minigame document's Winning section gives its range; mini_runs.txt explains the roll; game_values.txt lists win_level_spread and calls each game's win_level the middle of its range.
SECTION 1 BUILT (2026-12-10): tuning.nvgt mini_win_level_spread (5) and the consts mini_win_floor (10) and mini_win_ceiling (30); modes.nvgt reads win_level_spread (0 to 20); minirun.nvgt's roll_mini_target() from mini_start() (start_run(), every start and replay), mini_target_level, mini_win_level() returning it, mini_base_win_level() the old lookup; modes.ini gains win_level_spread=5.
Section 1 test: Razor's Edge rolled 25, then 29 (20 to 30); Sky Climber 14 (10 to 15). PASSED. SECTION 1 COMPLETE.
SECTION 2 BUILT (2026-12-10): the entry, 4.9's 6th; the 15 minigame documents' Winning sections give their ranges (Sky Climber 10 to 15, Leak Patcher, Crash Course, Swift Locksmith and Takedown 10 to 20, Blast Radius, Steel Barrage, Brutal Breakthrough, Quick Swerve and Road Rage 15 to 25, Razor's Edge, Short Circuit and Bug Hunt 20 to 30, Wild Stampede and Fierce Gust 25 to 30); mini_runs.txt explains the roll and Shift+L; game_values.txt lists win_level_spread and calls win_level the middle. PLAN COMPLETE.
