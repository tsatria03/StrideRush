---
name: project_ledge_lanes_plan
description: COMPLETE (2026-11-29, 3.2's 6th and 7th entries, 3 sections): ledges move to traps/<hazards|floor_breakers>/ledge with each theme's old fall now drop; switching lanes on a ledge drops you into the hazard or floor breaker, with the ledge's fall; Q&A log
metadata:
  type: project
---

# Ledge lanes plan

## The dev's sound reorg (b6f7f2c, then uncommitted fixes, 2026-11-29)

- platforms/ledge is gone; platforms holds only surfaces (concrete, concrete2 to concrete8).
- traps/hazards/ledge and traps/floor_breakers/ledge each hold fall, land and step1-5, shared by every theme of that kind.
- Each hazard theme keeps loop and drop (electricity drop1-2); drop is the old fall, heard as you fall into it. A floor breaker theme's fall is now drop too. Claude removed the leftover fall, land and step files from eight hazard themes at the dev's word.
- Why (dev): "The reason why I moved the ledge in the first place is because I could not find any scuff sounds for them for the manual step plan."

## The dev's new rule

"the ledge fall sounds will now have 2 uses. 1. it will play if you somehow dye on a ledge like you said. 2. it will play if you end up switching lanes while moving on the ledge. When this happends, you'll be dropped in the hazard. The abuv also applies to floor breakers as well."

## Facts

- A hazard's ledge runs from its countdown start (5 steps before) to ledge_after_tiles past it (on_ledge(), hazard.nvgt); a floor breaker's from its countdown start to ledge_after_tiles past the hole. tile_at() (surface.nvgt) returns "ledge" there, read by play_step(), play_landing() (player.nvgt) and end_run_hit()'s tile fall (endrun.nvgt), all from env_root/platforms/<tile>, now missing for ledges.
- Lanes change at any time today (lane_input(), lane.nvgt), except at a floor breaker's edge while repairing and on ladders.
- A fall into a hazard or floor breaker ends the run (end_run_hazard(), end_run_floor()), or is a practice death in practice and free runs on practice or no deaths (set_down_deaths()).

## Q&A log

Q1. When does a lane change drop you in? (Recommended: only on the ground, so a lane change mid-jump is safe; on the whole ledge, before and after; never while repairing a floor breaker, where the lane keys already do nothing. Alternative: only the ledge before.)
A1 (dev): "I like your first choice."

Q2. What plays: the ledge's fall first, as you slip off the edge, then the usual: beside a hazard its drop; beside a floor breaker its drop with the death voice; then the run ends, or a practice death sets you down past it (set_down_deaths())?
A2 (dev): "Yes."

Q3. What's said: practice death "You switched lanes on a hazard's ledge and fell in. Stay in your lane at the edge, or jump before you switch." (and "a floor breaker's ledge"); results outcome "slipping off a hazard's ledge" or "slipping off a floor breaker's ledge"; a no-deaths free run sends back a hazard or floor breaker.
A3 (dev): "yes that works."

Q4. The changelog, two entries (3.2's 6th and 7th): "Made it so the ledges around hazards and floor breakers now each have their own sounds, while falling into a hazard or floor breaker has a sound of its own too." and "Added a danger to ledges: switching lanes while you're on the ground at a hazard's or floor breaker's edge now drops you into it, so stay in your lane or jump before you switch." Three sections.
A4 (dev): "yes. that works. Please commit the plan after. I would commit myself, but I don't wanna commit the manual step plan along with it."

## Settled design

- Ledge sounds from traps/hazards/ledge beside a hazard and traps/floor_breakers/ledge beside a floor breaker (a helper returning the ledge folder for a tile, or the surface's platforms folder off a ledge): steps (play_step()), the tile's landing (play_landing()), and the tile's fall after a death on a ledge (end_run_hit()).
- Falling into a hazard plays its theme's drop (was fall); a floor breaker's fall plays its theme's drop with the death voice.
- A lane change on the ground on a ledge (not mid-jump, not while repairing) drops you in: the ledge's fall, then the hazard's drop, or the floor breaker's drop with the death voice; then the run ends, or a practice death sets you down past it. Its own causes, with practice lines "You switched lanes on a hazard's ledge and fell in. Stay in your lane at the edge, or jump before you switch." (and a floor breaker's), results outcomes "slipping off a hazard's ledge" and "slipping off a floor breaker's ledge", and a no-deaths free run sending back a hazard or floor breaker.

## Sections (PLAN SETTLED 2026-11-29)

1. The sound repoint: the ledge folders for steps, landings and the death fall, and drop for falling in.
   BUILT and tested 2026-11-29 (all 3 passed: hazard ledges and drop; floor breaker ledges and drop with the death voice; a fatal animal blow on a hazard's ledge playing the ledge's fall). ledge_folder_at() (hazard.nvgt) and tile_folder() (surface.nvgt) replace tile_at()'s "ledge". Added in testing at the dev's word: "please make hazards nd floor breakers play there ledge sounds even though footsteps are off. I know ladders still play them." and "the ledge steps do not play after I set the fot step volume to 0 percent. They are supposed to play no matter what, just like ladder steps." So a ledge's steps play with footsteps off and at full volume whatever the footsteps slider says. The free run and settings docs need to say so (section 3).
2. The lane slip: the drop in lane_input(), its sounds, causes, practice lines, results outcomes and the free run send-back, template.lng.
   BUILT and tested 2026-11-29 (all 4 passed: a hazard slip; a lane change mid-jump safe; a floor breaker slip, heard with its drop briefly silenced by a temporary line, since removed; the practice death line and set-down). ledge_slip() (hazard.nvgt), checked first in lane_input(); ledge_slip_clip played by play_ledge_slip_clip() (endrun.nvgt) in each ending; causes hazard_ledge and floor_breaker_ledge. Changed in testing (dev): "The ledges fall sound is supposed to play at the same time as the hazard's drop sound." So the ledge's fall starts through p without blocking, with the drop. The dev then evened the sound levels and renamed the floor breaker theme air to hole, and added wind7 (no code needed).
3. WRITTEN 2026-11-29 (no tests for docks); PLAN COMPLETE. Also free_runs.txt and the readme's Game tab, for ledge steps with footsteps off or turned down. Docks: hazards.txt, floor_breakers.txt, movement.txt and customizing_sounds.txt (platforms/ledge is gone), then the two changelog entries.
