---
name: project_pipe_touches_plan
description: COMPLETE (2026-12-07, 4.2's 6th and 7th entries, 3 sections): the dev's pipe suggestions after their sound changes, hold.ogg looping while you have the wrench and the leak heard from further off (pipe_loop_reach); Q&A log
metadata:
  type: project
---

# Pipe touches plan

Follows [[project_pipes_plan]]. The dev, 2026-12-07: "I have a suggestion for pipes, but first, look at the last 2 commits." Their sound commits on the steel theme: grab1 to grab.ogg and grab2 removed (10da121); loop1 to loop.ogg, loop2 renamed hold.ogg, the sprays down from three to two (cfdafff). pipe.nvgt's wildcards ("*loop*", "*grab*", "*spray*") still find them all; hold.ogg was new and unplayed.

## Section 1 (built and passed, 2026-12-07)

The dev: "Exactly right. First, make hold.ogg play when you grab the pipe. This sound is looping untill something happends to the pipe, like you fail and or succeed". Built in pipe.nvgt: pipe.holdslot, hold started looping (stationary) right after grab in the grab code; stop_pipe_hold() called from stop_pipe_loop(), so it stops as the pipe goes tight (before place), bursts, or is removed or cleared, and from pipe_check() when a slide or flight carries you past a grabbed pipe; a slip leaves it playing. The header comment no longer names loop1 and loop2. The dev: "That was for section 1, witch by the way passed."

## Q&A log

Section 2 (2026-12-07): the dev: "make it so the pipe's loop sound is closer to hear. I remember you did something like this for other obsticals in the passt, like projectiles." Claude explained mover_volume_step() (decpool.nvgt: a sound's fade at the belt's rate divided by a speed factor, retuned every frame), used by projectiles, insects, winds and aircrafts, and proposed the same for the leak loop only, a factor of 2 as pipe_loop_reach in modes.ini. Dev: "I believe so yes. Is that just for projectiles? Or do other obsticals also have this" (answered: only those four movers so far; pipes the first still obstacle). BUILT (not yet tested): pipe_loop_reach (2, tuning.nvgt, [pipes] in modes.nvgt and modes.ini), pipe_loop_sounds() from pipe_update() every frame setting each leak loop's volume_step to mover_volume_step(pipe_loop_reach).
Test: "It passed, sort of, but sometimes I notice that the volume of the loop is quiet, but then abruptly goes up ... I think it's a code thing. I bet it has to do with multiple loops playing. For example after it birsts, or you run int one." Cause, not the bursts: a loop started at the belt's fade (play_2d()), and pipe_loop_sounds() set its volume_step without applying it, so the closer fade was only heard at the next step's listener move, a jump up (half a second at slow speeds); a speed change did the same. Fixed: set_pipe_loop_reach() applies the fade at once through update_sound_positioning_values(), right after the loop starts and whenever it differs (after retune_belt_falloff()).
Retest PASSED ("Now it passed. Section 2 is good."). Section 2 COMPLETE.

Section 3, docks (2026-12-07): the dev: "Section 3 can be the 2 change log entries from sections 1 and 2." Claude proposed the two entries and the pipes.txt and game_values.txt lines; dev: "Yes." Written: "Made it so a pipe now plays a holding sound while you have its wrench, looping until the pipe is tight or bursts." and "Made it so a pipe's leak is now heard from further away as it comes, with a pipe loop reach value in modes.ini to change how far it carries." (6th and 7th of 4.2, the leak one on top); pipes.txt's countdown and grab lines; game_values' pipe_loop_reach. COMPLETE.
