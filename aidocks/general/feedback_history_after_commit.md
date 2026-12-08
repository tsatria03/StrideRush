---
name: feedback_history_after_commit
description: Add a version's project_version_history section only after git log shows the dev's commit of its tenth (or a major's twentieth) entry, never in the same change; broken once in 4.3, restated by the dev 2026-12-08
metadata:
  type: feedback
---

When a version's last changelog entry fills it, Claude waits for the dev to commit that entry, then adds the version history section (and the MEMORY.md pointer) as its own change.

**Why:** the dev, as 3.9 filled (2026-12-03): "Please add the version history after I commit the entry, not before." Claude broke this on 2026-12-08: it wrote 4.3's history section in the same docks section as 4.3's tenth entry, so the dev committed both together. The dev, after tagging 4.3: "From now on, do not update the version history untill you see my final commit for it. I mean the tenth entry."

**How to apply:** when a docks section fills a version (the tenth entry, or the twentieth for a major x.0), write only the docks; don't touch project_version_history.md or its MEMORY.md line. Say the version is full and ready to commit. Only once git log shows the dev's commit containing that last entry, write the history section as its own change, and list it for the dev to commit. Related: [[project_version_history]], [[feedback_no_release_records]].
