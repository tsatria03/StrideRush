---
name: project_takedown_plan
description: SETTLED (2026-12-09, 4.8's 4th and 5th entries): build Takedown, the aircraft minigame, 15th and last in practice order after Road Rage, two aircraft back to back from level 4, the second arriving as the first lands; one go; Q&A log
metadata:
  type: project
---

# Takedown plan

Status: SETTLED (2026-12-09), waiting for the dev's commit before building. The last of 4.8's three chasing games and of the 15 minigames ([[project_mini_run_games_plan]] Q13/A13 for aircraft; [[project_minigame_split_plan]] A1 and Q4: win level 15, "You've cleared the skies"; back to back, with an aircraft's second waiting for the first to land, [[project_two_at_once_plan]] A6), built in one go, code and docks together, tested, then committed by the dev.

## As designed

Only aircraft (helicopters); each flies in down a lane, moving a lane toward yours every half second, hovers over you for 4 seconds firing bursts of 5 shots, then lands over 3 seconds, chasing your lane along the ground, and crashes onto you if it touches down in your lane. Any weapon hits it in your lane while you're in the air from your own jump. At level 1 a crash takes 24 and a shot 3 (easy's 60 percent of 40 and 5), and its toughness is easy's 60 percent of today's at your speed (200 to 2,000 by speed), all 10 percent more a level; hover, bursts and landing as today. Two aircraft back to back through the shared doubling from level 4, 10 percent rising 5 a level to 60. Win at level 15, "You've cleared the skies, winning ... gold coins in all.". All ten weapons, the fist drawn, unlimited reserves; no items. 15th and last in practice order (aircraft after vehicles), so it opens from Road Rage's level 5 or its win. Hardcore as every game.

## The new part: back to back aircraft

A lone aircraft holds off the next spawn until it has hovered and landed (aircraft_stay_tiles(), spawner.nvgt), so only one is ever with you. A pair goes through combo.nvgt instead, whose gap would put the second half a second behind, two overhead at once. So: combo_gap_tiles() gives an aircraft first part aircraft_stay_tiles() as its gap, the second meeting you as the first touches down; and spawn_check() holds the next spawn after a pair ending in an aircraft by aircraft_stay_tiles() too, as after a lone one. Its countdown can overlap the first's landing.

## One go

Code: aircraft.nvgt (gear as the hover ends, land at a touchdown in another lane); combo.nvgt (the aircraft gap); spawner.nvgt (the stay after a pair ending in an aircraft); minirun.nvgt's lists gain takedown after road_rage (spawn aircrafts, weapons, no items, doubles, its win line), mini_win_level(); tuning, modes.nvgt and modes.ini [takedown] win_level=15. Docks: the entry; new takedown_minigame.txt; mini_runs.txt (its list, weapons); game_values.txt; aircrafts.txt (back to back in takedown, and the landing's sounds); the helicopter sounds' entry, 4.8's 5th, above Takedown's; the language template refreshed.

## Q&A log

Q1 (Claude): the description "Shoot down or dodge aircraft for as long as you can, as they get tougher, hit harder and start coming back to back.", and the entry: "Added takedown, a minigame where you jump to shoot down aircraft or dodge their landings, which start coming back to back from level 4, the second arriving as the first lands."
A1 (dev): "agreed." PLAN SETTLED (2026-12-09): one go, 4.8's 4th entry.
SOUNDS (dev, 2026-12-09, before the build): "rescan my helicopter folder. I changed some things." The helicopter's land.ogg is new, and the old land.ogg is now crash.ogg (same file, 19,847 bytes); nothing plays *crash* yet (aircraft.nvgt plays land when the hover ends, hit at a touchdown in your lane, death when shot down). Q2 (Claude): what crash.ogg is for: (a) the touchdown itself, at the end of the landing, wherever it lands, with hit still layered on when it lands on you (recommended); (b) only a touchdown that misses you, a dodge; (c) something else.
A2 (dev): "the crash sound is for when the copter lands on you, while the land sound is for when you are not on it's lane when it lands." Both play at touchdown: crash in your lane, land in another. Today land plays as the hover ends and hit at a touchdown on you. Q3 (Claude): so the hover's end plays no sound of its own (the air loop stops and the ground loop starts), crash replaces hit at a touchdown on you, land plays at a touchdown elsewhere, and hit.ogg goes unused (listed in [[project_unused_sounds]]) unless the dev has a use for it (recommended)?
The dev: "Let's take a step back. I fixed the folder. rescan it again." Q2 and Q3 are superseded. Rescan: land.ogg is back to the committed one, crash.ogg is gone, and a new gear.ogg holds the sound briefly put in as the new land (27,249 bytes); every other file unchanged. Q4 (Claude): what gear.ogg is for: (a) the landing gear coming down as the hover ends, in place of land there, with land then played at a touchdown that misses you and hit at one on you (recommended, matching A2); (b) gear as the hover ends, land right after it as today, nothing at touchdown but hit; (c) something else.
The dev asked when land plays: once, as the hover ends (the air loop stops, land plays, the ground loop starts); gear.ogg replaces it there. A4 (dev): "That's right. land.ogg will play if you are not on it's lain. hit.ogg plays when the copter crashes on top of you." SETTLED: hover's end gear; touchdown in another lane land (a dodge); touchdown in your lane hit, as today. Every aircraft, endless runs too; aircrafts.txt's landing line updated. Folded into Takedown's build.
Q5 (Claude): a changelog entry of its own, 4.8's 5th after Takedown's: "Made it so a helicopter now lowers its landing gear as its hover ends, and you hear it land when it touches down in another lane." (recommended), or no entry?
A5 (dev): "This is a new thing not part of minigames, so yes, 2 entries." PLAN SETTLED again (2026-12-09): one go, 4.8's 4th (Takedown) and 5th (the helicopter sounds) entries.
