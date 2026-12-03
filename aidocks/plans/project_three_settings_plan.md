---
name: project_three_settings_plan
description: COMPLETE (2026-12-02, 4 sections, 3.7's 7th to 9th entries): a General tab setting to stop rewriting a missing modes.ini, a Game tab setting for item pickup speech (after ToyMania), and a silent pause while the window is out of focus; one section each; Q&A log
metadata:
  type: project
---

# Three settings plan

The dev (2026-12-02): "Are the following suggestions dooable? the first belongs in the general tab of settings. The second belongs in the game tab. Add a setting to disable regenerating the tuning config upon game relaunch. Add a setting to disable speech feedback for collected items. Look at toy mania for this. Make the game pause if you get out of the window, and resume if you go back. It will pause and resume with no pause/resume sounds." Claude: all doable. The dev: "Let's make 1 plan, but 1 section per change."

## Facts

- load_modes() (modes.nvgt) is the first call in main() (sdr.nvgt), before readpreffs(); it writes modes.ini fresh when missing (modes_write()).
- The General tab (settings_menu.nvgt): language, the startup update check, reset settings.
- ToyMania (read only): speak_item_collects, "Enable item collect speech feedback.", checked before each collect's speak_buffer() (item.nvgt, key.nvgt, toy.nvgt), saved in its settings.
- Stride Rush pickups speak just the item's name to the items buffer (ammo.nvgt, capsule.nvgt, glider.nvgt, goldpack.nvgt, keys.nvgt, potion.nvgt, powerup.nvgt, shield.nvgt, specials.nvgt, teleporter.nvgt among them).
- Focus: is_window_active(); focus_mute_check() and speech_away() (soundfuncts.nvgt) back mute_audio_unfocused and mute_speech_unfocused.

## Q&A log

Q1 (Claude): the modes.ini setting: a General tab checkbox after the startup update check, "Write modes.ini again when it's missing", on by default (today's behavior); off, a deleted modes.ini stays deleted and the game runs on its own values. readpreffs() moves before load_modes() in main() so the setting is known in time. Recommended.
Claude said each section would hold its own docs. The dev: "No no. each section will only have the code changes. The dock section will cover the change log entry." So sections 1 to 3 are code only, section 4 all the docs and the three changelog entries. Q1 still open.
A1 (dev): "yes."
Q2 (Claude): the pickup speech setting: a Game tab checkbox after "Enable item giving sounds", "Enable item collect speech feedback" (ToyMania's wording, in the tab's Enable style), on by default; off, picking up an item (by hand, the item helper or a slide) says nothing and adds no buffer line, as ToyMania skips both, its sounds still playing; powerups excluded, since their speech says what just changed; other item messages ("You got 7 rounds of ammo.", "Shield on.") kept. Recommended.
A2 (dev): "the checkbox will go before the item sounds. Also it only covers pure items from your inventory that you collect." So before "Enable item giving sounds", and only the pickups that go into the inventory (ammo packs, gold packs, hand gliders, hand teleporters, health potions, life capsules, steel shields, keys); powerups, slides and trampolines on the belt, and every other message, untouched.
Q3 (Claude): the focus pause: a Game tab checkbox after "Ask to quit the run when pressing escape", "Pause the run when the game is not in focus", on by default; only during a run (menus and dialogs already wait), freezing everything the pause menu freezes, silently both ways, no speech. Recommended.
A3 (dev): "I agree with that." The dev asked whether the item giving sounds checkbox only covers belt pickups. Claude: yes, item_give_sounds (dec.nvgt) is checked at the same eight pickups (ammo.nvgt, capsule.nvgt, glider.nvgt, goldpack.nvgt, keys.nvgt, potion.nvgt, shield.nvgt, teleporter.nvgt), the very set the new speech setting covers.
Q4 (Claude): the changelog entries, newest on top: "Added a setting to the game tab to pause a run silently while the game is out of focus, carrying on when you come back, on by default."; "Added a setting to the game tab to turn off speech when you pick up an item into your inventory, on by default."; "Added a setting to the general tab to turn off writing modes.ini again when it's missing, so a deleted modes.ini stays deleted and the game runs on its own values, on by default." (3.7 at 9 of 10). On a yes the plan is settled.
A4 (dev): "Perfect! agreed." PLAN SETTLED (2026-12-02).

## Section plan (SETTLED 2026-12-02)

Each code section saves its setting in settings.srf (dec.nvgt, savefuncts.nvgt), resets it with reset settings, adds its label to the language files, and ends with test steps.
1. modes.ini: rewrite_modes_ini (on), "Write modes.ini again when it's missing" after the startup update check in the General tab; readpreffs() before load_modes() in main(); load_modes() writes a missing file only when it's on.
2. Pickup speech: item_collect_speech (on), "Enable item collect speech feedback" before "Enable item giving sounds" in the Game tab; the eight inventory pickups (ammo, capsule, glider, goldpack, keys, potion, shield, teleporter) log their name to the items buffer silently when it's off (add_buffer_item("items", translate(name), false), as a muted buffer does) instead of speak_buffer().
3. Focus pause: pause_unfocused (on), "Pause the run when the game is not in focus" after "Ask to quit the run when pressing escape" in the Game tab; during a run, out of focus freezes what the pause menu freezes, silently, until the focus returns.
4. Docks: the readme's settings lines and any game documents that list them, the three changelog entries (3.7 at 9 of 10); plan COMPLETE.
- The dev (after settling): "for the collect speech, it will still log it to the item buffer right?" Claude: Q2 had said no buffer line (ToyMania skips both), but the buffer can log without speaking (add_buffer_item(..., false), buffer.nvgt, the path speak_buffer() already takes for a muted buffer), so off now only silences the speech and the name still goes into the items buffer; section 2 updated.

## Build log

Section 1 BUILT (2026-12-02, on 307df0c): rewrite_modes_ini (dec.nvgt, on), read and saved in settings.srf (savefuncts.nvgt), the General tab checkbox after the update check (main menu only, like it), reset settings turning it on; readpreffs() now before load_modes() in main() (sdr.nvgt); load_modes() writes a missing file only while it's on. build/lang_template.py's good_line() skipped any line naming a .ini (or other) file, so the label never reached the template: it now skips only a bare file name with no space, which also brought in three error lines it had always missed (keyboard.ini and joystick.ini saves, joystick.ini loading); template and english.lng 1785 lines.
- Tests 1 to 3 passed (2026-12-02): the checkbox showed after the update check; unchecked and saved, modes.ini removed (Claude, a copy kept), a relaunch left it missing; checked again, a relaunch wrote it back, identical to the shipped file. Section 1 COMPLETE.
Section 2 BUILT (2026-12-02, on 382d149): item_collect_speech (dec.nvgt, on), saved in settings.srf, the Game tab checkbox "Enable item collect speech feedback" before "Enable item giving sounds" (in runs too, like it), reset settings turning it on; speak_collect() in inventory.nvgt speaks the name to the items buffer, or with it off logs it silently (add_buffer_item("items", translate(name), false)); the eight pickups (ammo, capsule, glider, goldpack, keys, potion, shield, teleporter) call it instead of speak_buffer(). Language: 1 line added (1786).
- The dev: "rename the layble to say enable item collect announcements." The label is now "Enable item collect announcements".
- The dev: "since give has, ing. rename collect to collecting." Label "Enable item collecting announcements". Test 1 passed (setting off: pickups made their sounds, no names spoken).
- Test 2 passed (the unspoken name was in the items buffer). The dev: "Final name, item giving announcements." Label "Enable item giving announcements", paired with "Enable item giving sounds".
- Test 3 passed (checked again, names spoken). Section 2 COMPLETE.
Section 3 BUILT (2026-12-02, on 0615608): pause_unfocused (dec.nvgt, on), saved in settings.srf, the Game tab checkbox "Pause the run when the game is not in focus" after the escape question, reset settings turning it on; focus_pause_check() in pause_menu.nvgt, called from run_loop() after focus_mute_check(): out of focus it runs pause_game(), waits (focus_mute_check() still following) until the focus returns, then resume_game(), the same silent pair F1 and F2 use. Language: 1 line added (1787).
- Tests 1 to 3 passed (2026-12-02): out of focus for 10 seconds, the run picked up where it was, silently; unchecked from F2, the run kept going while away; checked again, the pause menu still worked and the focus pause held. Section 3 COMPLETE.
Section 4 BUILT (2026-12-02, on fa78b0b): readme.txt's General line (rewriting modes.ini) and Game line (item giving announcements, still logged; the focus pause on a line of its own, "Then, in the game tab, ...", keeping both under 1024); game_values.txt's delete-the-file sentence names the general tab setting; the three 3.7 entries (3.7 at 9 of 10). PLAN COMPLETE (2026-12-02).
- The dev (after the commit): "please make the item collect speech off by default. YOu can modify the earlier entry." item_collect_speech now false in dec.nvgt and reset settings; the readme and the entry reworded ("turn on speech ... off by default, while the item still goes into your items buffer either way"). A settings file that already saved it keeps its choice.
- The dev: "Last one. make the copy and export buttons off by default." show_copy_options and show_export_options now false (dec.nvgt, reset settings), clear still on; readme's Menu line and endless_runs.txt reworded; a 3.7 entry of its own (3.7 FULL at 10 of 10).
