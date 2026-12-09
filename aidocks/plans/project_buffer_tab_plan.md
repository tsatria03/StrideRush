---
name: project_buffer_tab_plan
description: SETTLED (2026-12-08, for 4.4's last entry), not built, 3 sections: a Buffer tab in the settings menu with a checkable list, buffer interrupts, choosing which of the 8 speech buffers cut off current speech; the dev has a further idea to add; Q&A log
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
