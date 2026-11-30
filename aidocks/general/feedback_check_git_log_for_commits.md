---
name: feedback_check_git_log_for_commits
description: The dev commits their own work between turns; ALWAYS check the latest commit before starting each section; check git log/status before assuming commit state; don't commit unless asked
metadata:
  type: feedback
---

The dev commits their own work between turns. Before assuming or asking about commit state, check git log and git status. Never commit or push unless asked.

**Why:** guessing commit state leads to wrong advice and redundant questions. Carried over from SimpleFighter and ToyMania.

Dev rule (2026-11-01): always check the latest commit (git log -1 plus git status) before starting each plan section, and say what it is. The dev commits between sections, and the new section must build on what actually landed.

Dev rule (2026-11-28): "When I send you a coding related message, please make sure to refresh your commit checks." Run git log and git status at the start of every coding message, not only before plan sections, and base the "Changes in git" count on that fresh check, never on the count from the last turn.

When the dev does ask Claude to commit (2026-11-19: splitting the main and game reorg into 4 commits), use their "Major ... enhancements." style title (or the changelog entry for a feature), a short body saying what moved or changed, and end with the Co-Authored-By line for Claude; the dev approved it ("The co-author line is fine since you made the commits"). Stage by folder with git add -A so moves record as renames, and don't push unless asked.

SPLITTING (dev, 2026-11-30): "Because your commit memmory rules are super inconsistent, from now on, I'll tell you when I'll need commits to be split." Claude had been offering or making its own splits (memory in a commit of its own, keys apart, code apart from docks), which kept changing. Now: never split on Claude's own initiative and never propose a split plan; when asked to commit, make one commit of everything, unless the dev says to split it and how. When the dev commits, don't suggest which files go where unless asked.

**How to apply:** the repo was created 2026-11-01 (branch main, remote tsatria03/StrideRush; see [[project_runner_overview]]). Related: [[feedback_stage_commits_before_big_changes]].
