---
name: project_locksmith_plan
description: COMPLETE (2026-12-09, 4.7's 9th and 10th entries, 3 sections): build Swift Locksmith (was Doorway Dash), the real doors minigame, between Crash Course and Leak Patcher, with keys and papers on the belt, codes up to 12 digits and a keypad timed per digit; Q&A log
metadata:
  type: project
---

# Swift Locksmith plan

The real doors game ([[project_mini_run_games_plan]] game 2 then, renamed Swift Locksmith 2026-12-09). The dev: "I want to fill it in, but it will require multiple sections in planning." It fills 4.7.

## As designed

Key locked and code locked real doors, half and half; each door's key or small paper comes first on the belt, picked up with a hand into the inventory, a key used from it, a paper read from it and the code typed on the keypad; a crash into a locked door 42 at level 1 (easy's 60 percent of 70), 10 percent more a level; codes 2 digits at level 1, one more every 2 levels, at most 10 (hardcore one more, as endless); the keypad 7.5 seconds a digit at level 1, 5 percent less a level, never under 1 second a digit (doubled once a controller's dial is turned, as now); win at level 15, "You've unlocked them all, winning ... gold coins in all."; no weapons (a real door only ricochets), the inventory on (mini_game_has_items), no doubling (a door waits for its key). Real doors come after fake doors in practice order, so it goes between Crash Course and Leak Patcher; Leak Patcher then opens from it, kept open where already opened.

## The code today

- Spawning: the debug and practice choices "real_doors" and "real_doors_code" alternate an item (door_item_type()) and its door (choose_debug_spawn(), spawner.nvgt); roll_code_lock() decides key or code, half and half for mixed doors (practice_doors, which also brings fake doors, so not reused).
- Codes: make_door_code() (paper.nvgt), code_digits_min to max by level plus hardcore's code_digits_extra, capped at 6.
- The keypad: keypad_time() (door.nvgt) by level times hardcore's keypad_time_multipliers (0.75); enter_door_code() submits once the code's length is typed; the dial multiplies the limit by keypad_dial_multiplier.

## Proposed sections

1. The game: a "swift_locksmith" spawn (an item, then its door, key or code at random half and half, through choose_debug_spawn() and roll_code_lock()); minirun.nvgt's lists gain swift_locksmith after crash_course (weapons off, items on, doubles off, its win line), mini_win_level(); [swift_locksmith] win_level=15.
2. Codes and the keypad: make_door_code() in Swift Locksmith, 2 digits plus one every [swift_locksmith] digits_every (2) levels plus hardcore's extra, capped at digits_max (10), other runs still at most 6; keypad_time(digits) in Swift Locksmith, [swift_locksmith] digit_time (7500) shrunk digit_percent (5) a level, never under digit_floor (1000), times the digits and hardcore's multiplier.
3. Docks: the entries, swift_locksmith_minigame.txt, mini_runs.txt (list; inventory and items in swift locksmith), leak_patcher_minigame.txt (opens as you play swift locksmith), game_values.txt.

## Q&A log

Q1 (Claude): the three sections above?
A1 (dev): "Yes. Also, I decided it will go up to 12, not 10 digits." digits_max=12. Claude: at one more every 2 levels from 2, codes reach 9 by the win at level 15 (10 in hardcore), so 12 is never reached. Q2 (Claude): a digit every level from 2 (11 at level 10, 12 from level 11, hardcore from level 10), the keypad's per-digit time keeping it fair (recommended); or raise the win level?
A2 (dev): "I'd say a digit every level." [swift_locksmith] digits_every=1, digits_max=12: 2 digits at level 1, 12 from level 11 (hardcore from 10).
Q3 (Claude): two entries filling 4.7, bottom-up as built: (lower) "Added swift locksmith, a minigame where you unlock key locked and code locked real doors, picking up their keys and small papers on the way."; (upper) "Made it so swift locksmith's codes grow a digit every level, up to 12, with the keypad giving you time for each digit."
A3 (dev): "yes." PLAN SETTLED (2026-12-09): 3 sections (the game; codes and the keypad; docks), 4.7's 9th and 10th entries (4.7 full); the dev commits each section.
RENAMED before committing (dev, 2026-12-09): two words for consistency with the other games; offered Master, Swift, Speedy, Lucky, Rogue, Midnight; the dev chose "Swift Locksmith". Id swift_locksmith, docks swift_locksmith_minigame.txt, [swift_locksmith]; the win line "You've unlocked them all" stands. Breakthrough gets a first word too.
Breakthrough's first word (dev): offered Wall, Glass, Big, Brutal, Shattering, Final; the dev chose "Brutal Breakthrough". Id breakthrough kept (records, kept-open, [breakthrough]); the menu name, breakthrough_minigame.txt renamed brutal_breakthrough_minigame.txt, and its mentions; done in Section 1. 4.6, where Breakthrough's entries are, is tagged, so those stay.
The dev: "4.3 to 4.7 is not public yet, so I recommend rewording earlier entries". So Section 3 rewords Breakthrough's three earlier entries to "brutal breakthrough" (two in 4.6, one in 4.5), no new entry.

Section 1 BUILT (2026-12-09): minirun.nvgt's lists gain swift_locksmith after crash_course (spawn swift_locksmith, no weapons, items on, no doubles, its description and win line), Breakthrough named Brutal Breakthrough, mini_win_level(); spawner.nvgt: the swift_locksmith spawn alternates an item and its door as the real door choices do, and roll_code_lock() makes it either kind half and half; tuning, modes.nvgt and modes.ini [swift_locksmith] win_level=15; breakthrough_minigame.txt renamed brutal_breakthrough_minigame.txt with its name, and mini_runs.txt, sky_climber_minigame.txt and game_values.txt follow.
BUG (dev, Section 1's test): "I somehow ended up with a hand glider in the locksmith game." A key is placed as an item, and place_items() (spawner.nvgt) gives an item a second of a random kind beside it item_pair_percent of the time. FIXED: never in a mini run, so a key comes alone. (Never shipped: no entry.)
Test (the menu with Brutal Breakthrough and Swift Locksmith; a lone key or paper, then its door; keys used and codes typed; no weapon): PASSED. SECTION 1 COMPLETE (2026-12-09).
The dev: "the dock changes are supposed to be for section 3." The game document changes made in Section 1 (the Brutal Breakthrough file rename and the name in mini_runs.txt, sky_climber_minigame.txt, game_values.txt) were undone and move to Section 3; Section 1 is code only.

Section 2 BUILT (2026-12-09): minirun.nvgt swift_locksmith_digits() (easy's 2 plus one a level, hardcore's extra, at most 12) and swift_locksmith_digit_time() (7.5 seconds shrinking 5 percent a level, never under 1); paper.nvgt's make_door_code() uses the first in Swift Locksmith (other runs still at most 6); door.nvgt's keypad_time(digits) gives Swift Locksmith the digit time times the code's length times hardcore's keypad multiplier, enter_door_code() passing the length; the dial still multiplies it. tuning, modes.nvgt and modes.ini [swift_locksmith] digit_floor=1000, digit_percent=5, digit_time=7500, digits_every=1, digits_max=12. Code only.
First launch failed: swift_locksmith_digit_time was both the tuning value and the function; the function is now swift_locksmith_digit_ms() (saved as [[project_angelscript_name_clash]]).
Test (2-digit codes with about 15 seconds at level 1, 3 digits with about 21 at level 2): PASSED. SECTION 2 COMPLETE (2026-12-09).

Section 3 BUILT (2026-12-09): the two entries on top of "New in 4.7." (4.7 FULL, 10 of 10); Breakthrough's entries reworded to brutal breakthrough (two in 4.6, one in 4.5; none public, checked against the GitHub releases); breakthrough_minigame.txt renamed brutal_breakthrough_minigame.txt with its name; new swift_locksmith_minigame.txt; mini_runs.txt (the list, the unlock example, weapons, items only in swift locksmith); sky_climber_minigame.txt and leak_patcher_minigame.txt (opens from brutal breakthrough, swift locksmith); game_values.txt (names, swift locksmith's five values). PLAN COMPLETE. The version history's 4.7 section waits for the dev's commit of these entries.
