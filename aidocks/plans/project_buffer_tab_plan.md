---
name: project_buffer_tab_plan
description: COMPLETE (2026-12-08, 4.4's 10th entry, 3 sections): a Buffer tab in the settings menu (main menu only) with checkable buffer interrupts and buffer mutes lists for the 8 speech buffers, plus the keyboard hook so the screen reader isn't silenced by key presses; Q&A log
metadata:
  type: project
---

# Buffer tab plan

For 4.4's tenth entry the dev asked for settings ideas: "I'm mainly looking for settings. It can be from any tab." Claude offered four (interrupt speech with new messages, a countdown volume slider, achievement sounds, distance every 100 steps), recommending the first; the dev: "I prefer the first one. I can try this for the practice runs, especially in rhythmic steps." Then: "This only applies to the buffer system right?" (yes: speak_buffer(), not menus, forms or dialogs) and "If that's the case, then there should be a buffer tab for this." And: "I was hoping a form list with checkable options, but I'm not sure if that's possible. What if users want only certain buffers interuptable?" And: "Build a propper plan for this because I had another idea added to this."

## The code today

- deps/buffer.nvgt: class buffer has name, items, muted and bool interrupt = true, which speak_buffer() (deps/speech.nvgt) already reads ("A category whose interrupt is off queues its line instead of cutting off current speech"), though nothing sets it false. toggle_mute() refuses "all" and "alerts".
- sdr.nvgt: buffer_names = achievements, doors, items, misc, powerups, practice, status, weapons; create_buffer() adds "all" first. "all" is a combined history: add_buffer_item() copies every message from an unmuted buffer into it; nothing is sent to it directly, so it never speaks and is left out.
- savefuncts.nvgt saves each buffer's mute as buffer_muted_<name>.
- deps/form.nvgt: create_list(caption, max, multiselect) makes a checkable list: space checks or unchecks ("Checked" / "Unchecked"), a checked item says "Checked" as you reach it, control A checks all, control U unchecks all; read with is_list_item_checked(), set with add_list_item(..., selected).
- settings_menu.nvgt: tabs counted as added (tab_count); General first, then alphabetical (Game, Joystick, Keyboard, Menu, Sound, Speech, Volume), Window last.

## Agreed so far

- A Buffer tab, right after General, there from F2 during a run too.
- One checkable list, "Buffer interrupts" (the dev chose the label from Claude's shorter names: "I like "Buffer interrupts the best"), listing the 8 buffers alphabetically, minus "all", all checked by default; each saved like the mutes, as buffer_interrupt_<name>.
- Proposed entry (not yet agreed): "Added a buffer tab to the settings menu, where buffer interrupts lets you choose which speech buffers cut off what's being said, all of them by default, so the ones you uncheck wait their turn instead."

## Q&A log

Q1 (the dev's idea, 2026-12-08): "Is it possible to have another list called buffer mutes? This will control muted buffers." Claude: yes, a second checkable list on the same tab; it reads and sets the same muted flag the buffer menu's mute (toggle_mute(), Shift+B) uses, saved as buffer_muted_<name> already (load_buffer_mutes(), savefuncts.nvgt), and reset settings already unmutes every buffer (settings_menu.nvgt); "all" left out, as it can't be muted.
Q2 (Claude): the lists' order, interrupts then mutes, or mutes first? A2 (dev): "I'd say interupts first, then mutes. In the f2 shortcuts, only the mutes will appear because that's the one I use the most." So from the main menu the Buffer tab has Buffer interrupts then Buffer mutes; from F2 during a run it has only Buffer mutes.

## Sections

1. The Buffer tab (after General) and Buffer interrupts: the checkable list, all eight checked by default, saved as buffer_interrupt_<name> and loaded with the mutes at startup, reset settings checking them all; main menu only.
2. Buffer mutes: the second list, all eight unchecked by default, setting the same muted flag as the buffer menu; also from F2, where it's the tab's only list.
3. Docks: the changelog entry, the readme's settings paragraphs, speech_buffers.txt, the todo item moved to finished.
Q3 (Claude): the sections and one shared entry (4.4's tenth): "Added a buffer tab to the settings menu, with buffer interrupts, to choose which speech buffers cut off what's being said, and buffer mutes, to choose which ones stay silent." A3 (dev): "The change log entry is good. Add this settings tab to my todo list". Added to the todo list's unfinished section (its placeholder line replaced): "Add a buffer tab to the settings menu, with one list to choose which speech buffers interrupt what's being said, and another to choose which ones are muted." PLAN SETTLED (2026-12-08). Section 3 uses the entry unchanged.

Sections 1 and 2 BUILT together at the dev's word ("Please do sections 1 and 2. I'm asooming they are small."), 2026-12-08: settings_menu.nvgt: buffer_at (each buffer but all and alerts, in order) with new_interrupts and new_mutes carried across rebuilds; the Buffer tab after General, from F2 too (tab_buffer); tab_shown now -1 until the tabs are counted, then General from the main menu or Game from F2, so F2 still opens on Game; Buffer interrupts (multiselect create_list, main menu only) then Buffer mutes (also F2), items checked from each buffer's interrupt and muted; read each frame with is_list_item_checked(); save sets interrupt (main menu only) and muted; reset settings unmutes and checks every interrupt, and the lists follow. savefuncts.nvgt saves buffer_interrupt_<name> beside buffer_muted_<name> and load_buffer_mutes() reads both. Language files gain Buffer, Buffer interrupts and Buffer mutes.
CHANGED (dev, 2026-12-08, before the tests): "I also decided that the buffer tab should now be hidden from the f2 area since I'm able to mute the buffers with shift M I think." (Shift+M mutes the current buffer, the same flag.) This REPLACES A2's F2 part: the Buffer tab and both lists are from the main menu only; saving from F2 leaves the buffers as they are.
Test 1 (the Buffer tab after General, interrupts all checked then mutes, space saying Checked or Unchecked; no Buffer tab from F2): PASSED.
Test 2 (practice unchecked under buffer interrupts, rhythmic steps practice): the dev heard the hints still cut off: "the arrows are built to interupt". Claude: the screen reader (NVDA) stops speaking at every key press, apart from the game's interrupt flag. The dev asked what speech.nvgt is for (it chooses screen reader or the game's own voice and passes the interrupt flag; NVDA honours the flag, but also its own rule) and pointed at the legacy engine's source (misc/Legacy-NVGT/src): input.cpp's install_keyhook(), a low-level keyboard hook that passes only Insert, Caps Lock, Num Lock, Control and Shift on to the screen reader, removed and restored with the window's focus. The dev added deps/keyhook.nvgt (class kh) and said: "Also it will be on by default. It's only a code thing." Claude found it installed only for JAWS (screen_reader_is_running(1); NVDA is 4), its uninstall check inverted (!already_installed), and nothing calling it. The dev: "Yes please." ADDED: kh installs whenever screen_reader_detect() isn't empty, uninstall checks already_installed, a global game_keyhook, and game_keyhook.install() in main() after show_window(). No setting and no changelog change.
The dev asked when uninstall() is called (never: the engine drops the hook out of focus, and Windows drops it as the game exits), then: "I want it to be called for completeness." ADDED: close_game() in deps/keyhook.nvgt (game_keyhook.uninstall(), then exit()), and all six exit() calls go through it: exit game and escape on the main menu, restart game (menu.nvgt), the updater's two (updater.nvgt), and main()'s second-instance and missing keyboard.ini exits (sdr.nvgt).
The dev retested with practice left checked: the hints played in full, since the hook removed the key-press cut-offs and the hints rarely overlap. Claude suggested a closer test: debug spawn "hand teleporters" (every spawn in your lane), top speed, autopilot on at none. The dev: "Now it works with non interupt buffers." Test 2: PASSED. SECTIONS 1 AND 2 COMPLETE (2026-12-08).
The dev moved the global kh game_keyhook from the end of deps/keyhook.nvgt into dec.nvgt with the other globals.

Section 3 BUILT (2026-12-08): the agreed entry on top of "New in 4.4." (10 of 10, 4.4 full); readme.txt's new Buffer line after General (the two lists, defaults, main menu only) and its F2 line ("the whole buffer and window tabs"); speech_buffers.txt (buffer mutes in the settings, and a new Interrupting part); the todo item moved to finished and the placeholder line back. The keyboard hook has no docks, a code thing. PLAN COMPLETE. The version history's 4.4 section waits for the dev's commit of this tenth entry ([[feedback_history_after_commit]]).
