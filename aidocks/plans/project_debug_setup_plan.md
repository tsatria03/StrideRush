---
name: project_debug_setup_plan
description: SETTLED (2026-12-01, 2 sections): the debug run's nine questions replaced by one debug setup form, after SimpleFighter's arena setup; debug options only, so no docks or changelog; Q&A log
metadata:
  type: project
---

# Debug setup plan

The dev (2026-11-30, during the autopilot plan): "After this plan is built, I need to talk about the debug run itself because if you look very closely, there are now like a million questions it asks." Reference: SimpleFighter's arena setup ([[reference_simplefighter_readonly]], read only). Started 2026-12-01 on 756ee54, 3.4 at 2 of 10.

## Facts

- Today (menu.nvgt play_game(), stages 1 to 8): environment (skipped with one environment), spawn, speed, steps, the autopilot question and on Yes its difficulty, footsteps, heartbeat, whether lives can run out. Escape steps back one question at a time; escape on the environment goes back to the mode menu. Each question is a form_menu run through debug_add() and debug_run(), opening on its last choice for as long as the game is open (debug_choices), else its default (random, all, 500 ms, classic steps, No, none, Yes, Yes, Yes), spoken.
- Debug options are source only (SCRIPT_COMPILED skips them) and their text never reaches the language files: each function holding it follows a "DEBUG OPTION" comment ([[feedback_call_them_debug_options]]). Never in the docks or the changelog.
- SimpleFighter's arena_setup_form() (src/includes/main/menus/game_menu.nvgt): one audio_form window, "arena setup", with a list per choice (map mode, ambience type, music type, tile type) and volume sliders, then okay (the default button, so enter on any list starts) and cancel; escape or cancel says "canceled" and returns; space previews the focused list's sound, looping, following the arrows, stopping when you tab past its group.
- Stride Rush already uses audio_form windows directly (settings_menu.nvgt, bindings_menu.nvgt), so no new dependency.

## Q&A log

Q1 (Claude, 2026-12-01). The shape: one "debug setup" window in place of the nine questions, opened by debug run in the mode menu: a list for each choice, in today's order (environment, spawn, speed, steps, autopilot mode, autopilot difficulty, footsteps, heartbeat, lives running out), each opening on its last choice for as long as the game is open, else today's defaults; tab and shift tab move between them, arrows change the focused one; then a start button (the default, so enter on any list starts the run) and a cancel button; escape or cancel steps back to the mode menu silently, as a nested menu does. Recommended: as described.
A1 (dev): "Almost right, but 2 things. 1, start should be okay. 2. The form should be able to remember your choices as well." The start button is "okay", as SimpleFighter's; the rest as described, the remembering to be settled next.

Q2 (Claude, 2026-12-01). Remembering: the form already remembers every choice for as long as the game is open (the debug questions do today); should it also remember them after you close and relaunch the game, saved to a debug file beside the settings file in the player's app data folder (not sdr/data, which the build copies into every release), read and written only when running from source? Recommended: saved across launches, since debug runs are tested over many sessions and relaunches are frequent.
The dev: "What about a debug folder? I'm not sure what file would go there." Claude first offered sdr\debug (the build copies only data, docks, lib and sounds); the dev: "No no, I mean in the app data. "C:\Users\tonys\AppData\Roaming\tsatria03\StrideRush"", which holds lang, preffs (settings.srf) and saves (game.srf), APPDATA_DIR in dec.nvgt. Proposed: a debug folder there beside preffs and saves, holding debug_setup.srf, a savedata file like settings.srf and game.srf (its own key), with the form's last choice for each list, read when the form opens and written on okay, only from source.
A2 (dev): "Actually, I have a better idea. What about debug.srf? That will go in the preffs folder because aren't they tecknicly settings?" Agreed: APPDATA_DIR + "preffs/debug.srf", a savedata file with its own key beside settings.srf, remembering the form's last choices across launches; read when the form opens, written on okay, only from source (a release never creates it).

Q3 (Claude, 2026-12-01). The lists and their choices, named choices rather than yes and no, as the settings menus are ([[feedback_named_menu_choices]]): environment (random first, then each environment; left out with only one); spawn (all first, then the rest alphabetically, as today); speed (500 ms down to 50 ms in 50s); steps (classic steps, rhythmic steps); autopilot mode (manual control, auto control); autopilot difficulty (none to chaos, always in the form but only used under auto control); footsteps (heard, silent); heartbeat (heard, silent); lives (can run out, never run out). Defaults as today: random, all, 500 ms, classic steps, manual control, none, heard, heard, can run out. Recommended: as listed.
The dev asked what the free run's death mode says: no deaths, normal deaths, practice deaths; today's debug No differs (blows never end it, but a hazard fall restarts the whole run). Claude offered a death mode list matching the free run's. Dev: "Let's make it different, so 3 choices, not 2." So lives becomes death mode: no deaths, normal deaths (the default), practice deaths, each behaving as the free run's does (a hazard on no deaths sets you down past it, no longer restarting the run).
A3 (dev): "the env should focus on default, not random." Then, correcting Claude's reading: "No I mean random will appear last, but default will be the first item, and auto focused." The environment list is each environment with default first, then random last (as today's question), focused on default the first time; the rest of the list as proposed.

Q4 (Claude, 2026-12-01). The sections, to settle the plan: 1. the form: debug run in the mode menu opens "debug setup" (an audio_form window, its lists as above, okay and cancel), replacing play_game()'s stages 1 to 8; the choices saved to preffs/debug.srf on okay and read as it opens, from source only; the old question functions, debug_add(), debug_run() and debug_choices removed; the form's text behind a DEBUG OPTION comment so the language template leaves it out. 2. death mode in debug runs: the free run's no, normal and practice deaths applied to a debug run (today's lives-can-run-out answer and its hazard restart retired). No docks or changelog (debug options). Test steps for each, debug only. Recommended: as listed.
A4 (dev): "yes".

## Settled design (2026-12-01)

- Debug run in the mode menu opens one audio_form window, "debug setup", source only: lists for environment (each environment, default first, then random last; focused on default the first time), spawn (all first, then the rest alphabetically), speed (500 ms down to 50 ms in 50s), steps (classic steps, rhythmic steps), autopilot mode (manual control, auto control), autopilot difficulty (none to chaos, used only under auto control), footsteps (heard, silent), heartbeat (heard, silent), death mode (no deaths, normal deaths, practice deaths); then okay (the default button, so enter on any list starts the run) and cancel. Escape or cancel steps back to the mode menu silently. First-time defaults: default, all, 500 ms, classic steps, manual control, none, heard, heard, normal deaths.
- Each list opens on its last choice, saved to APPDATA_DIR + "preffs/debug.srf" (savedata, its own key) on okay and read when the form opens, only from source.
- Death mode in a debug run behaves as the free run's (no deaths: the last life never lost, a hazard or floor breaker setting you down past it; normal; practice), replacing the lives-can-run-out answer and its hazard restart.
- The form's text after a DEBUG OPTION comment; no docks or changelog.

## Sections (PLAN SETTLED 2026-12-01)

1. The form, replacing play_game()'s stages 1 to 8, with preffs/debug.srf; the old question functions, debug_add(), debug_run() and debug_choices removed.
2. Death mode in debug runs.

## Build log

Section 1 BUILT (2026-12-01, on d58a51f): menu.nvgt. play_game()'s debug stages 1 to 8 are one stage calling debug_setup(only_type, speed, steps, beats, can_run_out), true on okay, false on cancel or escape (silently back to the mode menu). debug_setup(), after a DEBUG OPTION comment: an audio_form "Debug setup" window with Environment (left out with one environment; default moved first, random last), Spawn, Starting speed, Steps, Autopilot mode, Autopilot difficulty, Footsteps, Heartbeat and Death mode lists, built by debug_list() (positioned on the saved id, else the default), then &Okay (the default button) and &Cancel (escape), focus on the first list. On okay it sets debug_env, only_type, speed, rhythmic_steps, autopilot_on and autopilot_level (level only under auto control), footsteps and heartbeat, debug_death_mode ("no", "normal", "practice"), and saves every id to debug_saved, a savedata on APPDATA_DIR + "preffs/debug.srf" with its own key, read with load() as the form opens. The spawn list's choices come from debug_spawn_choices() (choose_spawn_types()'s building kept word for word, after its own DEBUG OPTION comment). Removed: choose_debug_env(), choose_spawn_types(), choose_start_speed(), choose_debug_steps(), choose_debug_autopilot(), choose_footsteps(), choose_heartbeat(), choose_lives_can_end(), debug_add(), debug_run(), debug_choices. Until section 2, death mode maps to the old answer: normal deaths can run out, no and practice deaths behave as today's No. The language template gained only the autopilot document's name (autopilot=autopilot, from section 7 of the autopilot plan, not refreshed then); english.lng synced.
- Then the dev: "The menu music should fade out if you enter the debug setup". debug_setup() calls m.fade_music() as it opens and m.play_music() on cancel, so the mode menu has it back ([[project_menu_music_rule]]).
- Test 1 passed (the window, its defaults on a fresh launch, escape back to the mode menu with the music, a run started with the chosen lists).
- Test 2 passed (the choices remembered within the session and after a relaunch, debug.srf in preffs). All of section 1's tests passed (2026-12-01).
