---
name: feedback_commit_messages_from_changelog
description: before suggesting a commit message, read git log and match the dev's shape: no changelog entry in the commit, "Major/Minor <area> enhancements." and no description; one entry, the entry as the summary; several, "Major dock enhancements." with the entries as the description
metadata:
  type: feedback
---

The dev writes commit messages two ways. A feature's main commit uses its changelog entry word for word (for example 62a3ad0, d956876, b7b571c, ca6f256 and 77ad9ed). Other commits use a general message like "Major game enhancements." or "Major dock enhancements.". On 2026-11-03 the dev noticed they had forgotten the changelog descriptions on several commits. The 1.1 surfaces, crouch cooldown, walls, force field countdown, real doors and fake doors entries never got their own commit message.

The dev's fix (45573ec, 2026-11-03): a general subject line ("Major dock/game enhancements.") with every missed changelog entry in the commit BODY, newest first, one per line. That covered the seven 1.1 entries since 77ad9ed. A commit with several entries can follow that shape.

**Why:** the git log doubles as a readable history of what shipped. It's easy to forget the descriptive message when several features land between commits.

**How to apply:** when flagging a commit point that includes a new or changed changelog entry, quote the entry and suggest it as the commit message. If more than one entry lands, suggest the 45573ec shape: a general subject with the entries in the body. Never commit yourself ([[feedback_check_git_log_for_commits]]). Don't suggest rewriting old commits to add messages unless the dev asks; it needs a history rewrite, and a force push if they're already pushed. Related: [[feedback_changelog_rules]].

Split commits when code changed during testing (dev, 2026-11-29, the timed balance and the insect clap: "split the commits again since you changed the code durring the test. Say major insect enhancements for example."): first the code alone as "Major <feature> enhancements." with a short body of what it does now, then the docks and memory with the changelog entry as the message. When Claude is asked to commit, both get the Co-Authored-By line. The dev decides (2026-11-29): "If I find a bug, then I'll let you know to split the commit after it passes." So don't offer a split by default; split when the dev asks, which follows a bug found in testing. For a plan with more than 2 sections (dev, 2026-11-29, the ledge lanes plan: "because this plan has more than 2 sections, I'll commit section 1 along with thecode changes."), each section's code and its plan update go in one commit, even when the code changed in testing.

NEVER "MEMORY" IN A COMMIT MESSAGE (dev, 2026-12-01, after Claude committed aidocks changes as "Minor memory enhancements.": "This was supposed to say docks, not memmory. I never mention any claude memmories."): commits of aidocks/ files (and the player docks) say "dock", such as "Minor dock enhancements." or "Major dock enhancements."; the word memory, or Claude's memories, never appears in a commit message. Claude reworded that unpushed commit to "Minor dock enhancements." (ffbd1e0).

When one commit covers several changelog entries (dev, 2026-11-12, the practice guidance plan's four), the dev puts the entries in the commit description, under a short subject line. Suggest that shape for multi-entry commits.

READ THE LOG FIRST (dev, 2026-12-11: "When you suggest commits, look at how I've made commits in the passed in git."): before suggesting a commit message, run git log with bodies and match the dev's recent shape, not the changelog entry alone. At 2026-12-11 the shape was a summary of "Major" or "Minor", then the area changed, then "enhancements.", such as "Major free run enhancements." (a3a5dda), "Major build/game enhancements." (bcee631, two areas joined by a slash), "Major settings menu enhancements.", "Major translation enhancements." or "Minor dock enhancements." for aidocks and docks alone. Major for a feature or a section's build, Minor for small fixes and log updates. Before the suggestion, Claude had been offering the bare changelog entry as the whole message for the free run memory plan's sections.

DESCRIPTIONS ONLY FOR SEVERAL ENTRIES (dev, 2026-12-11: "For commit descriptions, I never put one unless the change log has multiple entries. Look at a commit that has an entry as the commit, and one that has it in the description."). Checked against the log, the entry follows changelog.txt itself:
- The commit adds no changelog entry (a code section before its docks section, as a3a5dda): "Major/Minor <area> enhancements." and no description.
- The commit adds one entry (aea74b7, 57456eb, c67b8eb, each touching changelog.txt): that entry word for word as the summary, no description.
- The commit adds two or more (063f3e4, 6c9c62a): "Major dock enhancements." as the summary and the entries in the description, newest first, one per line.
The area names the part of the game as it stands now (dev, 2026-12-11, committing Section 3 of [[project_free_run_memory_plan]] as "Major data menu enhancements." (bd8dd2f) in place of Claude's "Major data management enhancements.": "I changed it up since the data menu is fully built."), not an older commit's name for it.
So in a plan whose changelog entries land in the last, docks-only section, every code section's commit is a plain "Major <area> enhancements." with no description.
