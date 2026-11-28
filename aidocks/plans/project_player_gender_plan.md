---
name: project_player_gender_plan
description: COMPLETE (2026-11-28, 3.1's 2nd entry, 2 sections): choosing the player's gender, which picks main/misc/player/gender/male or female for the voice sounds (death, hit, land, rise); Q&A log
metadata:
  type: project
---

# Player gender plan

The dev (2026-11-28): "I want to be able to choose my player's gender, but I'm not sure where it should go."

## Background

- The dev's sound reorg (3.1's first entry, 518a496) split main/misc/player into player/global (shared) and player/gender/male and player/gender/female, each with death1-5, hit1-5, land and rise. All the code uses gender/male for now ([[project_sound_layout]]).
- The voice paths sit in about a dozen files (player.nvgt, lives.nvgt, endrun.nvgt and the obstacles' hit sounds); one helper returning the chosen folder would replace them.

## Q&A log

Q1. Where does the choice go? (Recommended: a "Player gender" list in the settings menu's Game tab, saved with the settings and open mid-run through F2; not asked at first start, before every run, or in the game menu.)
A1 (dev): "What about a gender list, before health format? called gender." A Game tab list captioned "Gender", after the volume sliders and before the health format.

Q2. The choices and default, and a sample sound as you move through them? (Recommended: Male then Female, starting on Male so nothing changes until chosen; no example text; a sample optional.)
A2 (dev): "call it character gender, and no audio samples." Captioned "Character gender"; Male then Female, starting on Male; no samples.
Defaults stated: only the voice sounds change (hit, death, land, rise); saved in settings.srf, reset to Male; a mid-run change through F2 applies from the next sound.
Dev: "the global folder is for shared sounds between male and female." Confirmed: player/global is shared by both genders and never changes with the setting.

Q3. The changelog wording: "Added a character gender list in the game tab of the settings menu, before the health format, which chooses whether your character's hits, deaths, landings and jumps sound male or female." Two sections, code then docks.
A3 (dev): "oh yes. that works."

## Settled design

- A Game tab list captioned "Character gender", after the volume sliders and before the health format, with Male then Female; starts on Male.
- Saved in settings.srf (a character_gender int, 0 male, 1 female), reset to Male by reset settings; open mid-run through F2, applying from the next sound.
- One helper returning "main/misc/player/gender/male/" or ".../female/", used by every voice path (death, hit, land, rise) in place of gender/male; player/global never changes.
- No audio samples in the list.

## Sections (PLAN SETTLED 2026-11-28)

1. Code: the setting (dec.nvgt), saving and loading (savefuncts.nvgt), the list with save and reset (settings_menu.nvgt), the voice helper and the repointed voice paths, template.lng.
   BUILT and tested 2026-11-28 (all 3 passed: the list before the health format; the female voice with the shared sounds unchanged; a mid-run change through F2, and the choice kept across restarts). voice_folder() in player.nvgt; 22 voice paths in 16 files.
2. WRITTEN 2026-11-28 (no tests for docks); PLAN COMPLETE. Docks: the readme's Game tab paragraph, then the changelog entry (3.1's 2nd of 10).
