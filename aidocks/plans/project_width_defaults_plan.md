---
name: project_width_defaults_plan
description: COMPLETE (2026-12-12, 5.2's 5th and 6th entries, 2 sections): eight Positioning tab kinds defaulting to 0 percent minimum and maximum (centred), and a Ladder grabs kind of its own, after the dev's long play; Q&A log
metadata:
  type: project
---

Status: SETTLED (2026-12-12), 2 sections (the last docks only), for 5.2's 5th and 6th entries, committed (2c2149f). Both sections built and passed (2026-12-12, the dev tested without the steps: "Everything checks out."). 5.2 is the last version ([[project_final_version]]), at 6 of 10 with these two.

The dev (2026-12-12): "After playing the game for quite a while, I decided to change some of the values for the positioning tab in the settings menu. Here are the ones I want changed, put them to 0 percent for min/max. Character give, Character wooshes, Door interactions, Floor repairs, Ladder climbs, Wrench grabs, Switch presses, Item pickups. I also noticed that ladder grabs are missing from the list."

The code today ([[project_channel_width_plan]]): width.nvgt's 16 kinds, width_min_percents and width_max_percents all 50; the eight named are width_give, width_wooshes, width_doors, width_floors, width_ladders, width_wrenches, width_switches and width_pickups. width_ladders covers both a ladder's grab (ladder.nvgt grab_ladder(), side_pan(width_ladders)) and every rung (its step), which is why no separate Ladder grabs line exists, while a pipe's grab has Wrench grabs. 0 percent on both sides plays a kind's sounds in the middle (width_pan() scales the pan by 0). The widths are saved by id in settings.srf (width_min_<id>, width_max_<id>, savefuncts.nvgt), every save writing all of them.

## Q&A log

Q1 (Ladder grabs): a 17th kind, width_ladder_grabs, id "ladder_grabs", listed as "Ladder grabs" right before "Ladder climbs", taking the ladder's grab sound from width_ladders, which keeps the rungs; 0 percent by default like the others named, so a grab and its climb stay together unless set apart. Asked, recommending that. Dev: "Put it after ladder climbs." Settled: "Ladder grabs" right after "Ladder climbs", the rest as proposed (its own kind, the grab sound moved to it, 0 percent by default).

Q2 (players' saved widths): every save writes all 16 widths, so an existing player already has 50 saved for each and the new defaults would only reach new players and anyone who deletes their game settings. Or the eight change once for everyone at their next launch, through a saved marker, as the buffer interrupt default did, after which their own changes stay. Asked.
Dev: "switch once if possible." Settled: a one-time switch through a saved marker.

## The plan

Section 1, code: width.nvgt gains width_ladder_grabs right after width_ladders (the kinds after it moving up one; saved by id, so nothing saved is lost), id "ladder_grabs"; width_min_percents and width_max_percents default to 0 for give, wooshes, doors, floors, ladders, ladder_grabs, wrenches, switches and pickups, 50 for the rest; ladder.nvgt's grab plays at side_pan(width_ladder_grabs); settings_menu.nvgt's Sound type list gains "Ladder grabs" after "Ladder climbs"; savefuncts.nvgt, reading the widths, puts the eight to 0 once when settings.srf has no width_centred_hands marker, and writepreffs() saves the marker.

Section 2, docks only ([[feedback_docks_last_section]]): the changelog entries; the readme's Positioning tab line; the language template.

Changelog entries, 5.2's 5th and 6th, newest on top (dev: "good as written"; settled):
- Added ladder grabs to the positioning tab of the settings menu, just after ladder climbs, so grabbing a ladder has a channel width of its own, in the middle by default.
- Made it so character give, character wooshes, door interactions, floor repairs, ladder climbs, wrench grabs, switch presses and item pickups, in the positioning tab of the settings menu, now play in the middle by default, at 0 percent, changed once for everyone, after which your own settings stay.

Sections 1 and 2 built together (2026-12-12, the dev: "Commited. do sections 1 and 2."): width.nvgt's width_ladder_grabs (10) after width_ladders, the later kinds moved up one, 17 ids, the defaults 0 for give, wooshes, doors, floors, ladders, ladder_grabs, wrenches, switches and pickups, and width_centred_ids; ladder.nvgt's grab at side_pan(width_ladder_grabs); settings_menu.nvgt's "Ladder grabs" after "Ladder climbs"; savefuncts.nvgt puts the eight to 0 when settings.srf lacks width_centred_hands, and writepreffs() saves it true. Docks: the two entries on top of 5.2; the readme's Positioning line (the hands' sounds start at 0, ladder climbs and ladder grabs listed); movement.txt's hand sounds sentence ("can play on the side ... though they start in the middle"); the language template ("Ladder grabs" added).
