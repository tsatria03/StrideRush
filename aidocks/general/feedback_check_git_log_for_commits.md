---
name: feedback_check_git_log_for_commits
description: The dev commits their own work between turns; in the mini runs build (2026-12-09) Claude holds commits until the last code section is tested, then splits and commits them; ALWAYS check the latest commit before starting each section; check git log/status before assuming commit state; don't commit unless asked, except more than 10 changed files, which Claude splits and commits itself (2026-12-06)
metadata:
  type: feedback
---

The dev commits their own work between turns. Before assuming or asking about commit state, check git log and git status. Never commit or push unless asked.

**Why:** guessing commit state leads to wrong advice and redundant questions. Carried over from SimpleFighter and ToyMania.

Dev rule (2026-11-01): always check the latest commit (git log -1 plus git status) before starting each plan section, and say what it is. The dev commits between sections, and the new section must build on what actually landed.

Dev rule (2026-11-28): "When I send you a coding related message, please make sure to refresh your commit checks." Run git log and git status at the start of every coding message, not only before plan sections, and base the "Changes in git" count on that fresh check, never on the count from the last turn.

When the dev does ask Claude to commit (2026-11-19: splitting the main and game reorg into 4 commits), use their "Major ... enhancements." style title (or the changelog entry for a feature), a short body saying what moved or changed, and end with the Co-Authored-By line for Claude; the dev approved it ("The co-author line is fine since you made the commits"). Stage by folder with git add -A so moves record as renames, and don't push unless asked.

SPLITTING (dev, 2026-11-30): "Because your commit memmory rules are super inconsistent, from now on, I'll tell you when I'll need commits to be split." Claude had been offering or making its own splits (memory in a commit of its own, keys apart, code apart from docks), which kept changing. Now: never split on Claude's own initiative and never propose a split plan; when asked to commit, make one commit of everything, unless the dev says to split it and how. When the dev commits, don't suggest which files go where unless asked.

MORE THAN 10 FILES (dev, 2026-12-06): "Please split commits from now on if it reaches grater than 10." When git shows more than 10 changed files at a commit point, Claude splits and commits them itself without being asked, by kind as the dev has been asking: sounds "Major sound enhancements.", code with its data "Major game enhancements.", aidocks and docks "Minor dock enhancements." (or "Major" for big ones), .gitignore "Updated the gitignore file.", the changelog with its entry text as the message; each with the Co-Authored-By line; never pushed. At 10 files or fewer, the dev commits, as before.
WARN FIRST (dev, 2026-12-07, after Claude split and committed 14 files in the same turn it finished the docks: "next time, please warn me if you are going to commit changes because I saw 0 working changes thinking I messed up something."): never commit in the same turn as the work. End the turn saying how many files changed, that it's over 10, and the commits it will make (each message and what goes in it), then commit only after the dev's next message says to go ahead.
COMMIT EACH SECTION (dev, 2026-12-07, after asking twice for a passed section to be split out of the next one's changes: "Next time, please tell me to commit each section. That way I don't have to ask you to split every time. Unless it's 10 changes or more of course. In that case you need my permition"): once a section's tests pass, tell the dev plainly to commit it now, before building anything else, listing the files; don't start the next section, or build a follow-up suggestion, while a passed section sits uncommitted, but ask them to commit first. More than 10 files is still Claude's split, with the dev's permission first.

**How to apply:** the repo was created 2026-11-01 (branch main, remote tsatria03/StrideRush; see [[project_runner_overview]]). Related: [[feedback_stage_commits_before_big_changes]].
HOLD COMMITS UNTIL THE CODE SECTIONS ARE DONE (dev, 2026-12-09, starting the mini runs build: "split the commits after every section is complete and tested by me.", then, after Claude committed Section 1 alone: "Please undo those commits. I wanted you to save the commits untill section 4 was done and tested."): Claude soft-reset its two unpushed commits. In a multi-section build the dev asks this for, changes pile up uncommitted through the code sections; only once the last code section (here Section 4) is done and tested does Claude split everything by kind and commit it itself. Never pushed.
PER GAME (dev, 2026-12-09, settling Steel Barrage): "For this game, yes, but for the third game, I can commit each section since I'm asooming it will only be 2 sections right? Let me know if that changes." So Steel Barrage (4.6) keeps the hold-and-split; from the next minigame on, the dev commits each section as usual. If a game's plan needs more than 2 sections, say so when proposing it.
