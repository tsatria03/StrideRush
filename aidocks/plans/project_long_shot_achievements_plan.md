---
name: project_long_shot_achievements_plan
description: COMPLETE (2026-12-01, 3.5's 7th entry, 1 section): retuning the slide, slide item and trampoline flight session achievements (Ice Skater, Speed Shopper, Trampoline Artist and their tiers) to reachable runs; Q&A log
metadata:
  type: project
---

# Long-shot achievements plan

From Claude's 3.5 suggestions ([[project_suggestions]]), liked by the dev 2026-12-01, no todo entry; left as long shots by the 2.1 audit ([[project_achievement_hints_plan]]). Started with 3.5 at 6 of 10.

## Facts (achievements.ini, tuning.nvgt, spawner.nvgt)

- Session trios today: slides_ridden Triple Glide 3, Slick Run 5, Ice Skater 10; slide_items_caught Scoop 5, Grab and Glide 10, Speed Shopper 20; trampoline_flights Spring Step 3, Skyward 5, Trampoline Artist 10. Lifetime: slides 10/50/250 (Slippery Start, Smooth Operator, Slide Master), slide items 10/100/500 (Drive-By Collector, Sweeper, Treasure Glider), flights 10/50/250 (Bounce House, Frequent Flyer, Cloud Walker).
- Rates: slides and trampolines join at 300 ms (easy reaches it after about 3 min 20 s: 10 ms every 10 s from 500); each spawn is first a gold pack 1 in 4, then a slide 1 in slide_chance 6, then a trampoline 1 in trampoline_chance 6, each also passing survival_roll() (25 percent on easy down to 5 on chaos). About 1 slide in 32 spawns on easy, 1 in 160 on chaos; spawns every 2 to 5 s on easy (1 to 4 on chaos), so about a slide every 2 minutes on easy and every 7 on chaos. Trampolines a little rarer; only good pads (half) count as flights, and lane pads (three quarters) need you in their lane.
- Items on a slide: slide_update() catches your lane's items (every lane with the master helper deluxe); a ride is 2 to 4 s at half the step time, so it covers about 1 to 2 spawns, and about 4 spawns in 10 are lane items, so roughly half an item a slide, more when you steer for them. Glides never count (slide_caught()).
- Estimates, not measured: today's tops take about 22 minutes on easy (Ice Skater), 45 (Trampoline Artist), and over an hour (Speed Shopper; first told to the dev as hours, corrected once the item rate was worked out).

## Q&A log

Q1 (Claude, 2026-12-01). Retune the thresholds, let hand glider rides count toward the slide achievements, or only reword the hints. Recommended: retune.
A1 (dev): "retune them."

Q2 (Claude, 2026-12-01). The session trios: slides 2, 3, 5 (Ice Skater about 13 minutes on easy); flights 2, 3, 5 (Trampoline Artist about 26); slide items 2, 4, 8 (Speed Shopper about 30, less when you steer for items). Each description uses %threshold%, so they follow; any hint naming a number gets checked. Recommended: as listed.
A2 (dev): "agreed." Slides 2/3/5, flights 2/3/5, slide items 2/4/8; the three hints naming ten, twenty and ten reworded; ids (slides_run_10 and so on) kept, as they're the save keys. Then: "look at this one next", the lifetime 250s and 500.

Q3 (Claude, 2026-12-01). The lifetime trios, against the rest: an obstacle type comes about 0.8 times a minute on easy (one of about 16 picks), so the usual 500 tops (Air Superiority, Master Builder, Sequence Master) are about 10 hours of play. Slides 10/50/250 come to about 20 minutes, 1.6 and 8 hours, in line, so unchanged. Flights 10/50/250 to about 45 minutes, 3.8 and 19 hours; slide items 10/100/500 to about 37 minutes, 6 and 31 hours, both 2 to 3 times the rest. Recommended: flights 10, 25, 100 (Cloud Walker about 7.5 hours) and slide items 10, 50, 200 (Treasure Glider about 12); hints checked for numbers.
A3 (dev): "agreed". Flights 10/25/100, slide items 10/50/200, slides unchanged.

## Section (PLAN SETTLED 2026-12-01)

1. achievements.ini only, 3.5's 7th entry. Thresholds: slides_run_3/5/10 to 2/3/5, trampolines_run_3/5/10 to 2/3/5, slide_items_run_5/10/20 to 2/4/8, trampolines_50/250 to 25/100, slide_items_100/500 to 50/200; ids kept (the save keys). Hints: slides_run_10 "Five slides in one run takes a long run. Use each one to rest your hands."; slide_items_run_20 "Eight in one run means catching something on most slides. Keep moving."; trampolines_run_10 "Five flights in one run takes a long run and a good ear for which trampolines are worth it." A lifetime total already past a new threshold earns it at the next check in an endless run. Language: template.lng regenerated (hints and descriptions come from the ini), english.lng synced. Changelog: "Made the achievements for slides, items caught on slides and trampoline flights in one run easier to earn, along with the bigger ones for items caught on slides and trampoline flights over all your runs, since slides and trampolines come far less often than when they were added." No test steps (a data change); the dev checks the achievements menu.

## Build log

Section 1 BUILT (2026-12-01, on 4c245eb, the dev committing plan and section together): 13 thresholds and 3 hints in achievements.ini, 3.5's 7th entry; language synced (3 hints swapped). No test steps (a data change). PLAN COMPLETE (2026-12-01).
