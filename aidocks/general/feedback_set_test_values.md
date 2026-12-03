---
name: feedback_set_test_values
description: Claude sets the values a test needs (modes.ini and similar files) itself, and puts them back after; the dev only relaunches and plays (dev, 2026-12-02)
metadata:
  type: feedback
---

When a test step needs a value changed in a data file such as modes.ini, Claude makes the change before giving the step, says what it set, and restores the shipped value once the tests are done.

**Why:** the dev, during the defaults section plan's section 2 tests (2026-12-02): "Can you please set them for me? Do that for the rest of the tests."

**How to apply:** edit the file directly (CRLF kept), name the values in the step, and after the last test put them back so the file matches the regenerated one. Related: [[feedback_test_steps_one_at_a_time]].
