---
name: project_volumes_tab_plan
description: COMPLETE (2026-12-01, 3.4's 10th entry, 1 section): every volume slider moved to a new Volumes tab of the settings menu; Q&A log
metadata:
  type: project
---

# Volumes tab plan

The dev (2026-12-01), after the character volume ([[project_character_volume_plan]]): "Last setting adjustment. The volumes should be moved to a new volumes tab. All of them." Started with 3.4 at 9 of 10 (uncommitted: the label rename and the menu music default).

## Facts

- The settings menu (settings_menu.nvgt) is one audio_form window with a Category tab panel: from the main menu General, Game, Joystick, Keyboard, Menu, Sound, Speech (alphabetical); F2 mid-run only Game, Menu and Speech.
- The Game tab opens with five sliders (Ambience, Character, Footsteps, Heartbeat, Music volume), there mid-run too; the Sound tab, main menu only, opens with Menu music volume and Master game volume.

## Q&A log

Q1 (Claude, 2026-12-01). A Volumes tab, last after Speech to keep the tabs alphabetical, holding every slider in alphabetical order: Ambience, Character, Footsteps, Heartbeat, Master game, Menu music, Music volume; from F2 mid-run, the tab is there too, with the five it has today mid-run (menu music and master stay main menu only, as now); the Game and Sound tabs keep the rest. 3.4's 10th entry, filling it: "Made it so every volume slider in the settings menu now sits in a volumes tab of its own, from the ambience and character volumes to the menu music and master game volumes." Recommended: as described.
A1 (dev): "Yes, but a few corrections. 1. rename master game to master. 2. these volumes will always be visible. No context dependent". So the Volumes tab, last, holds Ambience, Character, Footsteps, Heartbeat, Master, Menu music and Music volume, all seven always there, F2 mid-run included (the menu music and master sliders no longer main menu only); "Master game volume," becomes "Master volume,". The entry: "Made it so every volume slider in the settings menu now sits in a volumes tab of its own, from the ambience and character volumes to the menu and master volumes."

## Section (PLAN SETTLED 2026-12-01)

1. The Volumes tab, the renamed master slider, all seven sliders at every visit; the docks: the readme's settings tabs and 3.4's 10th entry.
A2 (dev): "the master volume should be the last slider, and the menu music volume should be renamed to menu volume". Order: Ambience, Character, Footsteps, Heartbeat, Menu, Music, then Master last; "Menu music volume," becomes "Menu volume,". The entry ends "to the menu and master volumes."
A3 (dev): "Actually, the game prefix can come back now that the volume tab will be there. Here are the new laybles, in the new order. game ambience, game music, game footsteps, game heartbeat, menu music, master sound". The character slider isn't in the list; asked where it goes. With the prefix back, 3.4's 9th entry (uncommitted) keeps only the menu music default.
A4 (dev): "it should go before footsteps". The Volumes tab, last in the settings menu, always showing all seven, in this order: "Game ambience volume,", "Game music volume,", "Game character volume,", "Game footsteps volume,", "Game heartbeat volume,", "Menu music volume,", "Master sound volume," (renamed from Master game volume). 3.4's 9th entry cut to the menu music default: "Made it so the menu music now starts at full volume, 100 percent, when you first play or reset your settings." The 10th: "Made it so every volume slider in the settings menu now sits in a volumes tab of its own, from the game ambience and character volumes to the menu music and master sound volumes."

## Build log

Section 1 BUILT (2026-12-01, on d100f27, the dev's commit of the label rename and menu music default, so this undoes the rename): settings_menu.nvgt adds "Volumes" last to the Category panel (tab_volumes, 7 from the main menu, 3 from F2) and creates all seven sliders there just before save settings, in the settled order and names; the Game tab starts at the character gender, the Sound tab at HRTF; menu music and master are now made at every visit, so F2 can change them too (apply_volume_settings() already sets both at once). The comments naming the sliders follow. Docks: the readme's Game and Sound lines lose their volumes, a new Volumes line after Speech, F2's tabs gain volumes; the changelog: 8th back to "a game character volume slider", the 9th the menu music default alone, the 10th the volumes tab, 3.4 FULL at 10 of 10. Language: the five game captions back, Master sound volume; english.lng synced.
- Before the test, the dev: "rename the volumes tab to volume, and rename master sound volume to master volume." The tab is Volume, the last slider "Master volume,"; the readme and the 10th entry ("a volume tab of its own ... to the menu music and master volumes") follow.
- Then the dev: "1. rename footsteps to say footstep in the volume tab. 2. hide the following volumes from the f2 shortcut. character, footstep, menu, and master" (reversing A1's always visible). The slider is "Game footstep volume,"; from F2 the Volume tab holds only game ambience, music and heartbeat (the other four made only from the main menu, their reads guarded); the readme's Volume line says so.
- Test 1 passed (the Volume tab's seven in order, the Game and Sound tabs without sliders, F2 with the three). PLAN COMPLETE (2026-12-01).
