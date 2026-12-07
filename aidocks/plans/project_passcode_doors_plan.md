---
name: project_passcode_doors_plan
description: SETTLED, 6 sections, not built (2026-12-06, for 4.1): code locked doors, a kind of real door beside key locked ones, opened by typing a code from a small paper into a timed keypad box; the todo list's password doors item; secret until built; Q&A log
metadata:
  type: project
---

# Passcode doors plan

The todo item: "Add password protected doors that you must type codes in order to pass. A slip of paper with the code is required." The dev opened the plan on 2026-12-06 as "passcode protected doors, plus the paper that has them", the first 4.1 plan.

Secret until built ([[project_unused_sounds]]): no docks mention pads, keypads or passcode doors until the dev says so; learn_hidden_folders and build/lang_template.py hide "pad" and "small_paper" until then.

## Sounds (all exist)

- The paper: game/equipments/items/common/small_paper/: break, get1-2, loop1-2, use. A belt item like keys and ammo packs: loop on the belt, get on pickup, break when run over or hit; use when you read it.
- The keypad: environments/<env>/transitions/doors/general/<theme>/pad/: enter1-5, fail, success. Each door theme has its own pad, next to its main/ clips (door_sound_folder()).

## Settled by the dev before planning (2026-12-06)

- Reading the paper (use.ogg) gives a randomly generated code of 3 to 6 digits.
- enter1-5 play at random for each digit typed; digits come from 1 to 0 on the number row or the numpad.
- Each door's keypad is the one in its own theme.

## How doors work today (door.nvgt, keys.nvgt)

- Real doors (pitch 100) mark each 50 ms speed section and start locked; one key is due before each. U on a key unlocks the nearest locked real door within key_reach() (grant), then a hand opens it within hand_window_start() (open, then the move loop carries you through). A hand on a locked door plays deny.
- Fake doors (other pitches) jam on a hand or key and are broken with weapons.
- Arriving on a standing door's tile is a crash, door_damage through take_damage().
- The number keys 1 to 0 draw weapons today, so typing digits needs its own state.

## Settled design (from the Q&A log below)

- Names: real doors (vs fake) is the umbrella; its two kinds are key locked doors and code locked doors. Nothing existing renamed (d.real, real_door_in_reach(), real_doors save keys, real doors opened, door achievements, the door helper's description). New code names the lock kind; a door keeps d.real and d.locked and gains a lock kind (key or code).
- Which doors: each real door at a speed mark rolls code locked, easy 20, medium 30, hard 40, insane 50, chaos 60 percent, hardcore at its level's chance; every level, endless and timed, classic and rhythmic. Never both a key and a code.
- The paper: a "small paper" is due before each code locked door in place of its key (keys' timing), in a random lane; loop, get, break like keys. Its code (code_digits_min {2,2,3,4,5} to code_digits_max {2,3,4,5,6} by level; hardcore one more, capped at 6, code_digits_extra=0,1; practice 3; free runs by the free run difficulty, none as easy) is made at spawn and belongs to that door.
- Using the paper: away from its door, use.ogg and "The door code is 4 7 2 9." (items buffer). Within key_reach() of its locked door, it opens the keypad box instead.
- The keypad box: modal like vd.input_box() (the game frozen while open), titled "Door code", "Enter the door code."; digits only (set_disallowed_chars "0123456789", use_only), no copy, cut or paste (set_clipboard_flags off), no erasing; a random enter1-5 per digit at the door's pitch; submits itself at the code's length. Clock: easy 15, medium 12, hard 10, insane 8, chaos 6 s; hardcore times keypad_time_multipliers=1,0.75; practice 20; free runs by difficulty.
- Right code: success and grant together, centered at the door's pitch, "The door is unlocked.", the paper removed; then a hand in the window opens it as any unlocked real door. One try: a wrong code ("That code is wrong.") or time-out ("You ran out of time.") plays fail, closes the box and removes the paper; you crash when you reach the door (the usual crash; fatal ends the run; a practice death in practice).
- Refusals: a hand on a locked code locked door, or a key used near one, plays deny and "This door needs a code." (the key kept). The paper near a key locked door just reads. A broken paper, or one left after its door is passed, goes silently.
- Practice: "Real doors, key locked" (today's Real doors relabeled, save key real_doors), "Real doors, code locked" right after it (opened after 5), Mixed doors with all three kinds. Hints as in Q16.
- Debug spawn choices: "real doors, code locked", "real doors, code locked spread", "real doors, key locked", "real doors, key locked spread" replace the two real door choices; "mixed doors" added.
- Free runs: add obstacles' real doors asks key locked, code locked or either; no papers in add items or the console.
- Helpers and autopilot: the door helper and both masters enter the code with the paper (no box, an enter clip per digit, never wrong) or try once without; item helper and masters pick papers up; the autopilot too, with ap_does("code") for a wrong code by difficulty.
- Statistics: "door codes entered" and "door codes failed", session and lifetime, after real doors opened; 4 achievements on right codes (first, 5 in a run, 25 and 100 total).
- Secrecy lifted in the last section: learn_hidden_folders and build/lang_template.py stop hiding "pad" and "small_paper".

## Sections (one per go-ahead)

1. Code locked doors and papers on the belt: the lock kind, the roll at each speed mark, paper.nvgt (spawn, pickup, break, reading, the code), paper_due beside key_due, the modes.ini values (chance, digits, times, the two [difficulty] pairs), the debug choices.
2. The keypad: using the paper near its door, the modal box (digits only, no clipboard, no erasing, auto-submit, clock), success, grant, fail and the crash, the refusals and speech lines, the leftover paper's removal.
3. Practice: the relabel, the code locked choice in the chain, mixed doors with three kinds, the hints and the death line, the practice clock and length.
4. Free runs, helpers and the autopilot: the real doors sub-choice, the door, item and master helpers, the autopilot's papers and codes.
5. Statistics and achievements: the two statistics and four achievements (names and hints written with the dev).
6. Docks: learn sounds and the language files unhidden, the game documents (real doors, keys, inventory, practice, free runs, helpers, autopilot, game values), the changelog entries, the todo item finished.

## Build notes

Section 1 BUILT (2026-12-06, not yet tested): game/paper.nvgt (smallpaper entities, paperpool, carried_code, make_door_code(), read_paper(), spoken_code(): the dev, 2026-12-06, "When it reads the code out, it should say 35 for example, not 3 5. If it's longer than 3 digits, then read it 1 number at a time.", so up to 3 digits read as a number, 4 or more a digit at a time, and a short code starting with 0 a digit at a time too); papers stack in the inventory (the dev, 2026-12-06: "I was thinking that you can hold multiple papers in your inv, but only the new one will have the right code."), carried_code holding the newest one's, which reading always gives; in spawner.nvgt the lock queues door_locks, door_codes and paper_codes (a door's key or paper is queued at its key mark, sometimes before the door ahead spawns, so first in first out), door_item_type(), roll_code_lock(), take_door_lock(), take_paper_code(), clear_door_locks() (also from clear_run_objects(), so a bonus round's belt clear can't misalign them), key_due() on keys or papers; door.code_locked and door.code; the inventory's use reads the paper; carried_code cleared with the inventory; papers hooked beside keys in hand_check(), slides, landing, bullets, weapons, the lane sounds, the step check, the run end and all_pools. The debug ids: real_doors (key locked), real_doors_spread (key locked spread), real_doors_code, real_doors_code_spread. The values are in tuning.nvgt and read by modes.nvgt; their modes.ini lines wait for section 6, so the shipped file doesn't reveal the feature early. Pulled forward from section 2 so section 1 tests cleanly: a hand on a locked code locked door and a key used near one both play deny and "This door needs a code." (the key kept); the door helper and the autopilot don't try keys on code locked doors until section 4.
Section 1 tests: 1 of 4 (code locked doors and reading the paper, "real doors, code locked") PASSED. 2 of 4 (papers broken by running onto, landing on and weapons, missed by a clean jump) PASSED. 3 of 4 (key locked doors unchanged, "real doors, key locked") PASSED. 4 of 4 (code locked doors in the real game's mix, code_locked_percents set to 100 in modes.ini, then removed) PASSED. Section 1 COMPLETE.

## Proposed changelog entries (4.1, newest on top once written)

- Added code locked doors, real doors that open with a code instead of a key, which you read from a small paper found before the door and then type in near the door before your time runs out.
- Added code locked door values to modes.ini, where you can change how often they come, how long their codes are and how long you get to type them.
- Added real doors, code locked to practice runs, renamed real doors to real doors, key locked, and made mixed doors bring both kinds of real door along with fake doors.
- Added a choice of key locked, code locked or either when you add real doors in a free run.
- Made it so the door helpers, the item helpers, the master helpers and the autopilot handle code locked doors and small papers too.
- Added door codes entered and door codes failed to your statistics, along with 4 achievements for code locked doors.

## Q&A log

Q1 (2026-12-06): Which doors are passcode doors? Claude offered A, some real doors become passcode doors at random, the paper in place of that door's key; B, a third door kind in the random mix like fake doors; C, every real door needing both a key and a code; and recommended A.
Dev: "I think it's more like A where some real doors require keys, while others will require a code to open. A door will never require both because that will be too complex." Settled: A. Each real door is either a key door or a passcode door, never both. A passcode door still marks its speed section and opens, carries you and closes like any real door; a small paper is due before it in place of a key.

Q2 (2026-12-06): Does the belt keep moving while you type? Claude offered A, the door holds you at the keypad with the step timer frozen; B, type during the 5-step countdown or crash; C, held with a time limit; and recommended A, a time limit perhaps later for hardcore.
Dev: "I was thinking A, but with a time limmit. Easier will give you more time to enter, while the other diff levels plus hardcore will lessen that." Settled: the door holds you at its keypad, the step timer frozen, with a time limit by difficulty: the most time on easy, less on each harder level, and less again in hardcore. Values and what running out does come later (questions 4 and 9).

Q3 (2026-12-06): How does typing start and how is the code checked? Claude proposed: a hand on the passcode door within hand_window_start() starts entry, holding you at the keypad and starting the clock (no hand is a crash, as any door); while held, 1 to 0 on the number row or numpad type digits instead of drawing weapons, each playing a random enter1-5 at the door's pitch; the code is checked once as many digits as it has are typed, no confirm key; no erase key, a wrong code plays fail and clears the entry.
Dev: "Yes. You cannot delete entered numbers, nor cann you copy/cut/paste the code into the box. Also, it will auto submit it upon successful and or failed entry." Settled as proposed: no erasing, no copy, cut or paste into the entry, and it submits by itself once the code's length is typed, right or wrong.

Q4 (2026-12-06): What do a wrong code and running out of time do? Claude proposed: a wrong code plays fail at the door's pitch and clears the entry, retry at once with the clock still running, no damage; running out of time is a crash (the door's hit, door_damage through take_damage(), released past the door with the belt moving, a fatal one ending the run like any fatal crash); in practice a time-out is a practice death like any fatal hit.
Dev: "That works." Settled as proposed.

Q5 (2026-12-06): The paper: how it comes, reading, and matching? Claude proposed: one paper due before each passcode door in place of its key, keys' timing; a random lane with its loop, broken when run onto, landed on or hit as the nearest target; picked up by either hand in the usual window (get, inventory as a small paper, focus moved onto it); using it plays use and speaks the code digit by digit, not used up, readable at the keypad too with the clock running; the code (3 to 6 random digits) made when the paper spawns, belonging to the next passcode door.
Dev: "WHen you use a paper, it will say something like, The door code is xxx. It will be stored in the items buffer I think. The paper will be removed if you get it right in the door." Settled as proposed, with: reading speaks "The door code is 4 7 2 9." (digits spaced) into the items buffer; the paper is removed when you enter its code right at the door.

Q6 (2026-12-06): No paper at a passcode door, or one left over? Claude recommended: without the paper, a hand plays the door's deny and says "You don't have the code for this door.", you aren't held, and arriving is a crash (guessing at the keypad declined, since 3 to 6 digits can't be guessed in the time); a paper whose door you timed out on or crashed through is removed silently once you're past it.
Dev: "I agree with all the abuv. Also, if you get the code wrong, that will also remove the paper." Settled as recommended, plus: a wrong code removes the paper too (whether you may still retry from memory is the follow-up below).

Q6 follow-up (2026-12-06): After a wrong code takes the paper, retry from memory until the clock runs out, or a crash at once? Claude recommended retrying from memory.
Dev: "I thought the user cannot access the paper if the input box is active? Look at how the virtual dialog class works". A correction to Q5: the code is typed into an input box like vd.input_box() (deps/virtual_dialogs.nvgt), which runs its own modal loop over an audio_form, so nothing else in the game, the inventory included, can be used while it's open. The paper can't be read at the keypad; you read it before you reach the door. Q5's "readable at the keypad too" is withdrawn. The retry question is asked again with this in mind.
Asked again: after a wrong code, A, the box stays open and clears for another try from memory until the clock runs out (recommended); B, the box closes and it counts as a crash.
Dev asked first whether the class has the disallowed chars filter: yes, vd.set_disallowed_chars(chars, use_only, description), applied by input_box() to its text box through audio_form's own set_disallowed_chars() (already used for the change game version box, digits and periods); the keypad box would use "0123456789" with use_only true, beside set_clipboard_flags(box, false, false, false) for no copy, cut or paste.
Dev: "If you get it wrong, it not only closes the input box, but also plays the fail sound, and you get smashed by the door depending on how close it is". Settled: one try. A wrong code plays fail, takes the paper and closes the box; the run goes on and you crash into the door (Q4 replaced: no retry). Claude's reading, confirmation pending: the box opens from a hand in the window before the door, the belt frozen only while the box is open, so after it closes you crash when you reach the door, sooner or later depending on how close you were.
Dev: "The reason why I said depending is because sometimes I can unlock a door with a key before I even reach it." Confirmed: Claude's reading stands. The crash comes when you reach the door, however far away the box was opened from; no distance-scaled damage. Like a key from key_reach(), the code can be entered before the door is close.

Q7 (2026-12-06): What opens the keypad, and what does a right code do? Claude offered A, mirror keys: a hand on a locked passcode door within key_reach() opens the box, a right code plays success and unlocks it, then a hand within the hand window opens it like any unlocked real door (recommended); B, a right code opens it at once with no second hand.
Dev: "I wonder if holding the paper will make you go to it? I mean if you use itnear a door". The dev's idea: using the paper near its door opens the keypad, as using a key near a door unlocks it. Claude's proposal from it, confirmation pending: U on the paper within key_reach() of a locked passcode door opens the keypad box; anywhere else it reads the code. A right code plays success and unlocks the door; a hand in the window then opens it (A). A hand on a locked passcode door plays deny, as on a locked key door.
Dev: "Yes. It will play the grant sound right? Or is that after the door is unlocked after the code." Settled as proposed. On grant, Claude's proposal, confirmation pending: a right code plays the pad's success and the door's grant together, centered at the door's pitch, as a key's use and grant play together today, with "The door is unlocked."; opening the box plays nothing of its own (use.ogg stays for reading).
Dev: "yes". Settled: a right code plays success and grant together, centered at the door's pitch, then "The door is unlocked."; a wrong code plays fail only; opening the box plays nothing of its own.

Q8 (2026-12-06): How often is a real door a passcode door, and on which levels? Claude proposed every level, hardcore too, endless and timed, classic and rhythmic; a roll per real door rising by level, easy 20, medium 30, hard 40, insane 50, chaos 60 percent, in modes.ini.
Dev, before answering: "I'm beginning to think we should rename real doors to key locked door, and the other one to code locked door. What do you think? It gets confusing trying to handle both. We can leave fake doors as is." Claude's view, pending: "real door" is in 24 code files, achievements.ini, the language files and about 20 game documents (real_doors.txt among them), and pairs with real and fake walls; recommended keeping "real doors" as the umbrella (opened as real doors in statistics, achievements, practice and the door helper) and naming the two kinds "key locked doors" and "code locked doors" wherever the kind matters (speech, hints, learn sounds, their documents); in code d.real stays and a lock kind is added. Q8's frequency question waits on this.
Dev: "Do you mean it would be named externally, or a mix of both". Claude: a mix, by one rule in both places: "real" means a door that can be opened (kept wherever both kinds count: real doors opened, door achievements, the door helper, d.real, real_door_in_reach(), real_doors save keys), and "key locked" or "code locked" names the kind wherever it matters, in speech and in new code (a lock kind on the door; the paper and keypad functions named after code locked doors). Nothing existing renamed.
Dev: "What about the menu displays?" Claude listed them: practice (Fake doors, Real doors, Mixed doors, Fake doors and walls), free run add obstacles' structures tab (fake doors, real doors; a key locked, code locked or either sub-choice suggested, like the combination choice), statistics (real doors opened stays for both; a code locked line is for the statistics question), the door helper's shop description (stays if it handles both), learn sounds (by theme; pad hidden), and the debug spawn choices.
Dev on the debug choices: "real doors, code locked", "real doors, code locked spread", "real doors, key locked", "real doors, key locked spread". Settled: these four replace today's "real doors" and "real doors, spread" (which are key locked ones). Dev: "I'm not sure what to do about practice", so practice is the next question.

Q9 (2026-12-06): Practice and the debug list. Claude recommended following the debug naming: "Real doors, key locked" (today's Real doors relabeled, save key real_doors kept), "Real doors, code locked" right after it, opened after 5 key locked doors (a paper before each, the practice keypad time), and Mixed doors bringing key locked, code locked and fake doors at random; one combined choice and a code-locked-only add-on declined.
Dev: "So in practice, it would be the 2 type of real door options right? plus mixed doors covering real and fake of all types? This question also applies to the debug". Claude: yes; the debug list gains a "mixed doors" choice of all three kinds (none today), next to fake doors, fake doors and walls, and the four real door choices, sorted alphabetically like the rest.
Dev: "agreed". Settled.

Q8 again (2026-12-06): How often is a real door code locked? Claude recommended every level, hardcore too, endless and timed, classic and rhythmic; an independent roll per real door, easy 20, medium 30, hard 40, insane 50, chaos 60 percent, hardcore at its level's chance, in modes.ini.
Dev: "Agreed. Also, the digits will depend on the diff level as well. Example, on easy, you'll only have to enter 2 digits. We can discuss how it could be scaled, no more than 6." Settled as recommended. The code's length now scales by level, 2 on easy up to at most 6, replacing the flat 3 to 6; the scale is the next question.

Q10 (2026-12-06): How do code lengths scale? Claude recommended a min and max per level like the pipes' wrench turns, code_digits_min {2,2,3,4,5} and code_digits_max {2,3,4,5,6} (easy 2, medium 2-3, hard 3-4, insane 4-5, chaos 5-6); hardcore one more digit than its level, capped at 6; practice 3; free runs by the free run difficulty, none as easy.
Dev: "agreed". Settled.

Q11 (2026-12-06): How long is the keypad clock? Claude recommended seconds per level, easy 15, medium 12, hard 10, insane 8, chaos 6; hardcore three quarters of its level's (a keypad_time_multipliers=1,0.75 pair in [difficulty], with a code_digits_extra=0,1 pair for hardcore's extra digit); practice 20; free runs by the free run difficulty, none as easy; running out is the settled crash.
Dev: "agreed". Settled.

Q12 (2026-12-06): Free runs? Claude recommended: add obstacles' real doors asks "key locked, code locked or either" like the combination choice (either rolls at the free run difficulty's chance), each door bringing its key or paper first; no small paper in add items, nor in the console's give, set or take, since a paper only means something with its own door after it; keys unchanged.
Dev: "I completely agree with that." Settled.

Q13 (2026-12-06): The helpers and the autopilot? Claude recommended: the door helper (and both master helpers) handles code locked doors like key locked ones: with its paper, once in key reach, it enters the code without the box (an enter clip per digit at a quick steady pace, then success and grant, the paper removed, "The door is unlocked."); without the paper it tries once and gets deny; the shop description stays true. The item helper and masters pick up papers in your lane like keys. The autopilot picks papers up like keys and enters codes the same way, with its own difficulty chance (ap_does("code")) of a wrong code (fail, paper gone, the crash), never on none; helpers never get a code wrong.
Dev: "agreed". Settled.

Q14 (2026-12-06): Statistics and achievements? Claude recommended: real doors opened keeps counting both kinds; two new statistics after it, session and lifetime: "door codes entered" (right codes, by you, a helper or the autopilot) and "door codes failed" (wrong codes and time-outs); four achievements on right codes: the first, 5 in one run, 25 and 100 in total, names and hints written with the dev in that section, never named in the docks; the pass sound and timed runs' time need nothing new, since a code locked door opened is a real door opened.
Dev: "agreed". Settled.

Q15 (2026-12-06): Names and lines? Claude recommended: the paper is "small paper" (from its folder, as keys take "red key"); reading says "The door code is 4 7 2 9." (items buffer; a wildcard line in the language files); the box titled "Door code" with "Enter the door code."; a right code "The door is unlocked." (reused); a wrong code "That code is wrong."; a time-out "You ran out of time."; a hand on a locked code locked door, or a key used near one, deny and "This door needs a code." (the key kept; "This door is locked." stays for key locked doors); the paper used near a key locked door just reads its code; a paper breaking or removed after a crash is silent, as keys. Doors lines in the doors buffer.
Dev: "agreed". Settled.

Q16 (2026-12-06): Practice hints? Claude recommended: the key locked lines as today with "real door" changed to "key locked door"; a code locked door appearing, "A code locked door has appeared. Read your small paper for its code, then use the paper near the door and type the code."; its crash, "You crashed into a code locked door. Read your small paper for its code, then use the paper near the door and type the code before time runs out."; the paper, "A small paper has appeared" plus the lane wording and ". Move into its lane and use a hand to grab it."; mixed doors gets all of them; a missed or broken paper restarts the hints like a missed key.
Dev: "agreed". Settled. That closes the design questions; the sections and proposed changelog entries are above.

