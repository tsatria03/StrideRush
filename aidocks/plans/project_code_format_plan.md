---
name: project_code_format_plan
description: COMPLETE (2026-12-07, 4.1's 10th and last entry, 2 sections): a door code format setting in the Game tab, choosing how a small paper's code is read; Q&A log
metadata:
  type: project
---

# Door code format plan

The dev, 2026-12-07: "Last 4.1 change. please add a door code formatter to the game settings. Here are some sample formats. 2 digits: 1 5, 15. 3 digits: 1 5 0, 150. 4 digits: 1 5 3 2, 15 32, 1532. We can discuss/plan this first."

## How it works today

spoken_code() in game/paper.nvgt (code locked doors, [[project_passcode_doors_plan]]): read_paper() says "The door code is " + spoken_code(carried_code) + "." A code of up to 3 digits is read as a number ("35"), 4 or more a digit at a time ("4 7 2 9"), and a short code starting with 0 a digit at a time, so the 0 isn't lost ("0 5"). Codes are 2 to 6 digits.

The Game tab's format lists (settings_menu.nvgt): Character gender, then Health format and Shield format, each choice with an example ("Percentage. Example, 80 percent."), saved like the other settings.

## Open questions (one at a time)

1. The choices and the default.
2. Pairs for odd lengths (3 and 5 digits).
3. Groups that start with 0.
4. Where the list goes, and anything else it changes (the docks).

## Q&A log

Q1 (2026-12-07): The choices and the default? Claude offered Automatic (today's rule), Single digits, Pairs and Whole number, Automatic first and the default. Dev: "What is the automatic mode? Is that predetermined in the code?" Claude: yes, spoken_code()'s fixed rule by length, from the dev's section 1 request. Dev: "I think by default, it should read one digit at a time. Please change that in the code first." Done: spoken_code() now always reads a digit at a time ("4 7 2 9"). Settled: the default is single digits, and Automatic is dropped, leaving Single digits, Pairs and Whole number (to confirm with Q2).

Q2 (2026-12-07): Pairs for odd lengths? Claude offered A, pairs from the front with the last digit alone (3 digits "15 0", 5 digits "15 32 7"), and B, from the back with the first alone ("1 50", "1 53 27"); recommended A, since a code is read and typed from the front. Dev: "I like A." Settled: A; even lengths "15", "15 32", "15 32 74".

Q3 (2026-12-07): A 0 starting a group, which a screen reader drops ("05" heard as "5")? Claude recommended: in Pairs, a pair starting with 0 read as its two digits ("1505" as "15 0 5"), the other pairs kept; in Whole number, a code starting with 0 read a digit at a time ("0 5 3 2"), a 0 elsewhere fine ("1050"); not changing the codes themselves. Dev: "Yes. agreed" Settled.

Q4 (2026-12-07): Where, the docs and the entry? Claude proposed "Door code format" in the Game tab after Shield format, with Single digits. Example, 1 5 3 2. / Pairs. Example, 15 32. / Whole number. Example, 1532., single digits the default, saved like the other settings (shown in F2's Game tab mid-run too); small_papers.txt and, if it names the Game tab's options, the readme; the entry "Added a door code format list to the game tab of the settings menu, so a small paper's code can be read a digit at a time, in pairs or as a whole number, with a digit at a time as the default."
Dev: "It will go before health format." Settled: after Character gender, before Health format; the rest as proposed.

## THE PLAN IS SETTLED (2026-12-07)

1. The setting: a code_format setting (0 single digits, 1 pairs, 2 whole number) saved in settings.srf, the Game tab list "Door code format" between Character gender and Health format, and spoken_code() reading by it (pairs from the front, the last digit alone on odd lengths; a pair starting with 0 as two digits; a whole number starting with 0 a digit at a time).
2. Docs: small_papers.txt's reading and the setting, the readme's settings section if it lists the Game tab's options, the language files, and the changelog entry as 4.1's 10th, which fills 4.1.

## Build notes

Section 1 BUILT (2026-12-07, not yet tested): code_format in dec.nvgt (0 single digits, 1 pairs, 2 whole number), saved in settings.srf as code_format (savefuncts.nvgt), reset to 0 with the settings; the Game tab list "Door code format" between Character gender and Health format (settings_menu.nvgt); spoken_code() in paper.nvgt reads by it, checked against every agreed example (15, 150, 1532, 15327, 153274, 1505, 0532).
The dev, before testing: "is it possible to add small papers to the debug like keys? I was hoping to read codes without entering them." Added the debug spawn choice "small papers" (id "papers", menu.nvgt; choose_debug_spawn() in spawner.nvgt): every spawn a paper in a random lane, each with a new code (take_paper_code()'s fallback to make_door_code()) and no door. A debug option, so no docks.
The dev: "Please add 3 options. I see 3 options for keys." So the debug list has "small papers" (your lane), "small papers, random lanes" and "small papers, multiple lanes" (ids papers, papers_random, papers_multiple), set_spawn_only() turning them into spawn_only "papers" and item_lane_mode own, random or multiple; spawn_papers() in spawner.nvgt places them (a second paper beside the first at item_pair_percent for multiple, each with its own code), and every other paper, a code locked door's, still comes alone in a random lane.
Section 1 tests (codes set to 4 or 5 digits in modes.ini for them): 1 of 2 (the three formats and zeros, with the small papers debug choices) PASSED: "It's awesome! The code format tests passed."
2 of 2 (saved across a relaunch, reset to single digits) PASSED. The dev then renamed the choices: "Single digits.", "Paired digits." and "Whole numbers." (pasted with 1 5 3 2 as every example, taken as a slip; the examples kept as 15 32 and 1532). Section 1 COMPLETE.

Section 2 COMPLETE (2026-12-07): small_papers.txt's reading section describes single digits as the start and the door code format's paired digits and whole numbers, with the zeros rule; the readme's settings Game line names the door code format after the character gender; template.lng and english.lng gain the list's caption and three choices; the changelog's 10th 4.1 entry as approved, so 4.1 is FULL at 10 of 10.
