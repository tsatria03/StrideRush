---
name: project_config_pack_plan
description: IN PLANNING (2026-12-08, for 4.4): the config files packed into data/compiled/config.crz, loose copies in data/decompiled/config winning over the pack, and a miscellaneous menu to compile and decompile them, modeled on CookieCraze; the keyboard tab hidden while keys come from the pack; Q&A log
metadata:
  type: project
---

# Config pack plan

The dev (2026-12-08): "I had a big idea, but you'll need to refference cookie craze again for this. I did a data reorg, and put the hole config in the decompiled folder. Look at what cookie offers in it's misc menu." Then, on Claude's summary: "That's exactly right. Language files are excluded from being packed. This is useful so no ordenary person can casually go editting things. If an advanced player really wants to edit these files, then they will need to decompile it. Another thing, the keyboard tab will be hidden on a compiled data pack because you will not be able to rebind any keys while it is."

## The reference (CookieCraze, read only, never named in code)

- menu.nvgt's miscellaneous menu (on the main menu): compile data config and decompile data config, then back.
- configfuncts.nvgt: CONFIG_LOOSE_DIR data/decompiled/config/, CONFIG_PACK_PATH data/compiled/config.crz. read_config_text(relative path): the loose file if it exists, otherwise the pack's copy (pack_file, opened for reading once). list_loose_config_files() (every file in each folder under the loose dir, by its pack name, such as tables/ranks.table); compile_config_pack() (closes the read pack, rebuilds config.crz from scratch out of the loose files, returns how many went in or -1); decompile_config_pack() (extracts every packed file to the loose dir, creating folders, returns how many or -1).
- Compile asks "Are you sure you want to compile your data config? This will replace data/compiled/config.crz with the N files in data/decompiled/config." and says "There are no config files in data/decompiled/config to compile." with none; decompile asks the same way, adding "Config files already exist there, and any that are also in the pack will be overwritten." when there are some, and says "There is no data/compiled/config.crz to decompile." without a pack. Both reload the config and report how many files, never delete anything; going back to the pack means deleting data/decompiled yourself.
- Its readme explains it for modders: the released game ships only config.crz.

## Stride Rush today (the dev's reorg, uncommitted 2026-12-08)

- The four config files moved from sdr/data/config to sdr/data/decompiled/config: game/achievements.ini, game/modes.ini, main/joystick.ini, main/keyboard.ini; sdr/data/compiled exists, empty. Language files stay in sdr/data/lang, never packed.
- The code still reads the old paths: keyboard_ini_path (contfuncts.nvgt), joystick_ini_path (joystick.nvgt), modes_path (modes.nvgt), achievements_path (achievements.nvgt); the game can't find them until they change.
- Reads go through ini.load(path); ini.nvgt also has load_string(data), so a packed file can be read as text. Writes: keyboard and joystick rebinding save through kc_save_preserving() (bindings_menu.nvgt); modes.ini is written again when missing if "Write modes.ini again when it's missing" is on (modes_write(), modes.nvgt).

## Q&A log

Q1 (Claude, 2026-12-08): rebinding saves to keyboard.ini and joystick.ini alike; with the keyboard tab hidden while keys come from the pack, what of the joystick tab (rebind joystick buttons, but also the vibration checkbox, saved with the settings, and view current joystick bindings)? Hide only its rebind button (recommended), or the whole tab? A1 (dev): "Oh I forgot. The joystick tab will also be hidden as well". So both the keyboard and joystick tabs are hidden while the game reads its config from the pack.
