---
name: feedback_describe_dont_show_code
description: For a multi-section build, present all section plans up front (classes/functions + prose), then code each section on go-ahead without re-presenting it; never paste code into chat
metadata:
  type: feedback
---

When a feature takes several sections, give the whole plan in one message: how many sections, and for each one the classes and functions it adds with a one-line explanation. Don't show the actual code. Then build one section per go-ahead, without recapping its plan.

Docks are always their own last section, even for a one-section code change (dev, 2026-11-28: "docks is always the last section"). So the smallest plan is two sections: code, then docks with the changelog entry.

Exception for small fixes (dev, 2026-11-28, twice: "This fixed seems small" for the console focus, and "add the docks now since the code was small" for the spike loops): when the code change is a few lines and its test has passed, offer to add the docks straight away in the same turn, so code and docks can go in one commit.

**Why:** the dev reviews the real files after each section. Code pasted into chat is redundant and clutters the screen-reader read-through. Carried over from SimpleFighter.

**How to apply:** save the plan in aidocks/plans/ ([[feedback_memory_folder_layout]]). Each section still waits for a go-ahead ([[feedback_confirm_before_implementing]]) and ends with [[feedback_list_modified_files]].
