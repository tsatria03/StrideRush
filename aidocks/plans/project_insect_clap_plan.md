---
name: project_insect_clap_plan
description: COMPLETE (2026-11-29, 3.2's 2nd entry, both sections at the dev's word, tested at slow and fast speeds): clapping at an insect backfires, making it rush at you and sting; Q&A log
metadata:
  type: project
---

# Insect clap plan

The dev (2026-11-29): "I have a small idea for insex. If you try to clap one to scare it, it will wrk to your disadvantage because it will rush toard you to sting."

## Facts

- Insects (insect.nvgt, [[project_insects_plan]]): fly in belt-wide with a layered countdown; on the meeting step, standing or in the air is a sting at once; crouched, it hovers at your head for insect_dive_time while your weapons can kill it; standing up first or the dive is a sting. A sting is insect_damage through take_damage(), once per insect.
- A clap (both hands together, hand_check() and empty_hand_sound() in forcefield.nvgt) plays clap and calls scare_animal(), which scares the nearest animal within reach. Hands work while crouched. Today a clap does nothing to an insect.
- The animal helper and both master helpers clap only when an animal is in reach.

## Q&A log

Q1. When does a clap set an insect off: any insect within the hands' reach (the window a clap scares an animal from), flying in or hovering (recommended), or only a hovering one? Either way it rushes and stings at once, insect_damage, then it's gone; the helpers' claps never set one off.
A1 (dev): "any insect in reach"

Defaults stated: the sting is an ordinary one (hit sound, hit voice, insect_damage, caught insects, a timed run's hit time); the clap still plays and still scares an animal in reach.
Q2. The changelog wording: "Made it so clapping with an insect within reach now makes it rush at you and sting, instead of doing nothing." (3.2's 2nd); both sections together?
A2 (dev): "Yes. we can do both sections."

## Built (2026-11-29)

- provoke_insect() (insect.nvgt): the nearest unspent insect hovering, or with you inside hand_window_start(meet_x, countdown_start) and not yet past it, gets insect_sting(); called after scare_animal() in empty_hand_sound()'s clap (forcefield.nvgt), so the helpers' claps (specials.nvgt) never call it.
- Docks: a line in insects.txt; the changelog entry.
- Changed in testing (dev): "it works, but it rushes way too fast. I mean as soon as you clapp durring the first countdown note." Claude offered a real rush (recommended) or a smaller reach; dev: "I'll try your first approach". Now a flying insect set off by a clap rushes from where it is to you over insect_rush_time (500 ms, tuning.nvgt), its loop moving in, its countdown cues stopping, then stings; a hovering one stings at once. Then (dev asked how it affects 10 steps a second, where a fixed 500 ms rush would be no faster, or even slower, than its own flight): each insect's rush_time is half its remaining flight time, capped at insect_rush_time (dev: "yes").
