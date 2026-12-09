---
name: project_form_control_limit
description: audio_form windows (deps/form.nvgt) hold at most form_max_controls controls (100, raised from 50 on 2026-12-08); past it a control is silently refused, and the settings window lost its cancel button and escape that way
metadata:
  type: project
---

deps/form.nvgt refuses any control created once a window has form_max_controls active controls: every create_ function returns with form_error_window_full, and nothing is spoken or logged. The limit was a hard-coded 50 until 2026-12-08.

**Why it matters:** the settings window (settings_menu.nvgt) creates about 52 controls from the main menu, its tab panel, every checkbox, list, slider and button, with Save settings and Cancel made last. When the menu navigation keys list made it 50, Cancel was silently refused, so escape (which presses the cancel button) stopped closing the window. The dev found it by testing the commit before the change (Claude stashed the work), and Claude traced it to the limit. Raised to 100 as form_max_controls.

**How to apply:** when a settings option or any control is added and something at the end of the window stops working (Cancel, Save, escape, the last tab's controls), count the window's create_ calls against form_max_controls first. Related: [[project_menus_code_history]].
