---
name: feedback_no_release_records
description: Never record tags or GitHub releases in aidocks or CLAUDE.md (from 2026-12-02); git tags and build/version.txt stay the source for the current version
metadata:
  type: feedback
---

Record neither tags nor GitHub releases (dev, 2026-12-02: "from now on, please do not record any tags made. This also means I'll make all of the tags from now on."). This widens the earlier rules: releases unrecorded since 2026-11-23 ("From now on, please do not record new releases in your memmories."), tags recorded from 2026-11-27 to 2026-12-01 ("You can record tags, but not git releases.").

**Why:** the dev tags and publishes themselves, so a recorded tag or release status goes stale; the tags already noted for 3.5 and earlier stay as history.

**How to apply:** never write a tag, the commit it sits on, or whether, when or where a version was released, in aidocks or CLAUDE.md. A version's section in [[project_version_history]] keeps its entries, plans and the next version's opening, nothing about its tag. For the current version, read build/version.txt and, when needed, `git tag`.
