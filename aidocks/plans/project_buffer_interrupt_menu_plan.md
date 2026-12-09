---
name: project_buffer_interrupt_menu_plan
description: COMPLETE (2026-12-08, 4.5's 1st entry, 2 sections): an interrupt option in the buffer menu (Shift+B), before mute, turning the current buffer's interrupt on or off, the same flag as the settings' Buffer interrupts list; Q&A log
metadata:
  type: project
---

# Buffer menu interrupt plan

The dev (2026-12-08, after tagging 4.4): "I have a quick suggestion for 4.5. There should be an interupt option for the buffer menu with shift B Put it before mute."

## The code today

- deps/buffer.nvgt: buffer_menu() lists Copy buffer, Copy buffer item, Export buffer, Export buffer item, Mute buffer or Unmute buffer (by state), Review buffer, Review buffer item. Mute goes through toggle_buffer() to buffer.toggle_mute(), which refuses all and alerts ("This buffer can not be muted."), plays the toggle sound, speaks "<name> muted" or "unmuted" and calls writepreffs().
- buffer.interrupt (default true) is read by speak_buffer() (deps/speech.nvgt), set from the settings' Buffer tab (main menu only, [[project_buffer_tab_plan]]) and saved as buffer_interrupt_<name>.

## Proposed

One section of code plus docks: a menu item before mute, labelled by state, calling a new buffer.toggle_interrupt() built like toggle_mute(): all and alerts refused, the toggle sound, a spoken result, writepreffs(). Works in a run too, since Shift+B does. Docks: the changelog entry opening "New in 4.5.", build/version.txt to 4.5, speech_buffers.txt and keyboard_and_joystick.txt's buffer menu lines.

## Q&A log

Q1 (Claude): the labels and spoken results. Proposed "Stop buffer interrupts" or "Allow buffer interrupts"; the dev asked what mute shows ("Mute buffer" or "Unmute buffer" by state, "<name> muted" or "unmuted" with the toggle sounds, the refusal "This buffer can not be muted.", and ", muted," in the buffer readout). Claude then offered "Interrupt buffer" or "Don't interrupt buffer". A1 (dev): "What about interupt buffer and uninterupt buffer?" So the labels are Interrupt buffer and Uninterrupt buffer, by state, like mute. Claude's proposed results: "<name> interrupting" or "<name> not interrupting", with the toggle sounds; refusal "This buffer's interrupt can not be changed."
The dev on the results: "I think on other games, it says x interupting, and x not interupting", so "<name> interrupting" and "<name> not interrupting" stand.
Q2 (Claude): add ", not interrupting," to the buffer readout for a buffer that doesn't interrupt (recommended), or leave the readout alone?
The dev asked whether the readout meant the bracket keys (yes: left and right bracket, and with Shift the first and last, all speak name, ", muted,", position, message). A2 (dev): "yes". So a buffer whose interrupt is off reads "<name>, not interrupting, 3 of 5." (muted first when both: "<name>, muted, not interrupting, ..."); default buffers read as before.

## Sections

1. Code (deps/buffer.nvgt): buffer.toggle_interrupt() (all and alerts refused with "This buffer's interrupt can not be changed.", the toggle sounds, "<name> interrupting" or "<name> not interrupting", writepreffs()), toggle_buffer_interrupt() beside toggle_buffer(), the buffer menu item Interrupt buffer or Don't interrupt buffer by state before mute, and ", not interrupting," in the readout. Language files refreshed.
2. Docks: the entry opening "New in 4.5.", build/version.txt to 4.5, speech_buffers.txt and keyboard_and_joystick.txt's buffer menu lines.
Q3 (Claude): the entry: "Added an interrupt option to the buffer menu, just before mute, to choose whether the current category cuts off what's being said, and moving to one that waits its turn now says not interrupting."
CHANGED A1 (dev, before answering Q3): "is uninterupt an english word?" (no; uninterrupted is an adjective only). Claude offered pairs (Interrupt buffer or Don't interrupt buffer; Enable or Disable buffer interrupt; Turn on or Turn off buffer interrupt; Let buffer interrupt or Make buffer wait; Interrupt buffer or Queue buffer), recommending the first. The dev: "I like your choice". So the labels are Interrupt buffer and Don't interrupt buffer, by state.
A3 (dev): "I like that." PLAN SETTLED (2026-12-08). Section 2 uses the entry unchanged.

Section 1 BUILT (2026-12-08): deps/buffer.nvgt: buffer.toggle_interrupt() after toggle_mute(), toggle_buffer_interrupt() after toggle_buffer(), the menu item ("interrupt") before mute, "not interrupting, " after the muted part of announce_buffer()'s readout. Saving needed nothing (writepreffs() already writes buffer_interrupt_<name>). template.lng and english.lng gain 5 lines.
CHANGED (dev, before the tests): "For the other buffers that cannot be changed, it should say this buffer cannot be interupted." The refusal for all and alerts is now "This buffer can not be interrupted." ("can not" as in the mute refusal).
CHANGED again (dev): "I forgot that every buffer is set to interupt by default, so this now looks ocword." Claude: it also reads as the buffer never being cut off, the opposite meaning; alerts always interrupts and all never speaks. Proposed "This buffer always interrupts." The dev: "yes". That is the refusal now.
The dev asked what the alerts buffer is for. Claude: it doesn't exist (main() creates all plus the eight), only named in checks carried over with the buffer code; so the refusal is only ever heard on all, which never speaks. Proposed "This buffer can not be changed." The dev: "Yes, also get rid of the unused alerts buffer from the code." DONE: the refusal is "This buffer can not be changed."; every alerts check and comment removed (buffer.nvgt: toggle_mute(), toggle_interrupt(), buffer_visible() and comments; settings_menu.nvgt: buffer_at's skip and comment; savefuncts.nvgt: both skips and writepreffs()'s comment). No changelog entry for the cleanup.
The dev: "For the mutes, it should also say This buffer cannot be changed, or how ever it's put". DONE: toggle_mute()'s refusal on all is now "This buffer can not be changed." too; the language files lose "This buffer can not be muted." (one shared line now). No changelog entry (a small wording change).
Test 1 step 1 (Shift+B on all in an endless run: Don't interrupt buffer before Mute buffer, refused with "This buffer can not be changed."): PASSED.
Step 2 (Mute buffer on all: "This buffer can not be changed."): PASSED.
Step 3 (a filled buffer reads as before, then Don't interrupt buffer: toggle off and "<name> not interrupting"): PASSED.
Step 4 (readout "<name>, not interrupting, x of y.", the item now Interrupt buffer before mute): PASSED.
Step 5 (the Buffer tab's interrupts list shows the buffer unchecked; rechecked and saved): PASSED. SECTION 1 COMPLETE (2026-12-08).

Section 2 BUILT (2026-12-08): changelog "New in 4.5." with the agreed entry (1 of 10); build/version.txt 4.5; speech_buffers.txt (all "can't be muted or changed", the Interrupting part gains the buffer menu's interrupt buffer or don't interrupt buffer, even during a run, and the not interrupting readout; the buffer menu line adds interrupt); keyboard_and_joystick.txt's Shift+B line adds interrupt. The alerts cleanup and the shared refusal have no entries. PLAN COMPLETE.
