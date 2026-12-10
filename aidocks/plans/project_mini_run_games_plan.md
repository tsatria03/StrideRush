---
name: project_mini_run_games_plan
description: IN PROGRESS (designs settled 2026-12-08; 12 of 15 games built through 4.7): the mini run games after Breakthrough, each settled on top of the shared rules in project_minigames_plan; 4.8 builds the two-at-once mechanic, Wild Gust, Road Rage and Takedown; Q&A log
metadata:
  type: project
---

# Mini run games plan

Status: IN PROGRESS (2026-12-09). 12 of 15 games built and closed in 4.5 to 4.7 (V4.70); left for 4.8: the two-at-once mechanic (its own entry), Wild Gust, Road Rage and Takedown, 4 entries. The designs below are the source; later renames and the 15-game split are recorded at the end and in [[project_minigame_split_plan]].

The dev (2026-12-08, after settling [[project_minigames_plan]] for 4.6): "I also want to plan the other minigames, but they will not be built. What's the next one in the list?"

Every game follows the shared rules settled there: chaos speeds to 20 steps a second; 2,000 health, a 4,000 shield, one life; no shop, no upgrades; no belt items (real doors excepted: keys and small papers); levels every 5 cleared with levpass, a level bonus and coin band sound; coins per obstacle; a name of its own with a description; its numbers in modes.ini's [mini_runs]; records in statistics. Each game below settles its name, what rises and its numbers. Nothing here is built until a build plan picks it up.

The list (Breakthrough, game 1, is in the first plan): 2. Real doors, code and key locked. 3. Real walls, climbed by their ladders. 4. Pipes. 5. Barriers. 6. Vehicles and aircraft. 7. Insects. 8. Animals. 9. Force fields. 10. Mines. 11. Projectiles and spikes. 12. Winds.

## Game 2: real doors

Today: a key-locked door needs its key, picked up from the belt in its stretch; a code-locked door needs its small paper, read from the inventory, then the code typed on a keypad within a time limit (15 seconds on easy down to 6 on chaos, three quarters in hardcore), one try; codes are 2 digits on easy up to 5 or 6 on chaos (6 at most in hardcore); code_locked_percents 20 to 60 percent of doors by level; crashing into a door takes 70.

## Q&A log

Q1 (Claude): game 2's name.
Q1 offered Doorway Dash (recommended), Open Sesame, Key Master, Gate Runner. A1 (dev): "I like the name." Game 2 is DOORWAY DASH.
Q2 (Claude): what rises: half key-locked and half code-locked doors at random; codes 2 digits at level 1 and one more every 2 levels, no cap; keypad time 2.5 seconds a digit at level 1, 5 percent less each level, never under 1 second a digit (doubled once you use a controller's dial, as today); crash damage 70 at level 1, 10 percent more each level; spacing shrinking as in every game. A key door's pickup window stays as it is.
A2 (dev): "Yes. The code will never exceed 10 digits." So codes rise one digit every 2 levels from 2, capped at 10 (reached at level 17). DOORWAY DASH SETTLED.

## Game 3: real walls

Today: a real wall fills the belt with a ladder 5 steps before it (ladder_wall_gap); grab it with a hand in its countdown, then climb rung by rung with alternate hands, each press within a window (ladder_rung_min_times 200 to 400 ms too quick, ladder_rung_max_times 2000 down to 1000 ms too slow, by level); 6 to 8 rungs on easy up to 10 to 12 on chaos; a mistake breaks a rung (60) or drops you (40).
Q3 (Claude): game 3's name: Sky Climber (recommended), High Rise, Ladder Sprint, or the dev's own?
A3 (dev): "I'd say sky climber is good." Game 3 is SKY CLIMBER.
Q4 (Claude): what rises: rungs 6 to 8 at level 1, one more each level at both ends, no cap; the too-slow limit 2 seconds at level 1, 5 percent less each level, never under 0.6 seconds; the too-quick limit held at 0.2 seconds so the window never closes; break and fall damage 60 and 40 at level 1, 10 percent more each level; spacing shrinking as in every game.
The dev asked how many rungs easy has (6 to 8; medium 7 to 9, hard 8 to 10, insane 9 to 11, chaos 10 to 12). Claude noted every other part started at chaos. The dev: "I'll start at easy. I think for each minigame, it should always start at easy's stats." A SHARED RULE CHANGE: every game's level 1 uses easy's values, which revisits Breakthrough's settled numbers ([[project_minigames_plan]] A19: chaos speed, toughness and spacing) and Doorway Dash's keypad time. Q5 (Claude): does it include speed (easy's 2 steps a second at the start, rising at the same pace to 20) and damage and toughness (easy's 60 percent), with Breakthrough's numbers updated to match (recommended)?
A5 (dev): "yes". SHARED RULE: every game's level 1 is easy's values: speed 2 steps a second rising at the usual pace to 20 (past easy's own top of 5); damage and toughness easy's 60 percent, then 10 percent more each level; spacing easy's 2 to 5 seconds, then shrinking. Doorway Dash's keypad starts at 7.5 seconds a digit (easy's 15 for 2 digits), 5 percent less each level, never under 1. Sky Climber's Q4 numbers were easy-based already (6 to 8 rungs, 2 seconds too slow), with break and fall damage at 60 percent (36 and 24) at level 1; taken as accepted. SKY CLIMBER SETTLED.

## Game 4: pipes

Today: grab the pipe in its countdown and turn the wrench a set number of full turns (wrench_turns 1 or 2 on easy up to 3 to 5 on chaos), holding against a slip; a burst takes 50, a slip 25.
Q6 (Claude): game 4's name: Wrench Rush (recommended), Pipe Dream, Tight Squeeze, or the dev's own?
The dev: "I cannot use my own game word, so think of a different name. I mean the word rush." (saved as [[feedback_no_rush_in_names]]). Q6 again: Leak Stopper (recommended), Tight Squeeze, Tighten Up, Wrench Runner.
A6 (dev): "would leak patcher work?" Yes: game 4 is LEAK PATCHER.
Q7 (Claude): what rises: wrench turns 1 or 2 at level 1 (easy), one more at both ends every 2 levels, no cap (each turn is 4 presses, so a level a turn would get long fast); burst and slip damage easy's 30 and 15 at level 1, 10 percent more each level; the steady-pace timing as today; spacing shrinking as in every game.
The dev, before answering Q7: "about at witch level does it get into hard core taritory? Take the first game for example." Claude worked Breakthrough's numbers (10 percent more each level compounding from 60 percent): full chaos strength at level 7 (106 percent, a door crash 74), hardcore chaos's double strength at level 14 (207 percent, a door crash 145, against hardcore's 140), spacing 1 to 2.6 seconds there (hardcore chaos 0.75 to 3); speed reaches 20 after about 7 and a half minutes, around level 10 at roughly 40 seconds a level. So about level 14 is hardcore territory. Q7 stands.
A7 (dev): "I agree with the pipe." LEAK PATCHER SETTLED. The dev has an idea to share next.
The dev's idea (2026-12-08): "I'm thinking each minigame will have a choice of standered and hardcore, witch recall means most things are multiplied by 2. What do you think?" A SHARED ADDITION for every game, Breakthrough included ([[project_minigames_plan]]). Claude: a good fit; hardcore endless today ([[project_hardcore_plan]]) means one life, no survival items, a stripped shop, damage and toughness doubled, spacing three quarters, codes one digit longer, its own records. Mini runs already have one life, no items and no shop, so hardcore there is the doubling and the shorter spacing; level 1 hardcore (easy doubled, 120 percent) starts just past chaos, and level 7 already matches hardcore chaos. Choosing it after picking a game, as endless asks standard or hardcore.
Q8 (Claude): hardcore pays double gold, per obstacle and per level, with its own records apart from standard's (recommended)?
The dev asked whether endless hardcore's extra digit is still capped at 6 (yes: 3 on easy up to always 6 on chaos); Doorway Dash's hardcore adds one against its cap of 10 (3 digits at level 1, 10 at level 15).
A8 (dev): "Yes." SHARED RULE: every game asks standard or hardcore after you pick it; hardcore doubles damage and toughness, spacing three quarters, Doorway Dash one more digit (cap 10), and pays double gold per obstacle and per level, with its own records apart from standard's.
Q9 (Claude): hardcore mini runs offered only once hardcore is open in endless runs (5 counted classic hard runs), standard alone until then, since mini run can open before it (recommended); or always offered?
A9 (dev): "I agree." Hardcore mini runs are offered once hardcore is open in endless runs (hardcore_ever_played() or 5 counted classic hard runs, as endless checks it); until then a game starts in standard without asking.

## Game 5: barriers

Today: a barrier fills one random lane; barrier_pair_percent (50) of the time a second comes side by side, never all three; its countdown plays only while it's in your lane; a hit takes 80 (barrier_damage).
Q10 offered Swerve (recommended), Side Step, Lane Dodger. A10 (dev): "I like the first choice." Game 5 is SWERVE.
Q11 (Claude): what rises: hit damage easy's 48 at level 1, 10 percent more each level; pairs 20 percent of the time at level 1, 5 more each level, up to 90 (one lane always open); spacing shrinking as in every game, so the dodges come faster.
A11 (dev): "yes." SWERVE SETTLED.

## Game 6: vehicles and aircraft

Today: a vehicle drives at you down one lane, chasing a lane a second, fires bursts of 5 shots (5 each) once lined up, rams close up (40); shoot it down while it's in your lane (25 to 250 toughness by speed) or switch lanes at the right moment. An aircraft flies in over a lane, hovers over you 4 seconds firing two bursts, then lands (crash 40); hit it while jumping (200 to 2,000 toughness) or be in another lane when it lands. Weapons as in Breakthrough: all ten, unlimited reserves.
Q12 (Claude): game 6's name: Highway Havoc (recommended), Air and Road, Traffic Stopper, or the dev's own?
The dev: "highway havic reminds me of cars, but I want a name that fits both alike since you need to take helecopters down." Q12 again: Takedown (recommended), Crossfire, Ground and Sky, Shootdown.
A12 (dev): "I like takedown". Game 6 is TAKEDOWN.
Q13 (Claude): what rises: vehicles and aircraft half and half at random; toughness easy's 60 percent of today's at your speed at level 1, 10 percent more each level, no cap; ram and landing crash easy's 24 and each shot 3 at level 1, 10 percent more each level; bursts, chase pace and hover time as today; spacing shrinking as in every game.
A13 (dev): "yes." TAKEDOWN SETTLED.

## Game 7: insects

Today: an insect (bees for now) flies straight at your head, faster than the belt; crouch and hit it with your weapons as it comes or while it hovers about a second at your head (insect_dive_time 1000), or it stings (20); a clap makes it race in and sting; toughness 40 to 100 by speed.
Q14 (Claude): game 7's name: Swat Team (recommended), Bug Hunt, Buzzkill, or the dev's own?
A14 (dev): "I like bug hunt." Game 7 is BUG HUNT.
Q15 (Claude): what rises: toughness easy's 60 percent of today's at your speed at level 1, 10 percent more each level, no cap; a sting easy's 12 at level 1, 10 percent more each level; the hover before the dive 1 second at level 1, 5 percent less each level, never under 0.4 seconds; spacing shrinking as in every game.
A15 (dev): "yes." BUG HUNT SETTLED.

## Game 8: animals

Today: birds, cats and dogs fill the belt, calling as they come; clap (both hands together) during the five-cue countdown to scare one off, one clap each when two come close; one that reaches you takes 10 (animal_damage).
Q16 (Claude): game 8's name: Stampede (recommended), Scarecrow, Shoo, or the dev's own?
A16 (dev): "I like the first choice." Game 8 is STAMPEDE.
Q17 (Claude): what rises: damage easy's 6 at level 1, 10 percent more each level; herds, animals coming close together so each needs its own clap: 10 percent of the time at level 1, 5 more each level up to 60, in twos, and from level 10 sometimes threes; spacing shrinking as in every game.
A17 (dev): "yes." STAMPEDE SETTLED.

## Game 9: force fields

Today: a force field fills the belt, humming while on; press either hand during its countdown to switch it off (still possible in the last half second at top speed); reaching one while it's on takes 30 (forcefield_damage) and throws you 5 steps forward (forcefield_knockback_tiles).
Q18 (Claude): game 9's name: Power Down (recommended), Short Circuit, Switch Off, or the dev's own?
A18 (dev): picked Short Circuit. Game 9 is SHORT CIRCUIT.
Q19 (Claude): what rises: damage easy's 18 at level 1, 10 percent more each level; back-to-back fields, a second one right after with just room for its throw, 10 percent of the time at level 1, 5 more each level up to 60; the throw stays 5 steps; spacing shrinking as in every game.
A19 (dev): "that works." SHORT CIRCUIT SETTLED.

## Game 10: mines

Today: a mine fills the belt, ticks once close; jump on its last countdown cue to clear it; stepping on one takes 60 (mine_damage).
Q20 (Claude): game 10's name: Minefield (recommended), Hopscotch, Leap of Faith, or the dev's own?
The dev: "Mines remind me of what they have in the military, so I want names similar to that." Q20 again, military: No Man's Land (recommended), Boot Camp, Blast Zone, Field Ops (Minesweeper left out, being another game's name).
The dev liked "Blast" and asked for a second word; Claude offered Blast Radius (recommended), Blast Course, Blast Field, Blast Line. A20 (dev): "I like the word radius". Game 10 is BLAST RADIUS.
Q21 (Claude): what rises: damage easy's 36 at level 1, 10 percent more each level; mine pairs, a second mine just after you land, needing a second jump, 10 percent of the time at level 1, 5 more each level up to 60; spacing shrinking as in every game.
A21 (dev): "yes" BLAST RADIUS SETTLED.

## Game 11: projectiles and spikes

Today: a projectile (missiles) flies in at head height, twice your speed; crouch (a crouch lasts 1.5 seconds) so it passes over; a hit takes 40. A spike swings across the belt; jump on its last cue; a hit takes 20. So the game is telling crouch from jump.
Q22 (Claude): game 11's name: Up and Under (recommended), High and Low, Duck and Cover, or the dev's own?
The dev: "I also need some military like names. Look at both folders, and you'll see why." The sounds: projectiles are four missiles; spikes are a cutting blade and a large spike. Q22 again, military: Incoming (recommended), Under Fire, Gauntlet, Blade and Barrage.
The dev liked "Barrage" and asked for a first word; Claude offered Steel Barrage (recommended), Iron Barrage, Blade Barrage, Full Barrage. A22 (dev): "I like that. steel". Game 11 is STEEL BARRAGE.
Q23 (Claude): what rises: half projectiles and half spikes at random; damage easy's 24 and 12 at level 1, 10 percent more each level; quick switches, a spike then a projectile or the other way with just room to land or stand, as combinations pair them today, 10 percent of the time at level 1, 5 more each level up to 60; spacing shrinking as in every game.
A23 (dev): "I highly recommend tying combos to this minigame." So the quick switches ARE the combination system's spike and projectile pair, in either order, with its own gaps (combo_gap_jump, combo_gap_crouch), at the agreed share (10 percent at level 1, 5 more each level, up to 60); the rest of Q23 accepted. STEEL BARRAGE SETTLED.

## Game 12: winds

Today: a gust blows down one lane a little faster than the belt, moving a lane toward yours about every three quarters of a second (wind_beat_time 750); switch lanes after its last move to leave it behind; one that reaches you takes 5 (wind_damage) and shoves you a lane; crouching braces you in your lane but still takes the hit; never in combinations.
Q24 (Claude): game 12's name: Crosswind (recommended), Gale Force, Storm Chaser, or the dev's own?
The dev asked whether game 11 starts with 1 of each (Claude explained: singles, spike or projectile at random, with 10 percent combinations from level 1), then: "I wanted combos to start later, but I'm not sure witch level." Q23b (Claude): combinations from level 4 (about medium strength, 15 singles in), at 10 percent, 5 more each level, reaching 60 at level 14 where hardcore territory begins (recommended); or level 7 (chaos strength)?
A23b (dev): "I'd say starting from level 4." Steel Barrage: singles only on levels 1 to 3; combinations from level 4 at 10 percent, 5 more each level, capped at 60 at level 14. Q24 (game 12's name) stands.
The dev wanted "gust" as the second word; Claude offered Rogue Gust (recommended), Storm Gust, Sudden Gust, Wild Gust. A24 (dev): "I like wild gust." Game 12 is WILD GUST.
Q25 (Claude): what rises: damage easy's 3 at level 1, 10 percent more each level; the wind's move between lanes every 0.75 seconds at level 1, 5 percent quicker each level, never under 0.4 seconds, so the last moment comes sooner; from level 4, two winds at once in different lanes (one lane always clear), 10 percent at first, 5 more each level up to 60, as Steel Barrage's combinations; spacing shrinking as in every game.
A25 (dev): "yes". WILD GUST SETTLED. All 12 games named and tuned.
Q26 (Claude, consistency): Swerve's pairs (20 percent from level 1), Stampede's herds, Short Circuit's back-to-back fields and Blast Radius's mine pairs (10 percent from level 1) start sooner than Steel Barrage and Wild Gust (level 4). Move them all to start at level 4 too, at their same starting share and climb (recommended)?
A26 (dev): "yes." SHARED RULE: every game's doubled-up obstacles (Swerve's pairs, Stampede's herds, Short Circuit's back-to-back fields, Blast Radius's mine pairs, Steel Barrage's combinations, Wild Gust's double gusts) start at level 4, levels 1 to 3 being singles; each then starts at its agreed share (Swerve 20, the rest 10) and climbs 5 a level to its cap. Stampede's threes still from level 10.

## Summary (all settled 2026-12-08, design only)

Shared: level 1 is easy's values (speed 2 rising to 20; damage and toughness 60 percent, 10 percent more each level, compounding; spacing 2 to 5 seconds, 5 percent less each level, never under half a second); standard or hardcore (hardcore doubles damage and toughness, spacing three quarters, double gold, own records; offered once hardcore is open in endless); doubled-up obstacles from level 4.
1. Breakthrough (in [[project_minigames_plan]]). 2. Doorway Dash: key and code doors half and half; codes 2 digits, one more every 2 levels, cap 10 (hardcore one more); keypad 7.5 seconds a digit, 5 percent less a level, never under 1; crash 70 at full. 3. Sky Climber: rungs 6 to 8, one more each level; too slow 2 seconds, 5 percent less a level, never under 0.6; too quick 0.2. 4. Leak Patcher: turns 1 or 2, one more every 2 levels; pace as today. 5. Swerve: pairs 20 percent, up to 90. 6. Takedown: vehicles and aircraft half and half; bursts, chase and hover as today. 7. Bug Hunt: hover 1 second, 5 percent less a level, never under 0.4. 8. Stampede: herds 10 percent up to 60, threes from level 10. 9. Short Circuit: back-to-back fields 10 percent up to 60, throw 5 steps. 10. Blast Radius: mine pairs 10 percent up to 60. 11. Steel Barrage: spikes and projectiles half and half; real combinations 10 percent up to 60. 12. Wild Gust: lane move 0.75 seconds, 5 percent quicker a level, never under 0.4; double gusts 10 percent up to 60, one lane always clear.
PLAN SETTLED (2026-12-08). Nothing here is built; a later build plan takes games from it.
modes.ini sections (settled in [[project_minigames_plan]] A22): each game's numbers go in its own section, [doorway_dash], [sky_climber], [leak_patcher], [swerve], [takedown], [bug_hunt], [stampede], [short_circuit], [blast_radius], [steel_barrage], [wild_gust], beside the shared [mini_runs].
WINNING (settled in [[project_minigames_plan]] A23): each game has its own win_level and win_multiplier in its section (no shared value); reaching win_level ends the game as a win and multiplies its total gold. Each game's own target and multiplier still to be chosen (Breakthrough's example 20 and 2).
Win messages follow Breakthrough's ("You've broken through, winning 10,200 gold coins in all."). Q27 (Claude): every game starting at win_level 20 and win_multiplier 2 (each in its own section, so any can change later), with these openings: Doorway Dash "You've dashed through every door", Sky Climber "You've reached the top", Leak Patcher "You've patched every leak", Swerve "You've swerved past it all", Takedown "You've taken them all down", Bug Hunt "You've won the hunt", Stampede "You've survived the stampede", Short Circuit "You've powered down every field", Blast Radius "You've cleared the blast radius", Steel Barrage "You've weathered the barrage", Wild Gust "You've outlasted the wild gusts".
CHANGED (dev): "Actually, the gold multiplier can be globalized." win_multiplier is shared in [mini_runs]; only win_level is per game. Q27 now covers each game's win_level (20 each proposed) and its opening words.
The dev: "For the levels, let me know what each game should have." Claude's proposal, weighing how long each obstacle takes and how hard it hits: 15 for the games whose obstacles grow long (Sky Climber, 20 to 22 rungs and a 1 second window at 15; Leak Patcher, 8 or 9 turns, 32 to 36 presses a pipe); 20 for most (Breakthrough, Doorway Dash, codes at 10 digits from 17, Swerve, Takedown, Bug Hunt, Short Circuit, Blast Radius, Steel Barrage); 25 for the two lightest hitters (Stampede, Wild Gust). Claude flagged that the light hitters barely threaten 2,000 health and a 4,000 shield (a wind 18 and an animal 37 at level 20, 30 and 59 at 25), so they're won by endurance unless their damage starts higher.
SHARED CHANGE (dev): "What about this, putting the player hp to 1000. Also I decided that shields are no longer allowed." 1,000 health, no shield (the pool drops from 6,000 to 1,000). Claude's hits to lose it all: level 1 a barrier 20, a door 23, a force field 55, an insect or spike 83, an animal 166, a wind 333; level 20 a barrier or door 3, a force field 9, an insect or spike 13, an animal 27, a wind 55; level 25 an animal 16, a wind 33. So the light hitters now threaten by their later levels; Claude kept the win levels (15, 20, 25) as proposed.
The dev: "for the levels, I recommend ranges between 10 and 30, in increments of 5. Let's redo the level answers." Claude's new proposal, lower for long or hard-hitting obstacles, higher for quick or light ones: 10 Sky Climber (long climbs, 60 a broken rung); 15 Leak Patcher (long pipes), Doorway Dash (keypad codes, 70 a crash); 20 Breakthrough (70 and 50, toughness), Swerve (80, the hardest hit), Blast Radius (60), Takedown (40 and shots, toughness); 25 Steel Barrage (40 and 20), Short Circuit (30), Bug Hunt (20, toughness); 30 Stampede (10), Wild Gust (5).
A27a (dev): "yes." WIN LEVELS: Sky Climber 10; Leak Patcher, Doorway Dash 15; Breakthrough, Swerve, Blast Radius, Takedown 20; Steel Barrage, Short Circuit, Bug Hunt 25; Stampede, Wild Gust 30. Each game's win_level in its own section. The win openings (Q27's second half) still to confirm.
The dev: "A winning result cannot mention the game's name again. Take blast raduis for example." RULE: a win message never repeats a word of its game's name. Claude's new openings: Breakthrough "You've shattered them all", Doorway Dash "You've unlocked them all", Sky Climber "You've reached the top", Leak Patcher "You've stopped the flood", Swerve "You've dodged them all", Takedown "You've cleared the roads and skies", Bug Hunt "You've swatted the last one", Stampede "You've scattered the herd", Short Circuit "You've powered down every field", Blast Radius "You've made it across the minefield", Steel Barrage "You've survived the onslaught", Wild Gust "You've weathered the storm".
A27b (dev): "yes". The twelve win openings above are settled. PLAN SETTLED again (2026-12-08), with winning, 1,000 health and no shield added.
The dev (2026-12-09): "In the hardcore for the minigame version of pipes, you need to do them in reverse." So Leak Patcher's hardcore turns the wrench counterclockwise (clockwise slips), as hardcore endless does. Claude found hardcore endless also plays no countdown warning notes on any obstacle (hardcore_runs.txt), which the mini run hardcore hadn't included. Q28 (Claude): mini run hardcore follows endless hardcore fully, no warning notes in any game and pipes reversed, read from the same hardcore values in modes.ini (recommended)?
A28 (dev): "yes." SHARED RULE: mini run hardcore follows endless hardcore fully: damage and toughness doubled, spacing three quarters, no countdown warning notes in any game, pipes turned counterclockwise, read from the same hardcore values in modes.ini, plus double gold and its own records.
UNLOCKS (dev, 2026-12-09, in [[project_minigames_plan]]): "Every 5 levels cleared in the previous minigame will unlock the next minigame." Each game opens from the one before it in the list (Doorway Dash from Breakthrough, Sky Climber from Doorway Dash, and so on); the details are settled there (Q30).
Settled (A30 there): a game opens once the one before it has reached level 5 in a single game, any steps and survival.
Docks (dev, 2026-12-09): each game gets its own game document named <game>_minigame.txt (doorway_dash_minigame.txt, sky_climber_minigame.txt and so on), beside the mini_runs.txt overview.
ORDER (dev, 2026-12-09, after 4.5 closed, asked what comes next in 4.6): "I just realized we should of sorted the games by how the practice runs sorts them." practice_choices' order (practice.nvgt): hazards, spikes, mines, projectiles, force fields, animals, insects, walls, real walls, ..., fake doors, real doors, ..., pipes, barriers, winds, vehicles. By each game's first obstacle there: Steel Barrage (spikes), Blast Radius (mines), Short Circuit (force fields), Stampede (animals), Bug Hunt (insects), Breakthrough (fake walls), Sky Climber (real walls), Doorway Dash (real doors), Leak Patcher (pipes), Swerve (barriers), Wild Gust (winds), Takedown (vehicles). Breakthrough shipped first and always open in 4.5. Q32 (Claude): keep Breakthrough first as the starter, then the other 11 in practice order (Steel Barrage next, for 4.6), the list being both the menu order and the unlock chain (recommended); or move Breakthrough to its practice place, sixth, locking it behind five games?
A32 (dev): "I don't mind if the other 5 games are locked, plus 4.3 to 4.5 is not publicly released yet." So the list is fully in practice order, Breakthrough sixth: Steel Barrage, Blast Radius, Short Circuit, Stampede, Bug Hunt, Breakthrough, Sky Climber, Doorway Dash, Leak Patcher, Swerve, Wild Gust, Takedown. The first, Steel Barrage, is always open; 4.6 builds Steel Barrage.
Q33 (Claude): with games built out of order, each game opens from the game before it among those built (in 4.6, Breakthrough from Steel Barrage's level 5), moving back as games are built between them; and a game once opened stays open (recommended)?
A33 (dev): "Yes. Both." Each game opens from the game before it among those built, moving back as games are built between them; a game once opened stays open (saved). Building begins with [[project_steel_barrage_plan]] for 4.6.
Commits (dev): Steel Barrage holds and splits; later games are expected at 2 sections each (code, then docks) and the dev commits each section; Claude says so if a game needs more.
WEAPONS (dev, 2026-12-09): minigames work like practice: only games whose obstacles weapons can hit keep them (Breakthrough, Bug Hunt, Takedown); the rest draw none (mini_game_armed, minirun.nvgt).
FUTURE (dev, 2026-12-09, todo list): "Split the 12 games into 15 games. SInce there are 15 obsticals." The three paired games split, one game per health-taking obstacle: fake doors and fake walls (Breakthrough, built), spikes and projectiles (Steel Barrage, built), vehicles and aircraft (Takedown); real doors stay one game. Names, order and what happens to the two built games to be planned when it's taken up.
SPEED (dev, 2026-12-09, after asking how long top speed takes: about 7.5 minutes, 45 speed-ups of 10 ms every 10 seconds from 500 to 50, roughly level 12 to 15): "I feel like the levels for minigames should be much higher if it takes that long to reach the fastest speed. I want users to go at the fastest speed posible." Claude: much higher win levels collide with the 10 percent compounding rise: strength is 3.7 times full at level 20, 9.5 at 30, 24.7 at 40, 64 at 50, 166 at 60, so a barrier at 40 hits for about 1,980, past 1,000 health. Q29 (Claude): reach top speed sooner in mini runs instead, a speed-up every 2 seconds (top speed in about 1.5 minutes, around level 3 or 4), keeping the win levels, as a [mini_runs] value (recommended); or raise the win levels and slow the rise to match?
A29 (dev): a new value, 2,000 ms ("would 2000ms take like 90seconds? if so, that could be good"). Planned in [[project_mini_speed_plan]]; the win levels stay.
SUPERSEDED IN PART (2026-12-09) by [[project_minigame_split_plan]]: 15 games, one per health-taking obstacle; Steel Barrage is missiles only, Breakthrough fake walls only, Takedown aircraft only, with Razor's Edge (spikes), Crash Course (fake doors) and Road Rage (vehicles) new; every game's doubling is one shared rule from level 4. The other games' designs above stand.
ROADMAP (dev, 2026-12-09, after 4.6 was tagged; "I'd rather fit 4.7 with the easier games first."): 4.7 builds the six easier games in practice order, Short Circuit (force fields), Stampede (animals; threes from level 10 are new), Bug Hunt (insects; the hover shrinking is new), Sky Climber (real walls; rungs and the rung window past the level tables), Leak Patcher (pipes; turns past the tables), Swerve (barriers; side-by-side pairs to 90 percent, an override of barrier_pair_percent); 4.8 builds a shared two-at-once mechanic (two chasers side by side) with Wild Gust, Road Rage and Takedown; Doorway Dash last (real doors outside normal runs, their keys and papers, codes past 6 digits, the per-digit keypad, its inventory on).
PROCESS for 4.7's six (dev, 2026-12-09): "I want to do both sections if possible since they are small. 1 game at a time." Each game is built as one go, code and docks together, tested, then committed by the dev, before the next.
RENAME (dev, 2026-12-09, before building it): "I need a longer name for it because it's too short. Think of 2 word names." Offered Narrow Escape, Close Call, Lane Dodger, Side Step, Quick Swerve, Dead End; the dev chose "Quick Swerve". The barriers game is QUICK SWERVE. The dev also thinks Stampede (built) may be too short; a rename to discuss. Barrier sounds (rescanned): boulder, firewall, pole and powerline themes.
The dev considered "Stampede Crew", then: "I think wild Stampede may be better." Stampede is renamed WILD STAMPEDE (id stampede kept, so records and kept-open flags carry over; its win line unchanged), folded into Quick Swerve's build: the menu name, stampede_minigame.txt to wild_stampede_minigame.txt, mentions in mini_runs.txt, bug_hunt_minigame.txt and game_values.txt, and its 4.7 entry reworded (4.7 not tagged).
The dev asked if Wild Gust is easy: its wind (damage, a quicker lane move per level) is, its double gusts side by side are the shared two-at-once mechanic. Offered building it now with back-to-back doubling; the dev agreed to keep it for 4.8 with Road Rage and Takedown, as designed. 4.7 at 8 of 10 after the six easier games.
RENAME (dev, 2026-12-09): Doorway Dash names its obstacle ("it mentions doors"); offered Open Sesame, Key Code, Lock Master, Lock and Key, Master Key, Code Breaker (the dev: only fits code doors); the dev asked about Locksmith, then, on two-word versions: "breakthrough is one word." The real doors game is LOCKSMITH (id locksmith); its win line "You've unlocked them all" stands.
4.8 (dev, 2026-12-09, after V4.70): the two-at-once mechanic gets its own entry, as Swift Locksmith's codes did ("I like the new macanic as a new entry like the real doors"): 4 entries, the mechanic and one for each of Wild Gust, Road Rage and Takedown.
