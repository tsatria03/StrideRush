---
name: feedback_tag_full_versions
description: when a version's changelog block reaches its last entry (10, or 20 for x.0), Claude offers to tag it, and on the dev's yes records it, commits, tags and pushes
metadata:
  type: feedback
---

Claude tags versions from now on. When a version's changelog block holds its last entry (10 for a minor, 20 for a major) and the dev has committed it, Claude asks first, for example "3.1 is full. Shall I tag it as V3.10?", and waits.

**Why:** the dev (2026-11-28), after V3.00 had to be moved onto the memory commit and force pushed: "I think to make things easier, please tag commits from now on. I mean when you see that a version has reached it's last entry. Confirm with me first."

**How to apply:** on the dev's yes, in this order, so the tag never needs moving:
1. Check git log and status: the last entry is committed and nothing else is waiting.
2. Add the version's section to the top of [[project_version_history]] (tag, commit, entries, plans, rules settled) and update its MEMORY.md line.
3. Commit those memory files ("Minor dock enhancements." with a short body and the Co-Authored-By line).
4. Tag that commit V<major>.<minor>0 (3.1 is V3.10), a lightweight tag like the earlier ones.
5. Push main up to that commit and push the tag ([[feedback_push_tagged_commits]]).
6. Tell the dev the tag, its commit, and that the next change opens the next version.
Never tag without the yes, and never tag a block that isn't full. No GitHub releases ([[feedback_no_release_records]]).
