---
name: project_swing_voices_plan
description: COMPLETE (2026-11-28, 3.1's 4th entry, 2 sections, tested by the dev): the character's voice on melee swings, swing1-3 in main/misc/player/gender/male and female, so it follows the character gender setting; Q&A log
metadata:
  type: project
---

# Swing voices plan

The dev (2026-11-28): "the swing sounds are for melee weapons." and "Let's do the melee swings first, as that's the easyest."

## Facts

- swing1-3 sit in both voice folders (main/misc/player/gender/male and female), committed in 64bfd2c, so voice_folder() (player.nvgt) picks the right one ([[project_player_gender_plan]]).
- A melee press runs start_swing() (weapons.nvgt): the weapon's own *fire* sound plays at once through p, the hit lands after melee_swing_times (scaled by Quick Swings and Clumsy Swings), then melee_recovery_times must pass. Melee is the bat, boot, club, dagger, fist, hammer, knife and sword.

## Q&A log

Q1. How often does the voice play: every swing with one of three at random (recommended), or only some swings, such as 1 in 3?
A1 (dev): "It should play on every swing"

Q2. The changelog wording: "Added a voice to every melee swing, which you hear along with the weapon's own swing and which follows your character gender." Two sections.
A2 (dev): "Yes. please do both sections, then I'll test"

## Sections (both built together at the dev's word, 2026-11-28)

1. Code: start_swing() (weapons.nvgt) plays voice_folder() + "*swing*" through p with the weapon's *fire*, only when a swing starts.
2. Docks: a line in weapons.txt, the changelog entry (3.1's 4th of 10).
