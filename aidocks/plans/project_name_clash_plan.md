---
name: project_name_clash_plan
description: COMPLETE (2026-12-09, 4.8's 2nd entry): three achievements share names with minigames (Quick Swerve, Blast Radius, and Locksmith inside Swift Locksmith); which side is renamed and the new names; Q&A log
metadata:
  type: project
---

# Name clash plan

Status: COMPLETE (2026-12-09), 4.8 at 2 of 10. Found while building Fierce Gust ([[project_fierce_gust_plan]]); the dev: "I think we'll need todo this after this plan." Before Road Rage.

The clashes (achievements.ini, sdr/data/config/decompiled/game):
- [barriers_*] lifetime ladder rung "Quick Swerve": "Dodge %threshold% barriers over all your runs." Same name as the barriers minigame (4.7).
- A hidden mishap rung "Blast Radius": "Get hit by mines %threshold% times over all your runs." Same name as the mines minigame (4.6).
- A keys rung "Locksmith": "Use %threshold% keys over all your runs." Inside the real doors minigame's name, Swift Locksmith (4.7).

How each side is keyed: an achievement is saved and earned by its section id (a.id, achievements.nvgt), its name only shown, so renaming one keeps every save's progress; a minigame's records and kept-open flag go by its id too (mini_<record>_<game>_<way>, mini_open_<game>), but its name runs through its document's title and file, mini_runs.txt, game_values.txt, the changelog entries of 4.6 and 4.7 and the language files.

## Q&A log

Q1 (Claude): which side is renamed. (a) The three achievements: only their name lines in achievements.ini and the language files change, saves keep every earned one, and the player docs never name achievements, so no document changes (recommended). (b) The minigames: documents, file names, lists and old changelog entries reworded.
A1 (dev): "Rename the 3 achievements."
Q2 (Claude): the new names, each checked against every achievement and minigame name (Lane Changer and Key Holder are taken): barriers_10 Sidestep (recommended) or Close Shave; keys_used_100 Open Sesame (recommended) or Master Key; hit_by_mines_100, hidden, Shrapnel Magnet (recommended) or Mine Magnet.
A2 (dev): "I like sidestep, and Open Sesame. I'm not sure what to pick for the mine one." barriers_10 is SIDESTEP, keys_used_100 OPEN SESAME.
Q3 (Claude): the mine one sits between Big Kaboom (10 hits) and Walking Explosion (500) on the same ladder, so a name that climbs between them: Shrapnel Magnet (recommended), Chain Reaction, Human Fireworks, Hot Foot; all checked free.
A3 (dev): "What about chane reaction?" hit_by_mines_100 is CHAIN REACTION. PLAN SETTLED (2026-12-09).

## Build (one go)

achievements.ini's three name lines: barriers_10 Quick Swerve to Sidestep, keys_used_100 Locksmith to Open Sesame, hit_by_mines_100 Blast Radius to Chain Reaction; the language template refreshed and english.lng synced. Ids unchanged, so earned ones stay earned. The changelog entry (Q4) and no document changes (the game documents never name achievements).
The dev: "For the change log, look and see if achivements are named. If they are, then you can add one." They are: Swatter and Pest Control (the insects entry) and Every Door Open (a fix). So the rename gets an entry, 4.8's 2nd. The mine one is hidden, so naming it would spoil it ([[feedback_no_achievement_spoilers]]).
Q4 (Claude): the entry "Made it so the Quick Swerve and Locksmith achievements are now called Sidestep and Open Sesame, and a hidden one has a new name too, so no achievement shares a name with a minigame." (recommended), or naming all three?
A4 (dev): "I like that, keep one of the names hidden." The entry stands as worded. PLAN SETTLED (2026-12-09).
BUILT in one go (2026-12-09): the three name lines in achievements.ini; the entry, 4.8's 2nd; the language template refreshed and english.lng synced (6 lines each way). No code names the three.
Test (achievements menu: Sidestep and Open Sesame with their descriptions, the old names gone, earned ones kept): PASSED. PLAN COMPLETE (4.8 at 2 of 10). Road Rage next.
