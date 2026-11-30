---
name: project_publish_3_2_after_3_3
description: when 3.3 is finished and tagged, publish the private V3.2 draft release; the dev then makes the 3.3 release by hand
metadata:
  type: project
---

At the dev's request (2026-11-30) Claude made a private draft release for 3.2: "StrideRush V3.2" on the V3.20 tag, no notes, with the installer and portable 7z from releases/archives. The last published release is V2.9 (none for 3.0 or 3.1). The dev: "I'm not ready to fully release the game, and I wanted to wait untill I make the 3.3 release when that's done."

Then the dev: "when we finish 3.3, make the 3.2 game public, then I'll make a manual release for 3.3."

**Why:** the dev wants 3.2 to go out only alongside 3.3, not on its own now.

**How to apply:** once 3.3's last changelog entry is in and V3.30 is tagged and pushed ([[feedback_tag_full_versions]]), publish the draft with gh release edit V3.20 --draft=false, say so, then leave the 3.3 release to the dev. Don't make a 3.3 draft or release unless asked. Releases themselves are never recorded in memory ([[feedback_no_release_records]]); delete this memory once the draft is published.
