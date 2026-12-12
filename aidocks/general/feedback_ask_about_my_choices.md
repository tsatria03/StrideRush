---
name: feedback_ask_about_my_choices
description: when Claude makes a design choice on its own while building, it ends the report with a yes or no question asking whether the dev wants to change it, and never takes silence as agreement, always giving its recommendation with the question (dev, 2026-12-11)
metadata:
  type: feedback
---

The dev, 2026-12-11: "Next time, if you make a choice for me, please ask yes or no if I want to change it."

**Why:** in the minigame achievements build ([[project_mini_totals_achievements_plan]], Section 2), Claude decided a game's plain win achievement counts a hardcore win too, mentioned it as "tell me if you'd rather...", and then, when the dev's reply ("The game still runs, so passed.") didn't mention it, logged it as accepted with "you didn't raise the point". The dev hadn't seen it as a question, so had to ask what Claude meant.

**How to apply:** any choice Claude makes that the plan didn't settle (a default, a counting rule, a wording) gets its own closing yes or no question, such as "Do you want to change it?", one at a time ([[feedback_ask_one_question_at_a_time]]). Until the dev answers, it isn't settled: don't record it as agreed, and don't read a pass of the section's tests ([[feedback_test_steps_one_at_a_time]]) as an answer to it.

WITH A RECOMMENDATION (dev, 2026-12-11: "From now on, if you make an unsettled choice, show recommendations so I don't have to ask."): the closing question comes with Claude's recommendation and its reasons already given, and the other choice named, so the dev never has to ask "what do you recommend". It came after Section 1b of [[project_free_run_memory_plan]], where the shield question went out bare and the dev had to ask for one.

EXCEPT CHANGELOG WORDING (dev, 2026-12-12, after Claude asked about a changelog entry it had worded with a "I recommend it because..." paragraph: "That works. For change logs, no need to show recommendations."): a proposed changelog entry is shown and asked about plainly, "Is it okay?", with no recommendation or reasons.

ORDER WITH TESTS (dev, 2026-12-11: "Also, always show test previews after I answer questions like this."): when a build report has a choice question, it ends on that question alone; the test preview and the ready question come in the next message, after the dev answers it.
