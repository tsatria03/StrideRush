---
name: project_buffer_interrupt_key_plan
description: COMPLETE (2026-12-08, 4.5's 4th entry, 2 sections): Alt+Shift+M, a bindable buffer_interrupt key that turns the current buffer's interrupt on or off, beside Shift+M's mute; Q&A log
metadata:
  type: project
---

# Buffer interrupt key plan

The dev (2026-12-08, after committing [[project_buffer_interrupt_default_plan]]): "Another suggestion. Add alt shift M as a bindable key to interupt/not interupt buffers."

## The code today

- keyboard.ini [buffer]: buffer_mute=SHIFT+M:repeat, buffer_review_item=ALT+SHIFT+C (press only), and the rest; joystick.ini lists the same actions, unbound. Alt+Shift+M is bound to nothing; plain M is info_shield.
- buffercheck() (deps/buffer.nvgt) reads each action; key_config's consumed-key rule only protects single-key bindings, so review (Alt+Shift+C) is checked before copy (Shift+C) with else if. Alt+Shift+M needs the same order before Shift+M.
- toggle_buffer_interrupt() (from [[project_buffer_interrupt_menu_plan]]) already does the work: all refused, the on or off sound, "<name> interrupting" or "not interrupting", saved.

## Proposed

One code section (keyboard.ini buffer_interrupt=ALT+SHIFT+M after buffer_mute, joystick.ini buffer_interrupt= unbound, buffercheck() checking it before mute with else if), then docks (the entry, speech_buffers.txt and keyboard_and_joystick.txt key lists, the Interrupting part).

## Q&A log

Q1 (Claude): press only (recommended, as Alt+Shift+C; held down a toggle flips back and forth), or :repeat like Shift+M?
A1 (dev): "I think most of the buffer keys have the repeat trigger, so this one should have it too." So buffer_interrupt=ALT+SHIFT+M:repeat.

## Sections

1. Code: keyboard.ini buffer_interrupt=ALT+SHIFT+M:repeat after buffer_mute; joystick.ini buffer_interrupt= after buffer_mute; buffercheck() checks buffer_interrupt, else buffer_mute.
2. Docks: the entry; speech_buffers.txt's key list and Interrupting part; keyboard_and_joystick.txt's buffer keys.
Q2 (Claude): the entry: "Added alt plus shift plus M to choose whether the current buffer interrupts, which you can rebind like the other buffer keys."
A2 (dev): "Yes." PLAN SETTLED (2026-12-08). Section 2 uses the entry unchanged (4.5's 4th).

Section 1 BUILT (2026-12-08): keyboard.ini buffer_interrupt=ALT+SHIFT+M:repeat after buffer_mute; joystick.ini buffer_interrupt= after buffer_mute; buffercheck() checks buffer_interrupt, else buffer_mute, and its comment names the pair. F1 and the rebind window read the action names from the ini files, so nothing else was needed. The compiled config.srf pack needs recompiling to carry the new line (the loose files are read first).
Tests: the dev tested by hand ("I did manual testing, and it passed"). SECTION 1 COMPLETE (2026-12-08).

Section 2 BUILT (2026-12-08): the agreed entry on top of "New in 4.5." (4 of 10); speech_buffers.txt gains the Alt+Shift+M key line after Shift+M and the Interrupting part names it; keyboard_and_joystick.txt gains its line after Shift+M. PLAN COMPLETE.
