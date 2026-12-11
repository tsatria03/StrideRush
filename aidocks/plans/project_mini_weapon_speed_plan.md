---
name: project_mini_weapon_speed_plan
description: COMPLETE (2026-12-10, 4.9's 7th entry, 2 sections): minigame weapons speeding up every level, swings and gunfire, two [mini_runs] values, so weapons keep up in the breaking games and Bug Hunt; Q&A log
metadata:
  type: project
---

# Minigame weapon speed plan

Status: COMPLETE (2026-12-10), 4.9 at 7 of 10.

The dev: "You know how the weapon powerups increase/decrease swing times, and firing times? I was thinking that for the minigames, you could put them in as globals in the mini runs section. Each time you level up, your weapon swing time decreases, meaning you can swing faster. As for the guns, you can also shoot faster. I recommend 2 named values. What do you think? We can talk about the defaults."

The code today: every weapon's timing goes through current_fire_gap() (powerup.nvgt): the pistol's 200 ms and the machine gun's 100 ms between shots, and each melee weapon's windup (melee_swing_times, 50 to 400) and recovery (melee_recovery_times, 25 to 200); Quick Swings and Rapid Fire halve a gap (powerup_fire_faster 0.5), Clumsy Swings and Sticky Trigger double it. Weapons are drawn only in Bug Hunt, Brutal Breakthrough, Crash Course, Road Rage and Takedown.

Claude's notes: a per-level speed-up multiplies into current_fire_gap() beside the powerups, so both stack; it compounds like the strength rise. Damage over time grows 1/(1 - p) per level while toughness grows 10 percent a level, so weapons only keep pace near p = 9: at 3 percent a level, level 30 gaps are 41 percent of today's (pistol 83 ms, machine gun 41); at 5, 23 percent (pistol 45, machine gun 23); at 7, 12 percent (pistol 24, machine gun 12); at 10, 5 percent (pistol 9, machine gun 5), faster than the game can usefully tell apart.

## Q&A log

Q1 (Claude): two [mini_runs] values, swing_speedup_percent (melee windup and recovery) and fire_speedup_percent (gun gaps), each the percent quicker every level past the first, compounding, stacking with the weapon powerups, 0 to 20 (0 for no speed-up); then the defaults as Q2 (recommended)?
A1 (dev): "I agree. I thought this would help because of the toughness of the obstical in question." The shape stands.
Q2 (Claude): the defaults, both 5: weapons twice as fast by level 15 (0.95 to the 14th is 0.49) and about 2.6 times by level 20, the middle of the weapon games' ranges (Bug Hunt 20 to 30, Brutal Breakthrough and Road Rage 15 to 25, Crash Course and Takedown 10 to 20), the pistol then about 75 ms and the machine gun 38 (recommended); or a higher fire_speedup_percent, such as 7, for the gun-heavy games.
A2 (dev): "I'd say 5 and 5." swing_speedup_percent=5, fire_speedup_percent=5.
Q3 (Claude): the entry, 4.9's 7th: "Added weapon speed-ups to minigames, both set to 5 percent in modes.ini, so your swings and gunshots get quicker with every level, helping you keep up as the obstacles you break get tougher."; docks: mini_runs.txt's weapons paragraph, the five weapon minigames' Getting harder sections, game_values.txt's two values; 2 sections, code then docks (recommended).
A3 (dev): "That works." PLAN SETTLED (2026-12-10).

## Section 1: code

tuning.nvgt mini_swing_speedup_percents = {5, 7} and mini_fire_speedup_percents = {5, 7} (standard, hardcore); modes.nvgt reads [mini_runs] swing_speedup_percents and fire_speedup_percents (mode_ints, 0 to 20); minirun.nvgt's mini_weapon_speed(bool gun), (1 - percent / 100) to the power of the level past the first in a mini run, the pair's second number in hardcore, 1 otherwise; powerup.nvgt's current_fire_gap() multiplies by it beside the powerups (the gun gaps and both parts of a swing go through it); modes.ini gains both as 5,7.

## Section 2: docks

The entry, 4.9's 7th; mini_runs.txt's weapons paragraph; the Getting harder sections of Bug Hunt, Brutal Breakthrough, Crash Course, Road Rage and Takedown; game_values.txt's two values. Docks committed per the split rule: docks/game then aidocks by Claude when over 10, docks/main always the dev's.
CHANGED (dev, after settling): "Oh wait, these should have comma pares because of hardcore. put 5,7 for both." Both values are standard and hardcore pairs, swing_speedup_percents=5,7 and fire_speedup_percents=5,7 (plural, as [difficulty]'s pairs and speedup_periods are named). The entry becomes: "Added weapon speed-ups to minigames in modes.ini, so your swings and gunshots get 5 percent quicker with every level, or 7 in hardcore, helping you keep up as the obstacles you break get tougher." PLAN SETTLED again.
SECTION 1 BUILT (2026-12-10): tuning.nvgt's mini_swing_speedup_percents and mini_fire_speedup_percents {5, 7}; modes.nvgt reads both (mode_ints, 0 to 20, in the section's alphabetical order); minirun.nvgt's mini_weapon_speed(gun); current_fire_gap() multiplies the gap by it before the powerups; modes.ini gains fire_speedup_percents=5,7 and swing_speedup_percents=5,7.
Section 1 test (level_obstacles 1, restored after): the machine gun and a melee weapon in Road Rage clearly quicker by level 15. PASSED. SECTION 1 COMPLETE.
SECTION 2 BUILT (2026-12-10): the entry, 4.9's 7th; mini_runs.txt's weapons paragraph; the five weapon minigames' Getting harder sections; game_values.txt's two pairs. PLAN COMPLETE.
