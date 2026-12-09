---
name: project_buffer_interrupt_default_plan
description: SETTLED (2026-12-08, 4.5's 2nd entry, 2 sections): every speech buffer waits its turn (interrupt off) by default instead of cutting off speech; Q&A log
metadata:
  type: project
---

# Buffer interrupt default plan

The dev (2026-12-08, after committing [[project_buffer_interrupt_menu_plan]]): "Another suggestion. Every buffer should not interupt by default."

## The code today

- deps/buffer.nvgt: class buffer's bool interrupt = true; speak_buffer() (deps/speech.nvgt) queues a line only when its buffer's interrupt is off.
- savefuncts.nvgt: writepreffs() saves buffer_interrupt_<name> for every buffer but all, whatever its value, so every existing settings file already holds true for all eight; load_buffer_mutes() reads them.
- settings_menu.nvgt: reset settings sets every interrupt true (and the lists follow).
- announce_buffer() adds "not interrupting" to the bracket readout only when interrupt is off, which would then be every buffer.
- speak_buffer() calls by buffer: misc 52, items 27, practice 14, status 12, doors 8, weapons 8, powerups 4, achievements 1. Menus, forms and dialogs use speak(), not buffers, so they keep interrupting.

## Q&A log

Q1 (Claude): existing settings files already save true for every buffer, so a new default alone only reaches new players and reset settings. Switch everyone once (recommended), or only new players?
Claude also flagged that in fast runs queued lines (items 27, misc 52) can stack up, now that key presses no longer cut speech; any buffer can be switched back. A1 (dev): "switch everyone's buffers." So a one-time switch: on the first launch after the update every buffer's interrupt is set off and a marker saved so it never runs again.
Q2 (Claude): the bracket readout would say "not interrupting" on every buffer; flip it to say ", interrupting," only on a buffer switched back on (recommended), or keep it as is?
The dev asked what Q2 meant; Claude gave examples ("items, not interrupting, 3 of 5." on every buffer, against "items, interrupting, 3 of 5." only on one switched back). A2 (dev): "yes". So the readout says ", interrupting," only for a buffer whose interrupt is on, and nothing for the default.

## Sections

1. Code: buffer.interrupt defaults false (deps/buffer.nvgt); load_buffer_mutes() (savefuncts.nvgt) ignores saved interrupts once, when the settings file has no buffer_interrupt_default marker, then writepreffs() saves the marker; reset settings (settings_menu.nvgt) turns every interrupt off; announce_buffer()'s readout says "interrupting, " instead of "not interrupting, ". Comments that say interrupting is the default updated.
2. Docks: the changelog entry, speech_buffers.txt's Interrupting part (waiting is the default; the readout).
Q3 (Claude): the entries: a new one, "Made it so every speech buffer now waits its turn by default instead of cutting off what's being said, switching existing buffers over once, and moving to one that still interrupts says so.", and trim the first 4.5 entry to "Added an interrupt option to the buffer menu, just before mute, to choose whether the current category cuts off what's being said." since its readout clause no longer holds.
A3 (dev): "I agree with the change log". PLAN SETTLED (2026-12-08). Section 2 uses both unchanged (4.5 then holds 2 of 10).
