---
name: project_ui_themes_plan
description: SETTLED (2026-12-12, for 5.2's 1st and 2nd entries, 3 sections; 5.2 the last version): menu and dialog themes, players adding their own folders, two buttons in the settings General tab, modeled on SimpleFighter's theme buttons; no sound packs; Q&A log
metadata:
  type: project
---

Status: SETTLED (2026-12-12), 3 sections (the last docks only), for 5.2's 1st and 2nd entries, waiting for the dev to commit it. Nothing built yet. 5.2 is the last version ([[project_final_version]]), at 0 of 10.

How it started: the dev moved every sound into sounds/default/ for top-level sound packs, with menu and dialog sounds in theme folders, and asked for players' own packs and themes and "3 buttons" in the General tab, after SimpleFighter. Claude began a sound packs plan (Q1: a pack falls back to default, packs as loose folders chosen by a setting, never compiled; Q2: a theme missing a sound falls back to the default theme). Then the dev: "Actually, let's redo this plan because I just realized that simple fighter does not have a sounds/<pack> thing. Instead, I reverted my change a little bit. The dialog and menu themes are unchanged." and, asked what the pack button would choose: "get rid of the sound pack button. That's no longer needed. I realized that this game never needed a top level sound pack." So this plan is themes only; the no-top-level-packs rule stands ([[project_sound_layout]]), and only its no-themes rule is overturned.

The layout now (uncommitted): sounds/game and sounds/main as before; the menu sounds in sounds/main/ui/menu/default/ (click, close, edge, enter, music, open, speaker, wrap), the dialog sounds in sounds/main/ui/dialog/default/ (close, copy, error, open, scroll). A player's theme is another folder beside default, such as sounds/main/ui/menu/<name>/. Until the code changes, menus and dialogs find none of their sounds.

The code today: setupmenu.nvgt's menu_sound(name) caches sounds/main/ui/menu/*name* once per launch; dialog sounds come from main/ui/dialog; game sounds through get_pack_sound() (soundfuncts.nvgt), "sounds/" + path. Releases ship sounds/ as loose folders, so players can add theme folders.

SimpleFighter (read only, [[reference_simplefighter_readonly]]): settings General tab buttons such as "Select menu theme. Currently set to <name>"; pressing one lists the theme folders (get_pack_sound_folders()), with an error dialog if there are none; menuchoosers() (menu_callbacks.nvgt) offers each by name, previewing its sounds with key combinations while focused (Control plus C the click, Control plus L the close and so on), then "Menu theme set. Press enter to continue."; saved with the settings. Its themes have no fallback.

## Q&A log

Settled from the earlier plan: a menu or dialog theme missing one of its sounds falls back to the default theme's (dev: "agreed"). No compiling or decompiling; themes are loose folders chosen in the settings.

Q1 (the buttons): two buttons in the General tab, after its checkboxes (lists, checkboxes, then buttons, [[feedback_settings_tab_order]]): "Select menu theme. Currently set to default" and "Select dialog theme. Currently set to default", each opening a list of the theme folders by name; main menu only, as the General tab is. Asked, recommending that. Dev: "The dlg button should appear first, but otherwise agreed." Settled: "Select dialog theme. Currently set to default" first, then "Select menu theme. Currently set to default".

Q2 (hearing a theme before choosing it): as SimpleFighter, while a theme is focused in the list, Control plus a letter plays that theme's sound: for a menu theme C click, L close, E edge, N enter, O open, W wrap, M music and S speaker; for a dialog theme O open, L close, C copy, E error and S scroll; the list's intro says so in one sentence. Asked, recommending that. Dev: "Agreed, minus the music and speaker sound". Settled: menu theme previews are Control plus C, L, E, N, O and W only; dialog theme previews as proposed.

Q3 (music and speaker): the menu music and the test speakers sound sit in the default menu theme folder too; asked whether a menu theme replaces them (falling back to default's when it has none, like any theme sound) or whether they stay the same whatever the theme, recommending that a theme can replace them, unpreviewed, since the dev put them in the theme folder. Dev: "Yes. I think SF does this" (checked: SimpleFighter's setupmenu.nvgt adds the menu music from main/menus/<menutype>/, and its test speakers plays main/menus/<menutype>/*speaker*; its dialogs also take their sound from the menu theme, having no dialog themes). Settled: a menu theme can replace the menu music and the speaker sound, falling back to default's.

Q4 (saving and a missing theme): both choices saved in settings.srf with the other settings, "default" to start and after delete game settings; a saved theme whose folder is gone (a player removed it) quietly goes back to default at launch. Asked, recommending that. Dev: "agreed". Settled.

Q5 (choosing one): Enter on a theme takes effect at once (menu_sound()'s cache and the dialog sounds rebuilt, so the next sound is the new theme's, the menu music switching if it differs) and says "Menu theme set to <name>." or "Dialog theme set to <name>." as one spoken line, back in the settings window on the button, which now reads "Currently set to <name>"; Escape steps back silently, as nested menus do ([[feedback_menus_say_canceled]]), and the list opens on the current theme. Asked, recommending that. The dev asked whether SimpleFighter does that; Claude: partly (its list opens at the top, it shows a "Menu theme set. Press enter to continue." dialog, Escape says "canceled", it takes effect at once as its menus read the theme each time, and its rebuilt window doesn't return focus to the button); four differences, each matching Stride Rush. Dev: "I agree with yours". Settled as proposed.

## The plan

Section 1, the themes themselves: dialog_theme and menu_theme strings, "default" to start, saved and read with the settings (savefuncts.nvgt), a saved one whose folder is gone back to default at launch; menu_sound() (setupmenu.nvgt) and the dialog sounds look in sounds/main/ui/menu/<theme>/ and .../dialog/<theme>/, then the default theme's folder, the menu music and speaker sound included; a theme change rebuilds the caches. This also gives menus and dialogs their sounds back after the folder move.

Section 2, the settings: two buttons after the General tab's checkboxes, "Select dialog theme. Currently set to <name>" then "Select menu theme. Currently set to <name>"; each opens its list of theme folders, on the current one, with Control plus O, L, C, E and S previewing a dialog theme and Control plus C, L, E, N, O and W a menu theme, the intro saying so; Enter takes effect at once and says "Dialog theme set to <name>." or "Menu theme set to <name>.", back on the button; Escape steps back silently.

Section 3, docks only ([[feedback_docks_last_section]]): "New in 5.2." with the entries and build/version.txt to 5.2; the readme's General tab paragraph; customizing_sounds.txt (adding your own theme folders, the fallback); the language template.

Changelog entries, 5.2's 1st and 2nd, newest on top (dev: "That works."; settled):
- Added your own menu and dialog themes, made by putting a folder of sounds beside the default theme's in the sounds folder, with any sound a theme leaves out coming from the default theme.
- Added menu and dialog themes, chosen with select dialog theme and select menu theme in the general tab of the settings menu, where you can hear a theme's sounds before choosing it.
