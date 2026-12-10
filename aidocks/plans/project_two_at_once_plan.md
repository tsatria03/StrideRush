---
name: project_two_at_once_plan
description: DROPPED (2026-12-09, built, tested twice, then reverted): the shared two-at-once mechanic for the chasing minigames, two chasers side by side in different lanes with one lane always clear, dropped for the shared back to back doubling; Q&A log
metadata:
  type: project
---

# Two-at-once plan

Status: DROPPED (2026-12-09). Built twice (both chasing, then one chasing and one holding its lane), tested fully by the dev, who preferred back to back (A6); the uncommitted code, docks and version bump were restored to 37214ea with git restore. The language files' catch-up with 4.7's minigame document renames was kept. 4.8 is 3 entries, one per game; the chasers use the shared back to back doubling, with an aircraft's second waiting for the first to land (built with Takedown).

What it is: from mini_double_level (4), instead of the shared back-to-back doubling (combo.nvgt's next_combo_first and next_combo_second), a chasing obstacle sometimes comes as two at the same meeting tile in different lanes, one lane always clear, at the shared doubling share (10 percent, 5 more a level, up to 60).

The code today (rescanned 2026-12-09): winds (wind.nvgt), vehicles (vehicle.nvgt) and aircraft (aircraft.nvgt) each spawn in a random lane and move one lane toward yours on their own beat (wind_beat_time, vehicle_beat_time, aircraft_hover_beat and aircraft_land_beat). Two of them left alone would drift into the same lane, your lane, and become one threat stacked twice. Aircraft also assume only one is ever with you (aircraft_stay_tiles()), which still holds for two sharing a meeting tile.

## Q&A log

Q1 (Claude): how two chasers keep apart. (a) Each still chases you on its own beat, but never moves into the lane the other is in, so the two always hold two different lanes and the third is always clear: the one nearer your lane takes it, the other waits beside it (recommended). (b) They move as one locked pair, side by side or on the two edges, shifting together toward you.
A1 (dev): "I like option A." Each chaser keeps its own beat and behaviour, but a lane move into the lane its partner holds is skipped; two chasers in three lanes always leave one clear.
Q2 (Claude): where two at once can come. (a) Mini runs only, as each game's doubling from level 4, so endless, timed, practice and free runs stay as they are (recommended). (b) Endless and timed runs too, as a new rare spawn at the higher levels.
A2 (dev): "Only mini runs". Two at once is the doubling of the three chasing games only; endless, timed, practice and free runs are untouched.
Q3 (Claude): build order. (a) The mechanic first as its own go, in all three chaser files at once, with source-only debug spawn choices (winds, vehicles and aircraft two at once) to test it before any game exists; then Wild Gust, Road Rage and Takedown one go each (recommended). (b) The mechanic built inside Wild Gust's go for winds only, then Road Rage and Takedown each adding it to their own obstacle.
A3 (dev): "option A." The mechanic is its own go first, in wind.nvgt, vehicle.nvgt and aircraft.nvgt together (four lane moves: wind, vehicle, aircraft flying and hovering, aircraft landing), with three source-only debug spawn choices; then the three games one go each.
Q4 (Claude): the changelog entry: "Added side by side chasers to minigames, where winds, vehicles and aircraft can come two at once from level 4, each in its own lane, always leaving one lane clear." (recommended), or the dev's own wording?
A4 (dev): "it's good". The entry stands as worded; it opens 4.8, so build/version.txt goes to 4.8 with it.
PLAN SETTLED (2026-12-09).

TEST (dev, 2026-12-09, all three debug choices): "now it's extrmely hard to deal with one. Take vehicles for example." Claude's diagnosis: both partners chase, so whichever lane you take, the nearer one follows within a beat and the other slides into the lane you left; the clear lane exists but never stays clear, and a vehicle is lined up with you nearly all the time, so its bursts rarely stop.
Q5 (Claude): (a) only one of the pair chases, the one that starts nearer your lane; its partner holds the lane it spawned in all the way, firing, hovering or landing there as usual, so it closes one lane and the chaser plays as a single does (recommended). (b) Keep both chasing but slow the pair's lane moves, half as often. (c) The locked pair from Q1's option (b).
The dev asked whether the holder waits its turn or still shoots: it arrives with the chaser, never waiting, and does its own job in its own lane (a vehicle fires only while you're in that lane and rams there; an aircraft hovers, shoots and lands there; a wind hits and shoves only there), so it closes one lane like a barrier.
A5 (dev): "I agree with option A." REVISES A1: the pair member starting nearer your lane chases (a random one when both are as near); its partner holds its spawn lane all the way (holds); the chaser still never moves into the holder's lane.
TEST 2 (dev, 2026-12-09, tested fully): "I think I rather have the back to back option better." Side by side is dropped in favour of the shared back to back doubling.
Q6 (Claude): (a) remove the side by side code, its debug choices and its changelog entry, so 4.8 is back to 3 entries; the chasers take the shared back to back doubling like every other game, the second chaser a quick gap after the first's meeting tile, and an aircraft's second waiting until the first has hovered and landed (recommended). (b) Keep a mechanic entry for back to back chasers, built now with three debug choices, as its own 4.8 entry.
A6 (dev): "I completely agree with this." The dev asked to reset rather than hand revert; nothing was committed, so the changed files were restored with git restore. PLAN DROPPED.

## Build (one go: code and docks together, tested, then committed by the dev)

1. Spawner: a mini run's doubling roll on a chasing obstacle (winds, vehicles, aircrafts) places two at the same meeting tile in two different random lanes, in place of the back-to-back combination; mini_double_chance() unchanged (10 percent at level 4, 5 more a level, up to 60). Each counts as its own obstacle toward the level, as the back-to-back doubles do.
2. The spawn functions take a starting lane, so the second is placed apart from the first.
3. The lane rule: wind_flight(), vehicle_flight() and aircraft_drift() (flying, hovering and landing) skip a move into a lane held by another live chaser of the same kind with the same meeting tile.
4. Debug options (source only, after a DEBUG OPTION comment, never in the language files): three spawn choices, winds, vehicles and aircraft two at once, every spawn a side by side pair.
5. Docks: the changelog entry above, opening "New in 4.8."; build/version.txt to 4.8; a sentence in mini_runs.txt on side by side chasers. The three games' own documents come with their builds.
Status after the build: COMPLETE once tested and committed; Wild Gust's plan next.
