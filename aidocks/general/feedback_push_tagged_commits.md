---
name: feedback_push_tagged_commits
description: Claude may push tags, forced or not (dev, 2026-12-06), e.g. after moving a tag the dev asked to move; branches stay the dev's to push; Claude still never makes a new tag
metadata:
  type: feedback
---

Claude may push tags to GitHub, with or without --force. Branches (main) are still the dev's to push, and Claude still never creates a tag on its own ([[feedback_tag_full_versions]]).

**Why:** the dev (2026-12-06), after asking Claude to move V4.00 onto the newer docs commit: "You are allowed to push tags, forceful or otherwise." Earlier history: 2026-11-28 allowed pushes only for tagged commits; 2026-12-02 took pushing away when the dev took over tagging.

**How to apply:** when the dev asks to move or fix a tag, move it with git tag -f and push it (git push --force origin <tag>), then confirm with git ls-remote. Don't push main or other branches unless the dev asks for that push outright.
