---
name: feedback_test_steps_one_at_a_time
description: Never put tests in a build summary; ask if the dev is ready for the test steps first, then give ONE step per message with what they should hear, and ask whether it passed before the next
metadata:
  type: feedback
---

After a section is built, walk the dev through testing it one step at a time. Each message gives a single test: what to do, and what they should hear if it works. Then ask whether it passed, and wait. Give the next test only after the answer.

**Why:** the dev asked for this on 2026-11-01 after getting an 11-step Section 1 checklist in one message. They test by screen reader while the game is running, and a long list is hard to follow between the game and the chat. Their CookieCraze project has the same rule.

Never put a test step in a build summary (dev, 2026-11-02). Not even a one-line description of the test beside "Are you ready?": the dev tests straight from whatever the summary shows and then reports it passed (2026-12-01, 3.5's trip lock: "it passed since you already showed it in the message."). If a step slips into a summary anyway, take their pass as the result. End the summary by asking whether they're ready for the test steps, and give Test 1 only after they say yes. The dev was handed a test inside the summary for the spike and mine countdowns and asked for this.

**How to apply:**
- A build or fix turn ends with the summary, "Files changed:", the relaunch note, then "Are you ready for the test steps?" No test steps in that turn. Say how many tests there are in that question, such as "There are 4. Are you ready for the test steps?" (dev, 2026-11-29: "Please tell me how many test steps there are from now on").
- Number the steps ("Test 3 of 11") so progress is clear.
- If a test fails, stop and fix it before moving on ([[feedback_verify_code_while_fixing]]).
- Record results in the build plan as the section's test outcome. Related: [[feedback_ask_one_question_at_a_time]], [[project_first_build_plan]].

Keep each test small (dev, 2026-11-03: "please split this test into parts. This seems like a lot"): one scenario per test, a few steps at most. A test that checks several behaviors (such as each of U's refusals) is split into parts like 4a, 4b, 4c, each asked "Did it pass?" on its own.

No test steps for sections that aren't gameplay (dev, 2026-11-03, for the menus plan's Section 1: "I do not want testing steps. It's not game play related."). Menus, docs and similar sections end with the build summary and the relaunch note; the dev checks them on their own. Gameplay sections still get the one-at-a-time test steps. Related: [[project_menus_plan]].

NUMBERED (dev, 2026-11-06: "when you show your tests. Tell me me how many. Like test x of x."): every test step is headed with its place and the section's total, such as "Test 3 of 3: ...", so the dev knows how many are left.

AN EXPLICIT RESULT IS REQUIRED (dev, 2026-11-15, after Claude took a commit and "ready for section 5" as a pass: "Next time, please make it so I'm required to tell you weather a test passed. example. passed/failed/yes/no. If I say failed/no, I'm required to explain what happened."): never assume a test passed. Accept passed or yes as a pass, failed or no as a fail. If the dev replies with anything else (a commit, a go-ahead, a new request), handle it, then ask for the test result before recording it or moving to the next test or section, and record nothing as passed until they answer. On failed or no, ask what happened before fixing anything, if they haven't already said.
NO COMMITS WHILE A TEST IS PENDING (dev, 2026-12-01, after Claude split commits with the ladder rename's test still unanswered: "undo the commit did not say weather the test passed or not"): when the dev asks to commit or split commits while a test is open, ask for its result first and commit only after a pass. The three commits were undone (reset to the last pushed commit, every change kept).

USE THE DEBUG RUN (dev, 2026-11-08: "For tests in the future, please tell me to use the debug run feature, not any other run unless you want me to play the real game."): test steps start a debug run (play game, debug run, then the spawn, speed, footsteps and "end the run when out of lives?" debug options), naming the choices that set up the test, such as "nothing" for an empty belt, one obstacle type, or "real doors" and a speed. Ask for an endless or practice run only when the test is about that mode itself (difficulties, stats, achievements, session results, practice rules).

REPEATED (dev, 2026-11-18, starting the free run lanes tests: "when you show tests, make sure to say something like, test x of x"): open every test message with exactly "Test 1 of 5:" (not "Test step 1 of 5"), and keep it on every step.

EVIDENCE COUNTS AS A PASS (dev, 2026-11-23, softening the explicit result rule above: "Next time, if I show you enough evvedence of a test without saying it was passed, you can automaticly count it as passed when possible. If you aren't sure, you can still ask me."): when the dev pastes or describes results that clearly show everything the test checks, record it as passed, say so, and move on. If the evidence covers only part of the test or could mean something else, ask. A commit or a go-ahead alone still isn't evidence.

ONE PART PER MESSAGE (dev, 2026-11-23: "Please split tests into parts when possible." then "Please show one part at a time. You showed 3 parts again"): when a test has several actions, show one action and what to hear, then wait for the result before the next, labelled "Test 4b of 4".
ALWAYS, NOT JUST WHEN ASKED (dev, 2026-12-01, after Test 1 of section 5 came as one three-step test: "remember to always show test parts where possible. If they are big."): split any test with more than one thing to set up or listen for into parts from the start (setup and a first listen as part a, a speed change or second check as part b, and so on); never wait for the dev to ask "split it into parts". They had to ask three times in the autopilot plan's section 4 tests.

PREVIEW BEFORE THE QUESTION (dev, 2026-12-11: "Please remember to show a preview of what each test step will look like, and the expected resolts, if any, before you ask if I want them."): this replaces the old "no test in the summary" rule above. Before asking whether the dev is ready, give each test a one-line summary, numbered, such as "Test 1. Doors are heard from further away, their pitch clear before you reach them." then "Test 2. ..." (dev, 2026-12-11, after a fuller do/expect preview: "It's good, but not quite right. For test previews, do a quick summary for each test. so test 1. x. test2. x."); then ask. A yes still gets the full steps one at a time; anything else means they tested from the preview themselves.

TEST STEPS ARE OPTIONAL (dev, 2026-12-11: "From now on, if you ask me if I want testing steps, and I answer anything other than a yes, asoom that I launched the game and tested what ever that section shoed that needed tested. ... The testst steps should always be optional where possible. If a test ends up being manditory, then please let me know. In that case show it after you ask me if I'm ready."): after a build, still ask whether they're ready for the test steps; a yes gets them one at a time as above. Any other answer (a pass, "it worked", a commit, a go-ahead) means the dev launched the game and tested what the section changed themselves: record the section as passed and move on, without asking for a result. This replaces the explicit-result rule above for whole sections. A test that can't be skipped (something the dev wouldn't find by playing, such as a modes.ini value Claude must set, or a hidden edge case) is called mandatory in the ready question, with why, and still shown only after the dev says they're ready.

Docks never get test steps (dev, 2026-11-20: "recall that docks do not require test steps. I'll read those on my own time."). When a section only changes documents, list what changed and say it's ready to commit; don't ask the dev to read them as a test.
