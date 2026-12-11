---
name: project_saved_gold_plan
description: COMPLETE (2026-12-10, 4.9's 4th entry, 2 sections): hearing your saved gold outside a normal run, Y in a minigame giving your total too and a gold line in lifetime statistics' General tab; Q&A log
metadata:
  type: project
---

# Saved gold plan

Status: COMPLETE (2026-12-10), 4.9 at 4 of 10.

The dev: "What's the best way to display saved gold? People do not like the fact that you need to go in a non minigame run to find the total gold." Today Y (speak_coins(), goldpack.nvgt) says "You have N gold coins available to spend." in other runs and only "You've earned N gold coins in this minigame." in a mini run; nothing in the menus gives the balance. mini_pay() adds each payout to player_coins as it comes, so the total is live mid-game.

Claude offered: Y in a minigame says both; a gold line in lifetime statistics; a count in the minigame menu's intro; a separate key. A1 (dev): "I think I like 1 and 2". The dev asked where 2 would go: the General tab first (where lifetime statistics opens) or the Items tab beside the earned and spent totals. A2 (dev): "I like the general tab. I'm guessing the gold will go after it says the last xxx". So: General's third line, after last played date and last played time, "gold coins, N" (no "total", a balance, like top speed); copy and export carry it too.

## Q&A log (continued)

Q3 (Claude): Y in a minigame: "You've earned 1,200 gold coins in this minigame, and you have 15,000 in all."; one entry, 4.9's 4th: "Made it so Y in a minigame now tells you all of your gold coins too, and lifetime statistics shows them in its general tab, so you can find them without starting another run." (recommended).
A3 (dev): "That's perfect. We can do 2 sections. 1 for code, and 1 for docks." PLAN SETTLED (2026-12-10).

## Section 1: code

goldpack.nvgt's speak_coins(): in a mini run, "You've earned N gold coins in this minigame, and you have M in all." (M is player_coins, which already holds the game's payouts); stats_menu.nvgt's lifetime_general_lines(): "gold coins, N" third, after last played date and time; the language template refreshed.

## Section 2: docks

The entry, 4.9's 4th; mini_runs.txt (what Y says), statistics.txt (the General tab's gold line), and any document quoting Y's minigame line.
SECTION 1 BUILT (2026-12-10): speak_coins() in a mini run adds ", and you have M in all" (thousands_text(player_coins)); lifetime_general_lines() gains "gold coins, N" third; language files refreshed.
The dev, testing: "please change this to say saved, not in all." Y in a minigame now ends ", and you have M saved."
The dev: "add, in total, after it says saved". Now ", and you have M saved in total."
Section 1 test: Y in a minigame and the General tab's gold line, PASSED. SECTION 1 COMPLETE.
SECTION 2 BUILT (2026-12-10): the entry, 4.9's 4th; mini_runs.txt quotes Y's new line; keyboard_and_joystick.txt's Y line; statistics.txt's General tab lists the saved gold. PLAN COMPLETE once the dev commits.
