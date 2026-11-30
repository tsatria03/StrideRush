---
name: project_action_grace_plan
description: COMPLETE (2026-11-30, 3.3's 1st entry, with the arrow feet as its 2nd): with rhythmic steps, lane changes, hands, weapon hits and item use give the start grace, renewable for real actions, once per step for free ones; Q&A log
metadata:
  type: project
---

# Action grace plan

After 3.2 ([[project_manual_step_mode_plan]]), the dev: "I found several major downsides to this new sub mode. 1. It's now extremely hard to collect items while switching lanes, then stepping at the same time. 2. It's also super hard to open the door as well. I wonder if I have to constently move without stopping?"

## Facts

- As built, a beat and a half with no step (rhythm_miss_percent 150) starts the scuff, then the drag holds you in place; switching lanes, a hand or a weapon all pull you off the beat.
- A fresh start (clear_rhythm_pace(): no foot, no pace) gives rhythm_start_beats (4) before a missed beat counts, with either foot first; jumps, crouches and other pauses already end that way.
- In step, the belt carries you whether or not you step; only the drag holds you. So any grace that could be renewed for nothing would let you ride the belt without stepping, the auto-stepping the dev ruled out in 3.2.

## Q&A log

Q1. Give a useful action the fresh-start grace: a lane change that moves you, a hand that picks up, opens, unlocks, switches off, grabs or scares; a free action's grace not renewed until you step; or lengthen the missed beat for everyone (1.5 to 3 beats)?
Dev: "I wonder if this also effects firing/switching weapons as well?" Claude: yes; proposed two kinds. Real actions, renewing each time since they end on their own: a hand that picks up an item, opens or unlocks a door, switches off a force field, grabs a ladder or scares an animal; a weapon hit that lands (a wall, a door, a vehicle, an aircraft, an insect, a pack); an item from the inventory used up. Free actions, one grace until a step: a lane change that moves you, a swing or shot that hits nothing, drawing a weapon, reloading, moving through the inventory. Jumping and crouching already pause stepping.
Dev: "Before we go any further, I still did not make a 3.2 release yet, so I need to do that first." (A private draft followed, [[project_publish_3_2_after_3_3]].)
A1 (dev): "for the action grace thing, commit the previous changes first, then you can build it for 3.3."

## Built (2026-11-30)

- steps.nvgt: rhythm_action(bool renewable) calls clear_rhythm_pace() only while you're in step (not slipping, dragged, tripped or paused); a free one sets rhythm_grace_spent, cleared by any step press (take_rhythm_step()) and by reset_rhythm().
- Renewable: forcefield.nvgt's hand_check() (a ladder grab, opening a floor breaker's corridor, open_door() or any pick_up_*(), a force field switch) and empty_hand_sound()'s clap when scare_animal() returns true (a clap that provokes an insect gives none); weapons.nvgt's swing_check() on a landed hit that isn't strike_ricochet, fire_weapon()'s instant insect and aircraft hits; bullet.nvgt when bullet_hits(); inventory.nvgt when use_item() lowers inventory_total().
- Free: move_lane() on a real move (a bump at the edge gives none), draw_weapon() of another weapon, start_swing(), each shot fired, start_reload(), the inventory previous and next keys (now read once a frame), and a use that used nothing up.
- Test 1 passed (an ammo pack in another lane: stop, switch, grab, step on with either foot, no scuff).
- The dev then: "Also update the game docks. I decided that left and right arrows was the best keys to walk. I modified keyboard.ini": lane_left=Z,Q, lane_right=C,E, foot_left=LEFT, foot_right=RIGHT. Docks: keyboard_and_joystick.txt (Z or Q, C or E for lanes; the arrows as feet), movement.txt and the readme's lane lines, rhythmic_steps.txt (the arrows as feet, and a paragraph on the action grace). build/version.txt 3.3; changelog "New in 3.3." with the grace entry (1 of 10) and the arrows entry (2 of 10) on top. The 3.2 entries naming Z and C as feet stay, as 3.2 shipped them.
- Tests 2 to 4 passed (2026-11-30): a key and a real door taken without a scuff; a fake wall broken with hits that kept renewing the grace; lane switching and air swings giving one grace, then the scuff, and a step earning the next. All 4 passed. COMPLETE.
