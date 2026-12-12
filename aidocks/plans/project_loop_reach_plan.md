---
name: project_loop_reach_plan
description: COMPLETE (2026-12-11, 5.0's 9th entry, 2 sections): a door loop reach, the vehicles' two fades into modes.ini, so real and fake doors (told apart by the loop's pitch) are heard from further off, as pipes' leak is, plus a reach value in modes.ini for each obstacle already given a stronger fade; from a forum player's request; Q&A log
metadata:
  type: project
---

Status: COMPLETE (2026-12-11), 5.0 at 9 of 20. The plan was committed (38b967e). Section 1 built: the seven values in tuning.nvgt, modes.nvgt and modes.ini (alphabetical in their sections); set_door_loop_reach() at spawn and door_loop_sounds() every frame from run_loop(); winds, projectiles, insects and aircraft multiplying their speed factor by their reach; vehicle_fade renamed vehicle_shot_fade, both vehicle fades now doubles read from modes.ini, passed as floats. Both tests PASSED (2026-12-11: doors heard further off with their pitch clear, tried with real and fake; the others unchanged). Section 2, docks, written (after 57e3714): the changelog entry; game_values.txt's seven lines in their sections; key_locked_doors.txt (with code locked doors pointing to it) and fake_doors.txt saying a door's sound now carries from far off. COMPLETE, 5.0 at 9 of 20.

Where it came from: Sky gamer, in the forum topic ([[reference_forum_topic_feedback]], posts 33 and 46), couldn't tell real doors from fake ones. Claude found two causes: a door's loop, the only sound at the door's pitch (100 real, 80 to 120 fake), fades at the belt's ordinary rate and its files are quiet; and the door warnings (play_countdown(), spawner.nvgt) play at normal pitch for every door. Claude offered A, a door loop reach as pipes have, and B, warnings at the door's pitch. The dev: "Let's do A only. I don't want to modify the countdown. Do the other obsticals have a reach value in modes.ini as well? If pipes only have it, then that needs to be added for those that we already fixed in earlier versions."

The code today: mover_volume_step(factor) (decpool.nvgt) fades a sound at the belt's rate divided by factor, so it's heard further off. Pipes use pipe_loop_reach (2, modes.ini [pipes], its own value). Winds, projectiles, insects and aircraft (the 2.6 fix and later) use their speed factor as the divisor (wind_speed_factor, projectile_speed_factor, insect_speed_factor, aircraft_speed_factor, all in modes.ini), so their reach only evens out their faster approach and can't be changed apart from their speed. Vehicles have vehicle_speed_factor but don't use mover_volume_step(). Doors use the plain belt fade.

## Q&A log

Q1 (the movers' reach): winds, projectiles, insects and aircraft each get a loop reach in their modes.ini section (wind_loop_reach and so on), 1 by default, which multiplies on top of their speed factor's evening-out, so 1 keeps today's sound and 2 makes them carry twice as far; doors get door_loop_reach, 2 by default like pipes, since their loops are quiet. Recommended. The dev asked whether the fixed ones already have values of their own (not the reach); Claude: yes, their speed factors in modes.ini, each doing two jobs (speed and fade), pipes' pipe_loop_reach only the sound; doors have none, and vehicles' speed factor only sets speed; asked whether to add only door_loop_reach. Dev: "Yes, but for the other obsticals, make the reach value 1 by default." Settled: door_loop_reach is added; the other obstacles get a reach of their own too, 1 by default.

Q2 (which others): the five that move (winds, projectiles, insects, aircraft, multiplying their speed factor's fade, and vehicles, which would start using the stronger fade with reach alone), or every obstacle with a loop, still ones too (spikes, mines, force fields, barriers, walls and so on), each 1 by default so nothing changes until a player raises it? Dev: "I mean only the 5 we fixed before." Claude's reading, put as a yes or no: the five given the stronger fade before are winds, projectiles, insects, aircraft and pipes; pipes already have pipe_loop_reach (2, kept), so the four movers get a new value at 1 each, vehicles none. Dev: "would that be 4 since pipes were fixed later?" Claude: yes; the earlier fix (2.6 for winds, projectiles and insects, aircraft built with it) covered four, and pipes came with their reach from the start (4.2). Settled: four new values plus doors'.

## The settled plan

Section 1, the reach values: door_loop_reach (2) in [doors], and wind_loop_reach, projectile_loop_reach, insect_loop_reach and aircraft_loop_reach (1 each) in their sections, in tuning.nvgt and modes.nvgt (1 to 10, as pipe_loop_reach). A door's loop fades at mover_volume_step(door_loop_reach), set as it spawns and kept every frame as pipes' leak is (retune_belt_falloff() resets fades when the speed changes); each mover's fade becomes mover_volume_step(speed factor times its reach). Pipes unchanged.

Section 2, docks only ([[feedback_docks_last_section]]): the changelog entry; game_values.txt's five new lines; the doors documents (fake_doors.txt and the real door ones) saying the loop now carries further.

Proposed changelog entry: Added loop reach values to modes.ini for doors, winds, projectiles, insects and aircraft, so each can be heard from further away, with doors carrying twice as far by default, so you can tell real and fake doors apart by their pitch sooner.

Status: SETTLED (2026-12-11), 2 sections, waiting for the dev to commit it. Reopened before the commit:

The dev asked what Claude had said about vehicles and fading. Correction: vehicles do have a stronger fade of their own (vehicle.nvgt place_vehicle_sound()), as fixed constants in tuning.nvgt: vehicle_engine_fade 0.5 (the engine carries twice as far) and vehicle_fade 0.25 (the shots four times as far); fade shares, lower carrying further, the opposite of a reach. Not in modes.ini. Offered: both into [vehicles] at today's numbers. Dev: "Yes. what would there value names be?"

Q3 (the names): vehicle_engine_fade, as the code calls it, and vehicle_shot_fade, renaming the code's vehicle_fade so it says which sound it is; both 0.05 to 1, where 1 is the belt's own fade. Recommended. Dev: "yes" Settled.

Revised Section 1 adds: vehicle_engine_fade (0.5) and vehicle_shot_fade (0.25, the code's vehicle_fade renamed) moved from tuning.nvgt constants into [vehicles] in modes.ini, 0.05 to 1, today's numbers, so nothing changes.
Revised Section 2 adds: their two game_values.txt lines, and the vehicles document if it speaks of how far they carry.
Revised changelog entry: Added loop reach values to modes.ini for doors, winds, projectiles, insects and aircraft, and engine and shot fades for vehicles, so each can be heard from further away, with doors carrying twice as far by default, so you can tell real and fake doors apart by their pitch sooner.

Status: SETTLED again (2026-12-11), 2 sections, waiting for the dev to commit it.
