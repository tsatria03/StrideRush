---
name: project_free_hardcore_plan
description: COMPLETE (2026-12-03, 3.8's 8th entry, 2 sections): hardcore in free runs, standard or hardcore at setup and from the console, for the dev to try hardcore and the autopilot in it; Q&A log
metadata:
  type: project
---

# Free run hardcore plan

The dev (2026-12-03), after [[project_hardcore_plan]]: "is it possible to eculate the hardcore mode in a free run game?" Claude: partly by hand (lives 1, adding no survival items, set obstacle health, spacing), but double damage, the trimmed shop and double gold are tied to hardcore_run, which free runs never set; offered a console setting. The dev: "I was hoping to have that because it would be fun for me to test that, and even the auto pilot."

## Facts

- Free setup (choose_free_setup(), freerun.nvgt): steps (choose_steps(true), both open), then choose_free_difficulty() (none or any level).
- The console's settings tab lists modify death mode, environment, footsteps, heartbeat, running difficulty, practice hints, running speed, spacing, step mode, alphabetically.
- Free spacing comes from free_spacing_min_times and free_spacing_max_times (next_gap(), spawner.nvgt), not set_run_difficulty()'s floor times, so the spacing multiplier needs applying there too.
- Free runs spend run_coins, set from the console, as hardcore already does.

## Q&A log

Q1 (Claude): where: asked at setup after the steps (choose_survival(), always open in a free run, as its steps are), and a console item "modify survival" in the settings tab after modify step mode, saying what it's set to. Recommended.
A1 (dev): "Yes. that works."
Q2 (Claude): what hardcore does in a free run: the four multipliers (damage, health, spacing on the free spacing too, gold), the trimmed shop, and a start with 1 life; the console stays a sandbox, so giving lives or items, adding capsules or shields to the belt and the rest all still work. Recommended.
A2 (dev): "Yes."
Q3 (Claude): switching from the console mid-run: the rules change from that moment (blows straight away, obstacles' health and spacing from the next ones placed, gold from the next packs opened, the shop on its next opening); lives untouched (modify player lives for that), the 1-life start only for a new run or replay; kept through replays like the other free settings; the statuses' survival line shown in free runs too. The console says "Survival set to hardcore." Recommended.
A3 (dev): "yes".
Q4 (Claude): two sections, 1 the code (setup question, console item, the rules in free runs, the spacing multiplier on free spacing, the statuses line), 2 docs (free_runs.txt, hardcore_runs.txt); entry: "Added standard or hardcore to free runs, asked after the steps and changed from the console with modify survival, so you can try hardcore's single life, multipliers and player shop in a free run." (3.8 at 8 of 10). On a yes, settled.
The dev: "WIll the survival question be asked before the difficulty level? If so, good." Claude: yes, steps, survival, difficulty, as an endless run; escape steps back one menu each. A4: sections and entry agreed. PLAN SETTLED (2026-12-03).

## Section plan (SETTLED 2026-12-03)

1. Code: choose_free_setup() asks choose_survival() (always open in a free run) between the steps and choose_free_difficulty(), escapes stepping back one menu; a free run's survival kept by reset_free_settings()'s replays like its other settings; "modify survival" after modify step mode in the console's settings tab ("Choose your survival. Currently set to standard.", "Survival set to hardcore."); the rules apply in a free run by hardcore_run (multipliers, shop), the spacing multiplier also on free_spacing times (next_gap()); a 1-life start (free_lives) when chosen at setup; the statuses' survival line in free runs too.
2. Docs: free_runs.txt, hardcore_runs.txt, the entry (3.8 at 8 of 10).

## Build log

Section 1 BUILT (2026-12-03, on 619e7ce): choose_survival(bool always_open) (a free run's always open); choose_free_setup() asks it between the steps and the difficulty, escapes stepping back; free_survival_menu() ("modify survival" after modify step mode, "Survival set to hardcore.") in freerun.nvgt; free_setup_lines() gains survival; a free run starts (and replays) with 1 life in hardcore (menu.nvgt); next_gap() multiplies the free spacing times by the spacing multiplier; the statuses' survival line in free runs. The rest (multipliers, shop, gold, starting values) already follows hardcore_run. Language: 6 lines (1827).
- Tests 1 to 3 passed (2026-12-03), free run opened for them by a temporary free_mode_unlocked() return true at the dev's request, reverted after: the survival menu in free setup and its escape; 1 life, modify survival, the trimmed shop in hardcore; switched to standard, the full shop back, survival, standard in the statuses, lives unchanged. Section 1 COMPLETE.
Section 2 BUILT (2026-12-03, on a037611): free_runs.txt (setup, the settings list, view current setup, a modify survival paragraph), hardcore_runs.txt (free runs can be hardcore, counting nothing), the entry (3.8 at 8 of 10). PLAN COMPLETE (2026-12-03).
