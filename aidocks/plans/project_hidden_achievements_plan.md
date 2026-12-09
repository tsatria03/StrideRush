---
name: project_hidden_achievements_plan
description: COMPLETE (2026-12-08, 4.4's 1st entry, 3 sections): a hidden field in achievements.ini that keeps an achievement out of the achievements menu until you unlock it, modeled on CookieCraze's hidden flag; Q&A log
metadata:
  type: project
---

# Hidden achievements plan

The todo item: "Add a way to hide an achievement from the achievements menu until you unlock it, set for each one in the achievements file." Added during [[project_hide_locked_items_plan]] (A2), held for 4.4 (dev, 2026-12-08: "We can do hidden achievements in another version."). The dev (2026-12-08): "For 4.4, we can plan the hidden achievement lock."

## The reference (CookieCraze, read only, never named in code)

- Each achievement has a hidden field, documented as required, "Set to true to completely hide this achievement from the achievements menu and achievement statistics screen until it is unlocked. Set to false to show it as locked with a hint available, which is the default behavior.", recommended for achievements tied to content locked behind a rank.
- Hidden and not yet unlocked: left out of the category menu's list, out of its "x of y unlocked" total (count_category_by_name()), out of the achievement statistics list and out of its "x of y complete" total (visibleTotal). Once unlocked it appears in both like any other.
- The game's show locked items setting never touches achievements.

## Stride Rush today

- achievements.nvgt: load_achievements() reads each [section] of sdr/data/config/game/achievements.ini (225 of them): stat, threshold, scope, name, description, hint; a broken entry is skipped.
- achievements_menu.nvgt: the menu ("Achievements menu. x of 225 unlocked in total."), session and lifetime lists (earned by name, the rest "<name>, locked", enter giving the description or "This achievement is locked." and its hint), counts from earned_count() and count_in_group(); achievement_stat_lines() (achievement statistics, first in the statistics menu: "achievements unlocked, x of y", then each "complete" or "incomplete" with its progress).
- The language template reads every achievement's name, description and hint from the file.

## Q&A log

Q1 (Claude, 2026-12-08): do hidden achievements count in the totals before they're earned? Keep counting them (recommended, as show locked items keeps its counts), or leave them out until earned, as CookieCraze does? A1 (dev): "Keep counting them. As for the flag, I'm not sure where it should go. I do not want it going after the hint or description." So the totals (the menu's, each list's and achievement statistics') count every achievement; only the lists leave hidden unearned ones out.
Q2 (Claude): where the field goes: after scope, before name (the behaviour fields, then the text), written hidden=false in all 225 so whoever edits the file sees it; the code reads a missing field as false. The dev asked where CookieCraze puts it: one colon-separated line per achievement, category:id:stat:threshold:silent:hidden:name:description:hint, so its flags also sit after the behaviour fields and before the text (required there, since its fields go by position). A2 (dev): "yes. As for witch achievements to hide, we can talk about that after."
Q3 (Claude): leave hidden unearned ones out of achievement statistics too (recommended, as CookieCraze; otherwise the statistics show the name and what it needs), or only the menu? A3 (dev): "agreed". So achievement_stat_lines() skips them as the lists do; its "achievements unlocked, x of 225" line keeps counting them.
Q4 (Claude): which to hide: the 22 tied to modes that open later (scopes timed 5, rhythm 7, rhythm_total 5, hardcore 5; recommended), only hardcore, or more? The dev: "I'd say 22, but that seems extremely small." Claude checked: every obstacle and item joins an easy run by its top speed, so none is locked the way modes are; offered mishaps (about 50, earned by getting things wrong: every caught_ stat, ladder_falls, ladders_broken, wrench_slips, lives_lost, damage_taken, aircraft_shots_taken, vehicle_shots_taken, worn_bounces) as secret achievements, or higher tiers of each family (about 130, but a hidden next tier is never seen as a goal). Recommended the 22 plus the mishaps. A4 (dev): "I'd say 22 plus the 50". So hidden=true on every timed, rhythm, rhythm_total and hardcore scope achievement (22) and every one whose stat starts caught_ or is one of the eight mishap stats above (50): 72 of 225.

## Sections

1. The field in code: load_achievements() (achievements.nvgt) reads hidden (missing is false); the achievements menu's session and lifetime lists and achievement_stat_lines() (achievements_menu.nvgt) skip a hidden achievement not yet earned; every count unchanged. Tested with one achievement set hidden by hand.
2. The data: hidden after scope in all 225 sections of achievements.ini, true on the 72, false on the rest.
3. Docks: the entry opening "New in 4.4.", build/version.txt to 4.4, achievements.txt, the todo item moved to finished (the todo list's unfinished section then takes its placeholder line).
A5 (dev): "Yes. How many changes do you recommend?" Claude: one entry. Q6: "Added hidden achievements, which stay out of the achievements menu and achievement statistics until you earn them while still counting in your totals, starting with the ones for modes you haven't reached and for your mishaps, set for each one in the achievements file." A6 (dev): "that sounds good". PLAN SETTLED (2026-12-08). Section 3 uses it unchanged.

Section 1 BUILT (2026-12-08): achievements.nvgt: achievement.hidden, read with get_bool(a.id, "hidden", false); achievements_menu.nvgt: achievement_secret() (hidden and not earned) skipped in achievement_list() and achievement_stat_lines(); the list's intro now counts count_in_group(scope), not what's shown, so hidden ones still count. At the dev's word ("After dooing section 1. update version.txt."), build/version.txt is 4.4 now, ahead of Section 3's entry.
Test value (Section 2 rewrites it): hidden=true on [hardcore_chaos_200] (Chaos Survivor, a hardcore achievement, listed with the session ones).
Test 1 (fresh save: Chaos Survivor missing from the session list and achievement statistics, every count still of 225 and the whole group): PASSED. Test value 2: hidden=true on [picking_up_pace] (Picking Up the Pace, top speed 3 steps a second in one run), to see a hidden one appear once earned.
Test 2 (Picking Up the Pace hidden, then earned in an easy run: announced as usual, then listed by name and complete in achievement statistics): PASSED. SECTION 1 COMPLETE (2026-12-08). The two test values stay until Section 2 rewrites the file; Picking Up the Pace isn't one of the 72, so it goes back to false there.
The dev asked how CookieCraze shows achievements in play (categories with counts, earned first, totals leaving hidden out, an all-hidden category vanishing, last place remembered, statistics with numbers), then what leaving hidden ones out of the totals would do: a fresh save would read 0 of 153, growing as secrets are earned, and could read 153 of 153 with secrets left. Claude recommended keeping them counted. The dev: "Yes." (A1 stands.)

Section 2 BUILT (2026-12-08): achievements.ini: hidden after scope in all 225 sections (every one now stat, threshold, scope, hidden, name, description, hint), true on 72 (22 mode, 50 mishap), false on 153; checked by script against the rule.
Test 1 (the menu of 225; session of 65 with 48 listed, no timed, rhythmic or hardcore ones; lifetime of 160 with 105 listed, no mishaps or rhythmic totals): PASSED.
Test value (to undo): Pricked (caught_spikes) threshold 1, shipped 10.
Test 2 (Pricked hidden, then earned by one spike hit in an endless run: announced, then listed by name and complete, the lifetime intro still of 160): PASSED. SECTION 2 COMPLETE (2026-12-08). Pricked's threshold back to 10.

Section 3 BUILT (2026-12-08): changelog "New in 4.4." with the agreed entry (1 of 10; build/version.txt already 4.4 from Section 1); achievements.txt gains a Hidden achievements part (out of the menu and statistics until earned, still counted, set in achievements.ini with hidden true or false; no achievement named) and statistics "each one you can see"; the todo item moved to finished and the unfinished section takes its placeholder line. PLAN COMPLETE.
