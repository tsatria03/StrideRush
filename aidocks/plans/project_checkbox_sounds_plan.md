---
name: project_checkbox_sounds_plan
description: COMPLETE (2026-12-08, 4.5's 5th and 6th entries, 2 sections): every form checkbox and checkable list item plays ui/other enable or disable as it's checked or unchecked (deps/form.nvgt); Q&A log
metadata:
  type: project
---

# Checkbox sounds plan

The dev (2026-12-08): "Is it possible to play those new sounds for all checkboxes, including multilist check boxes? In form.nvgt." (sounds/main/ui/other/enable.ogg and disable.ogg, added with [[project_buffer_interrupt_default_plan]]'s sound change, unused until now.)

## The code today (deps/form.nvgt)

- checkbox_toggle() (space on a checkbox, line ~3270) flips checked and speaks "Checked" or "Not Checked".
- A multiselect list's space flips the item and speaks "Checked" or "Unchecked"; Ctrl+A checks every item ("All items selected"), Ctrl+U unchecks every one ("All items unselected").
- form.nvgt has a sound_pool formpool (line 55) that nothing plays through yet; it's a UI pool, kept out of the game's pool pausing (decpool.nvgt).

## Proposed

One code section: enable on checking, disable on unchecking, through formpool with get_pack_sound("main/ui/other/*enable*") and "*disable*", in checkbox_toggle() and the list's space; every form gets it (settings, debug setup, any other). Then docks (an entry).

## Q&A log

Q1 (Claude): Ctrl+A and Ctrl+U on a checkable list: play enable and disable too (recommended), or only the single toggles?
A1 (dev): "Yes." So Ctrl+A plays enable and Ctrl+U disable too.
The dev asked whether formpool is used anywhere or a placeholder. Claude: declared only (form.nvgt line 55), never played through, named in decpool.nvgt's comment; keyboardsounds (line 54) beside it is unused too, both carried over with the form code. This plan gives formpool its first use.
Q2 (Claude): remove the unused keyboardsounds in Section 1? A2 (dev): "yes." No entry for it.

## Sections

1. Code (deps/form.nvgt): a helper playing main/ui/other/*enable* or *disable* through formpool; called from checkbox_toggle(), the list's space, Ctrl+A (enable) and Ctrl+U (disable); keyboardsounds removed.
2. Docks: the entry.
Q3 (Claude): the entry: "Added sounds for ticking and unticking every check box and list item, including a whole list at once."
A3 (dev): "yes." PLAN SETTLED (2026-12-08). Section 2 uses the entry unchanged (4.5's 5th).

Section 1 BUILT (2026-12-08): form.nvgt: form_check_sound(bool) after formpool's declaration (enable or disable via get_pack_sound, formpool.play_stationary), called in checkbox_toggle(), the multiselect list's space, Ctrl+A (enable) and Ctrl+U (disable), each before its speech; keyboardsounds removed.
Bug found by the dev before the tests: "When you press control and control U in a checkable list, it lets me keep selecting/unselecting all items. I mean if I keep pressing it." Ctrl+A with every item already checked (or Ctrl+U with none) still says "All items selected" ("unselected") and now plays the sound. Q4 (Claude): what should a press that changes nothing do: say "All items are already selected." ("unselected") with no sound (recommended), or nothing at all?
A4 (dev): "The first one." FIXED: Ctrl+A and Ctrl+U note whether any item changed; if so the sound and "All items selected" ("unselected"), if not "All items are already selected." ("unselected.") with no sound. Language files gain the two lines. Proposed for Section 2 (decide then): "Fixed a bug where pressing control A or control U again in a checkable list kept saying every item was selected or unselected, even when nothing changed."
Test step 1 (a settings check box: enable or disable with Checked or Not Checked, the other on the second press): PASSED.
Step 2 (space in buffer interrupts: enable with Checked, disable with Unchecked): PASSED.
Step 3 (Ctrl+A twice and Ctrl+U twice: the sound and message, then the already message with no sound): PASSED. SECTION 1 COMPLETE (2026-12-08).
Q5 (Claude, before Section 2): the fix as its own entry (recommended) or folded into the sounds entry? A5 (dev): "I prefer 2 entries". So Section 2 writes the sounds entry, then the fix entry on top: "Fixed a bug where pressing control A or control U again in a checkable list kept saying every item was selected or unselected, even when nothing changed." (4.5's 5th and 6th).

Section 2 BUILT (2026-12-08): the sounds entry, then the fix entry on top of "New in 4.5." (6 of 10). No game document describes check boxes, so none changed. PLAN COMPLETE.
