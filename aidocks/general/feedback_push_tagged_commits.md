---
name: feedback_push_tagged_commits
description: Claude may push tags, forced or not (dev, 2026-12-06), e.g. after moving a tag the dev asked to move; branches stay the dev's to push; Claude still never makes a new tag
metadata:
  type: feedback
---

Claude may push tags to GitHub, with or without --force. Branches (main) are still the dev's to push, and Claude still never creates a tag on its own ([[feedback_tag_full_versions]]).

**Why:** the dev (2026-12-06), after asking Claude to move V4.00 onto the newer docs commit: "You are allowed to push tags, forceful or otherwise." Earlier history: 2026-11-28 allowed pushes only for tagged commits; 2026-12-02 took pushing away when the dev took over tagging.

**How to apply:** when the dev asks to move or fix a tag, move it with git tag -f and push it (git push --force origin <tag>), then confirm with git ls-remote. Don't push main or other branches unless the dev asks for that push outright.

ONE-TIME EXCEPTION (dev, 2026-12-11: "I'll let you force push this one time."): Claude reworded one pushed commit message (56e4609 to 8727358, "just before" to "just after" the escape question, 682e05f rebuilt on it as 60138f4, trees unchanged, author and dates kept) and force-pushed main with a lease on the old commit. This does not extend: branch pushes stay the dev's, and pushed history is left alone unless the dev says otherwise each time.

Branch pushes at the dev's request (2026-12-12): "Please try to commit and push. It won't let me push for some reason." The local main had been reset past f68ed2e, which was already on GitHub, so the branches had split. Claude explained, offered a force push with lease or a merge and undo, and on "I want the force push option." ran git push --force-with-lease=main:f68ed2e, replacing GitHub's main with the local one (2516e0f). A rejected push after a reset is the dev's divergence to resolve; explain it and get a go-ahead before any force push, each time.
