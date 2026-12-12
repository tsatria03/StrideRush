---
name: reference_forum_topic_feedback
description: what players said in the StrideRush topic on audiogames.net (56 posts, 2026-11-06 to 2026-12-10, read 2026-12-11): one request still open (telling real and fake doors apart), the pan limit skipped, requests already built, the dev's stated positions (old engine, no Mac, free and open source, volunteer translators, hands kept), and the praise
metadata:
  type: reference
---

The StrideRush topic in audiogames.net's New releases room ("StrideRush, my fifth game."), read 2026-12-11 from New File2.txt in the repo root, at the dev's request: "Please save key detales from the topic that you found to be important and or intresting". Post numbers are the forum's. The release posts themselves are in [[reference_forum_release_post]].

## Still open (worth raising when the dev asks for ideas)
- Telling real doors from fake doors (Sky gamer, posts 33 and 46): they couldn't hear the difference. Real doors are pitch 100, fake ones 80 to 120 (the dev, post 47); the dev granted the point ("All doors have loop sounds, but they are quiet."). A distinct cue or a setting could close it. Addressed 2026-12-11 for 5.0 by the loop reach plan ([[project_loop_reach_plan]]): door loops now carry twice as far (door_loop_reach 2), so the pitch is heard sooner; the countdown left at normal pitch at the dev's wish.

## Asked for and built
- A learn sounds menu and somewhere to view stats (Dobby, post 2): both in 1.5 and 1.6.
- Wind loudness on easy (Sky gamer, post 35): winds too faint against the warning notes. The dev: "I'll fix that"; fixed in 2.6 ("Made it so winds, projectiles, and insects are now heard clearly as soon as they appear, like every other obstacle, instead of starting out much quieter from further away."), confirmed from the changelog when the dev remembered it was fixed but not which version.
- Default keys U to use, I next and O previous (VIPPotato, post 8): the dev agreed; built.
- Practice runs carrying on after a death instead of the menu (Hayri Tulumcu, post 31, struggling with floor breakers): the practice retry setting, 2.6.
- The gold pack exit-and-repeat exploit (Hayri Tulumcu, post 42): the dev called it by design but a possible cheat; gold pack scaling in 2.8 closed it.
- modes.ini not coming back when deleted (Hayri Tulumcu, post 51): the dev said the code defaults cover it; 3.6 then rewrote it when missing, 4.4 replaced that with the packed copy.
- Lives not saving you from hazards (Hayri Tulumcu, post 43): not a bug; hazards and floor breakers ignore lives (post 44), later eased by the safety net.

## Asked for and turned down
- Items collected by running onto them, and keys that unlock and open at once (SRD625, post 38): "once the belt really speeds up, the finger gymnastics on stuff like that loses me." The dev kept hands as the point ("What's the point of using your hands if I took out item collecting and door opening?"); the item, door and master helpers now do that work for players who want it.
- A Mac version (Appleman, post 10): "Probably not for this game", as with the dev's other games except a port of an earlier one.

## Skipped
- A maximum pan limit per channel (defender, post 28, 2026-11-14), for players with hearing issues: "a big one that lots of people miss". The dev asked whether it meant pan step and offered a pan step and volume step; the thread never answered. The one accessibility request left open. SKIPPED (dev, 2026-12-11: "I think I'll skip it because he never explained what he ment."), after Claude explained the difference: pan_step and volume_step (sound_pool, set in decpool.nvgt) are rates, while a limit is a ceiling keeping every sound in both ears; it would suit plain stereo more than HRTF. Don't raise it again unless a player asks. Reopened by the dev the same day, as their own idea: a min and max channel width ([[project_channel_width_plan]]).

## The dev's stated positions
- The legacy engine (posts 7 and 16): newer NVGT changes too often and the dev doesn't want things breaking; the release is precompiled for players. zenothrax (posts 5, 25) couldn't build from source on current NVGT (nvgt_curl plugin API error). Chris (post 19) warned that an open source game on an old, possibly custom engine is hard for others to build on. See [[project_engine_pinned_nvgt]].
- Free and open source, off itch (post 29): defender urged donations or itch; the dev keeps games free since they're open source, on their own site for ease of use.
- Translations by volunteers who speak the language, not AI (post 37); the dev invites translators by Discord, Telegram or WhatsApp under the same username.

## Praise and what players valued
- defender (post 28): praised the hearing-friendly options (HRTF toggle, behind pitch, separate volumes), the testing, balance and interesting mechanics, good things added alongside bad ones, and studying other runners first; called the dev one of the best newer developers.
- SRD625 (posts 18, 38): loved runners as a kid and found few playable ones; loves the variety of obstacles and the soundscapes, though they often mistake one sound for another (a hint that sound clarity matters).
- Chris (posts 19, 21) downloaded each version and posted a YouTube video of it; the dev enjoyed it and promised a better key binder (1.8).
- The opening post's goal: a runner "that should hopefully be fully customizable in future updates" (estimate in [[reference_forum_release_post]]).
