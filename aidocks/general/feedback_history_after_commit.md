---
name: feedback_history_after_commit
description: Add a version's project_version_history section only after the dev has committed its last entry, never in the same change (dev, 2026-12-03)
metadata:
  type: feedback
---

When a version's last changelog entry fills it, Claude waits for the dev to commit that entry, then adds the version history section (and the MEMORY.md pointer) as its own change.

**Why:** the dev, as 3.9 filled (2026-12-03): "Please add the version history after I commit the entry, not before."

**How to apply:** after the filling entry, say the version is full and ready to commit; once the dev says committed, write the history section. Related: [[project_version_history]], [[feedback_no_release_records]].
