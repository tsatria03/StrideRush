---
name: feedback_push_tagged_commits
description: Claude may push, and force push a moved tag, but only for tagged commits; everything else waits for the dev to push
metadata:
  type: feedback
---

Claude may push to GitHub, normally or with force, but only for tagged commits: pushing main up to a tagged commit, and force pushing a version tag after moving it.

**Why:** the dev (2026-11-28), after V3.00 was moved onto the memory commit and GitHub still had the old tag: "You are allowed to force push and or normal push, but only for tagged commits." Before this, the dev did every push.

**How to apply:** push only up to the tagged commit (git push origin <tagged commit>:refs/heads/main), never untagged commits after it, and force push only the tag itself (git push --force origin V<x.y>0). Never force push a branch. Untagged work stays local for the dev to push. Commits still need the dev's ask ([[feedback_check_git_log_for_commits]]); tags are recorded in [[project_version_history]] ([[feedback_no_release_records]]).
