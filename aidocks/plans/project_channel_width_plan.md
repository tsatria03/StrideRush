---
name: project_channel_width_plan
description: SETTLED (2026-12-11, for 5.0, 3 sections, 2 entries): a min and max channel width, the dev's take on defender's closed pan limit request, named width since HRTF places sounds by angle rather than pan; the measured pan of every lane sound; Q&A log
metadata:
  type: project
---

Status: SETTLED (2026-12-11), 3 sections (the last docks only), waiting for the dev to commit it. Nothing built yet.

Where it came from: defender's maximum pan limit request (forum post 28), skipped for lack of an answer ([[reference_forum_topic_feedback]]). The dev, 2026-12-11: "I did have an idea to address the pan limmit suggestion that was closed, but first, check and see how much the pan changes if I switch lanes." Then: "Please note this down, and start a min/max channel width plan. I called it width because hrtf can change things."

## How far sounds pan today (lane.nvgt, tuning.nvgt, decpool.nvgt)

The engine's pan runs from -100 (fully left) to 100 (fully right), 0 centred.

Plain stereo (HRTF off):
- A lane sound's x is its lane minus yours (lane_across()): 0, 1 or 2 lanes away. Every pool's pan_step is lane_pan_step (62.5, lane_pan_amount 50 times 1.25), and the engine pans x * pan_step / 125, so 50 per lane.
- Same lane 0, one lane over 50, two lanes over 100 (fully one ear). The same at any distance along the belt.
- Only edge lane to edge lane reaches fully hard: from the left lane, something in the right lane is at 100 with nothing in the left ear. From the middle, nothing passes 50. A lane change shifts every lane sound by 50.

HRTF on:
- Lane sounds sit at an angle instead (lane_across() spreads x with the distance along the belt by barrier_hrtf_spread, 1): about 45 degrees one lane over, about 63 two lanes over, kept at any distance. HRTF doesn't use pan, so the far ear always gets some of the sound; nothing is fully one-sided.

Your own sounds (belt_pan(), 50 per lane from the middle, played stationary with that pan):
- turn, at the lane moved into: -50 left, 0 middle, 50 right.
- bump, at the lane you tried to reach past an edge: -100 past the left edge, 100 past the right.
- Footsteps and landings stay centred.
- Collecting items (play_pickup_sound(), lane.nvgt): an item in your own lane plays its get sound stationary, centred, whichever hand took it, or the item helper, the master helper or the autopilot; one taken from another lane (only the master helper deluxe reaches other lanes) plays get in that lane, so 50 one lane over and 100 two lanes over in plain stereo. The give sound, the empty hand's woosh and the clap are all centred: which hand you press never changes the pan.

So a fully one-sided sound, the case a player deaf or hard of hearing in one ear misses, happens only in plain stereo: lane sounds two lanes away, and the edge bump.

## Q&A log

Q1: the dev has an idea for it; asked what it is. The dev asked first which hand played the collect sound (neither; noted above). Then: "My idea was to add 2 sliders. minimum channel width and maximum channel width, but I'm not sure weather A, hrtf re-defines those settings, therefore they'll need different names based on context, or B, witch tab each slider will be located in the settings menu. These settings will effect your bump/turn sounds, the item collect sounds for the master helper, and the obsticals that require you to switch lanes."

Q2 (what the two sliders mean, and A): the two sliders set the two widths sounds use, as a percent of today's: minimum channel width the nearer one (one lane over, today 50, and the turn sound into an edge lane), maximum channel width the farther one (two lanes over and the bump, today 100); both 100 percent by default, so nothing changes; a player hard of hearing in one ear might set the maximum to 70, keeping every sound in both ears, and the minimum lower still so one lane over stays distinct from two. With HRTF the same percentages narrow the angles (today about 45 and 63 degrees) instead of the pan, so one pair of names works in both, and the documents explain both. Recommended over separate names for HRTF. Dev: "I was gonna put the min width to -50, and the max width to 50. WOuld that equal to 50 percent for both values? I think 0 percent means -100 for both, and 100 percent means 100. Let me know how it should work."
Claude: the dev's model is a different and better one: minimum is the left end of the field and maximum the right end, on the engine's own scale, not two percentages. Minimum from -100 to 0 (default -100), maximum from 0 to 100 (default 100). Every sound is scaled into that field, never cut off: -50 and 50 put two lanes over at 50 and one lane over at 25 on each side, so the lanes keep their order. Its advantage: the sides can differ, so a player who can't hear their left ear well might set -30 and 100. With HRTF, each side's angles shrink by the same share (-50 halves the left side's angles). The sliders show the pan numbers themselves, not percents.

Q3 (the model): the minimum and maximum as the left and right ends of the field, -100 to 0 and 0 to 100, defaults -100 and 100, sounds scaled into it, the same in both modes? Recommended. The dev asked how a left hand at -100 and a right hand at 100 would map (to the minimum and the maximum; both at 0 centres everything), then: "The reason why I brought that up is because I want the hand sounds to play based on witch hand key you pressed. left for left, and right for right. So a/d."
Found: this was tried before. The force fields plan (2026-11-02, [[project_force_fields_plan]], [[project_controls_plan]]) panned the switch press to the hand used at hand_pan 60, then the dev had it centred, since it "sounds too far to the left and or right", and hand_pan was removed; doors and pickups followed. The width sliders answer that old complaint, since a player can narrow the field.

Q4 (hand panning): bring it back, hand sounds panned to the hand pressed, left at the minimum and right at the maximum, so the sliders set how far; which sounds: the empty hand's woosh, and the hand's own presses (a force field switch, a door's open, deny or jam, an item's pickup and give), while the clap, both hands, stays centred? Dev: "I'd say these. - The empty hand's woosh: left for A, right for D. - The hand's own presses: a force field switch, a door's open, deny or jam sound, and an item's pickup and give sounds." Settled: all of those follow the hand pressed; the clap stays centred. Q3 was never answered outright, though the dev's questions built on it, so it's put again as a yes or no before going on ([[feedback_ask_about_my_choices]]).
Then: the dev: "I would say yes, but if it controls multiple sounds, then what would that mean?" Claude: one pair moves every side sound in proportion; the catch is the hands, which at the field's ends would be fully one-sided by default; suggested hands halfway in. The dev: "Or we could have sliders for each type of sound, but would that be a lot?" Claude: four types (lanes, turn and bump, hands, helper pickups) times two is 8 sliders, a lot; suggested three (the pair plus a hand width). The dev asked for a tab name first ("I might have another idea, but I'm not sure if dooing this will have to rebuild the entire settings dialog"): Claude offered Positioning (covers pan and HRTF angle), Panning, Width, Spatial; the dev: "Good choice." Settled: a Positioning tab.
The dev's idea: "a form list with a lable like the buffer ones for xample, but this time, when you choose an item from that list, pressing tab will have sliders that will appear", after SimpleFighter's builder forms. Claude read SimpleFighter's effect space form (builder/audio/effect_space.nvgt, read only): an effect type list, and its own sliders under it; changing the list resets and rebuilds the whole form (form.reset(), focus back on the list silently). Here no rebuild is needed: every type has the same two sliders, so one list and one minimum and maximum pair can serve them all, the form's set_slider() (deps/form.nvgt) swapping in the chosen type's values when the list moves, each type's unsaved values kept in locals until Save, as the Buffer tab keeps its unsaved ticks.

Q5 (the list's types): lane sounds, hand sounds, turn and bump, item pickups from other lanes; each -100 and 100 by default, hands -50 and 50 (near the old hand_pan 60). Dev: "I recommend 2 and 3 go first, then 4 and 1. But make sure the laybles are not too long to read." Settled order: hand sounds, turn and bump, item pickups, lane sounds.
Q6 (short labels): the list "Sound type", its items "Hands", "Lane changes" (turn and bump), "Item pickups" (the master helper deluxe's from other lanes), "Other lanes" (obstacles and items in another lane). Dev: "Actually, what about this. character hands, and character lanes? I'm not sure what to name the other 2. character lanes controls the bump.ogg and turn.ogg sounds." Claude offered "Helper pickups" and "Belt lanes" (who makes the sound; "belt" the game's word). Dev: "yes, but put belt before helper." Settled list, in order: Character hands, Character lanes (turn and bump), Belt lanes (obstacles and items in another lane), Helper pickups (the master helper deluxe's pickups from other lanes); the list labelled "Sound type".

Q7 (defaults): Character hands -50 and 50 (near the old hand_pan 60, which was too wide at full), the other three -100 and 100, today's sound. Character hands and Character lanes play stationary with a pan, so their widths apply with or without HRTF; Belt lanes and Helper pickups are placed in the world, so with HRTF their widths narrow the angles. The dev asked what the hand presses would be called; Claude: already in Character hands with the woosh, and offered splitting them out, recommending not. Dev: "We can keep them as is. As for your earlier question, we can keep -100 for left, 100 for right. I mean for the hands." Settled: Character hands keeps the presses; every type defaults to -100 and 100, hands included, so hands start fully to each side (the old hand_pan was 60) and the sliders narrow them.

Q8 (where the tab goes): the tabs today run General, Buffer, Game, Joystick, Keyboard, Menu, Sound, Speech, Volume, Window (settings_menu.nvgt), Buffer and General, Joystick, Keyboard and Window from the main menu only. Positioning after Menu and before Sound, in the alphabetical run, and shown from F2 during a run too, like Sound and Volume, so a player can set it while hearing the belt? Recommended. Dev: "Yes. both works." Settled.

## The settled plan

Section 1, the settings: eight saved values in preffs/settings.srf, a minimum and a maximum for each of Character hands, Character lanes, Belt lanes and Helper pickups, -100 and 100 by default; a Positioning tab between Menu and Sound, from the main menu and from F2: a "Sound type" list of the four, then "Minimum channel width" and "Maximum channel width" sliders, each 0 to 100 percent (100 by default; a minimum of p percent is a left end of -p), which swap to the chosen type's values with set_slider() as the list moves, every type's unsaved values kept in locals until Save, as the Buffer tab keeps its ticks.

Section 2, the widths in play: one function scaling a pan for a type, a pan on the left times the type's minimum over -100, on the right times its maximum over 100, so the centre never moves and the sides keep their order. Character hands: the woosh and the hand's presses (a force field switch, a door's open, deny and jam, an item's get and give) now play at full left for A and full right for D, scaled; the clap stays centred. Character lanes: turn and bump through belt_pan(). Belt lanes: every lane-placed sound (place_lane_sound(), lane_across(), keep_lane_clip()): in plain stereo its x across the belt scaled per side, with HRTF its angle's spread scaled per side. Helper pickups: play_pickup_sound()'s other-lane clips, the same way with the helper's widths.

Section 3, docks only ([[feedback_docks_last_section]]): the changelog entries; the readme's settings tabs, a hands paragraph where the hands are described, the documents naming hand sounds as centred; the language template.

Proposed changelog entries, newest on top:
- Added a positioning tab to the settings menu, where a minimum and maximum channel width for your hands, your lane changes, the belt's lanes and your helper's pickups narrow how far each sound reaches to the left and right, for players who hear one side less well.
- Made it so your hand sounds now play on the side of the hand you use, such as a woosh, a switch press or an item pickup, while a clap stays in the middle.

The dev asked whether the sliders show as percentages; as planned they showed the raw pan (-100 and 100). Claude suggested percents like the volume sliders, each 0 to 100: minimum channel width how far left (100 fully left, the default; 0 keeps the left centred), maximum the same for the right. Dev: "Yes." Settled: both sliders 0 to 100 percent, 100 by default, a minimum of 50 percent being -50 inside. Asked what 0 means for hands: that hand's sounds centred; both at 0 is today's centred hands.

Status: SETTLED (2026-12-11), 3 sections, waiting for the dev to commit it.
