---
name: feedback_tag_full_versions
description: The dev makes every tag (from 2026-12-02); Claude never tags, moves a tag or pushes for one, and only says when a version's changelog block is full; nothing for the next version is built until the dev says the full one is tagged
metadata:
  type: feedback
---

The dev makes all tags themselves. Claude never creates, moves or pushes a tag, and doesn't offer to.

**Why:** the dev (2026-12-02), after 3.5's tag had to be moved three times: "from now on, please do not record any tags made. This also means I'll make all of the tags from now on." This replaces the earlier rule (2026-11-28) where Claude asked "Shall I tag it?" and then recorded, committed, tagged and pushed.

**How to apply:** when a version's changelog block holds its last entry (10 for a minor, 20 for a major), say the version is full and ready for the dev's tag, and add the version's section to [[project_version_history]] with its entries and plans but no tag or commit ([[feedback_no_release_records]]). The next player-facing change still opens the next version's block and bumps build/version.txt. Pushing is the dev's too ([[feedback_push_tagged_commits]]).

WAIT FOR THE TAG (dev, 2026-12-11, when Claude started reading code for [[project_last_choices_plan]] Section 1 right after 5.0 filled: "Do not do section 1 yet. I did not tag 5.0."): once a version is full, build nothing for the next version until the dev says the full one is tagged. Writing the full version's history section is fine; any code or docks for the next version waits for the dev's word.
