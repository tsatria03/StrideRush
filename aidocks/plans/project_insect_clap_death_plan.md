---
name: project_insect_clap_death_plan
description: COMPLETE (2026-11-29, 3.2's 3rd entry, both sections at the dev's word, tested): a practice death from an insect you clapped at says so, as the ladder's fall does; Q&A log
metadata:
  type: project
---

# Insect clap death plan

The dev (2026-11-29): "if an insect kills you when you clap at it, the practice deaths should say so. Is this possible to do? I know ladders has something similar."

## Facts

- practice_death_how() lines in practice_hints.nvgt pick the message by last_caught: "insects" says "A bee stung you. Crouch as it reaches you, then hit it with your weapons before it dives."
- The ladder sets its own causes after its blow (ladder.nvgt: last_caught = "ladder_fall" or "ladder_collapse"), each with its own practice line and its own end_cause_text() in stats_menu.nvgt ("falling off a ladder").
- A clapped insect stings through insect_sting() (insect.nvgt), which calls stat_caught("insects") (last_caught "insects", caught_insects counted); provoke_insect() sets rushing, or stings at once if it was hovering ([[project_insect_clap_plan]]).

## Q&A log

Q1. The practice death line: "A bee stung you because you clapped at it. Never clap at an insect: crouch as it reaches you, then hit it with your weapons." (the insect's own kind, as the current line); the results' death outcome "an insect you clapped at stinging you"; still counted as caught by insects.
A1 (dev): "that works."

Q2. The changelog wording (3.2's 3rd): "Made it so a practice death from an insect you clapped at now tells you that's what stung you, and to crouch and fight insects instead." Both sections together?
A2 (dev): "Yes. that works. If I find a bug, then I'll let you know to split the commit after it passes."

## Built (2026-11-29)

- insect.provoked, set in provoke_insect(); insect_sting() sets last_caught = "insect_clap" after stat_caught("insects") when provoked; its practice line (practice_hints.nvgt) and end_cause_text() (stats_menu.nvgt); a free run on no deaths requeues an insect for it (endrun.nvgt).
- Noticed, not changed: free_requeue(last_caught) also receives vehicle_shots, aircraft_shots, ladder_fall and ladder_collapse, which aren't obstacle types, so a no-deaths free run may queue nothing useful for those; worth checking with the dev.
- Docks: insects.txt's practice line; the changelog.
