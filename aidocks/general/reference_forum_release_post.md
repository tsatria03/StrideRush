---
name: reference_forum_release_post
description: the dev's audiogames.net forum post for a major release (4.0 to 4.2, posted 2026-12-07), saved word for word as the model for the next one; its shape, how the 10 items were chosen, and the dev's wording fixes
metadata:
  type: reference
---

The dev, 2026-12-07: "Please save this post to your memmories as a refference, just encase I tell you to make a major release post on the fourm." Use it as the model whenever the dev asks for a major release post on the forum (audiogames.net).

How it was made:
- The dev gave their earlier 3.0 to 3.5 post as the reference (the same shape: "Here's what's new from versions 3.0 to 3.5. I'll only be showing 10 of the 70 changes.", then 10 titled items).
- Claude read every changelog block in the range (sdr/docks/lang/english/main/changelog.txt) and picked 10: the big new mechanics first, then the smaller changes grouped by theme, leaving out one-line housekeeping (folder moves, renames, menu order, small demo fixes). Count every entry in the range for "10 of the N changes" (40 here: 20 + 10 + 10).
- Each item: a short title line, then one paragraph of player-facing prose, present tense, saying what it is, how to use it and what comes with it (practice choices, achievements by count only, statistics, helpers, modes.ini). Never name an achievement ([[feedback_no_achievement_spoilers]]).
- The dev's fixes: no indented lines (give it as plain lines to paste); no dangling endings like "besides" or "if you'd rather" (finish the thought: "for you to discover", "if you'd rather play with the old behavior"); the opening lines must describe this release, not an older one; the dev drafts it in New File.txt in the repo root, which .gitignore ignores (New File*.txt). The intro line after the greeting must not preview what the list covers (dev, 2026-12-10, on the 4.3 to 4.8 post: it "should not mention what to discover because the list already shows it"); keep it general, saying only that you added, fixed and improved things (dev: "say something like, I added, fixed, etc, but without mentioning anything ... Sometimes I do not tell players what's to expect because the list already covers it all."), folded into the greeting line as the 3.7 to 3.9 post did: "Hey everybody. I just released another huge update, where I added a lot of new things, fixed some bugs, and made plenty of improvements along the way." Multi-version posts open with a full stop, not an exclamation.

The topic's opening promise (post 1, 2026-11-06): the dev wrote they played every runner "to get inspired to make one that should hopefully be fully customizable in future updates". Asked 2026-12-11 how customizable it now is, Claude estimated sounds about 80 percent, data about 65 and docks about 90, about three quarters overall, the rest being rules only code can change; the dev read the topic (New File2.txt, 56 posts to the 4.3 to 4.8 post) as the reason for asking.

The dev's topic history (the StrideRush topic in audiogames.net's New releases room, 2026-11-06 to 2026-12-03, read 2026-12-07 at the dev's word: "The hello humans thing, sometimes I change that up from time to time"; only the posts' own text counts, not the forum's page text, buttons or the dev's signature line, "The people who love you the most, are the people who matter most in your life.", which the forum adds):
- The greeting changes every time, never repeated twice running, and fits the time of day: "Hello peoples!", "Hello everybody!", "Hello you wonderful humans!", "Hello humans!", "Hi guys.", "Hi everyone.", "Hey everybody.", "Hey guys.", "Good morning everyone.", "Good afternoon peeps.", "Good afternoon humans.", "Good evening peeps.", "Good evening everyone." Majors open with an exclamation ("Hello everybody! I just released the next major update for this game!"); smaller posts with a full stop.
- Three kinds of post:
  1. A major release (1.3 to 1.6, 2.0 to 2.2, 3.0 to 3.5, 4.0 to 4.2): the greeting and "I just released the next major update for this game!" (the first, "a massive update"), a line or two on what it brings, "Here's what's new from versions X to Y. I'll only be showing 10 of the N changes." (older ones added ", as it's already quite a lot."), 10 titled items, "That's everything I have to offer for this release. I hope you all enjoy what I've brought to the table.", "Here's the download link for the game, on GitHub Pages." and the link.
  2. A multi-version update that isn't a major (2.3 to 2.5, 3.7 to 3.9): a casual greeting, "I just released a new update with..." or "another huge update...", then the same top 10 ("10 of the 30 changes"), and "That's all for today. Stay tuned for more updates!"
  3. A single minor version (1.7, 1.8, 1.9, 2.6 to 2.9, 3.6): a casual greeting and "I just released a quick update to fix a few things, plus some small enhancements along the way." (or "another small update to fix some bugs, along with more game enhancements."), "Here's what's new in version X.", then that version's changelog entries as plain lines, "That's all for now. Stay tuned for more updates!" (or "for the next major release!" before a major), and "Here's the download link." (or "as usual").
- Every post ends "Enjoy, and happy sprinting!" after the link, https://tsatria03.github.io/projects/games/StrideRush/ (the very first post linked the GitHub download).
- When asked for a post, pick a fresh greeting not used in the last few posts, and the kind of post from the versions it covers.

The post, as the dev posted it:

Hello humans! I just released the next major update for this game!
I added new obstacles to master and new sounds to listen for, and fixed a few bugs along the way. I also added pipes to screw back in, code locked doors to crack, bonus rounds full of items to grab, and a lot more fun things for you to discover.

Here's what's new from versions 4.0 to 4.2. I'll only be showing 10 of the 40 changes.

1. Pipes
A new obstacle leaks across the whole belt, and switching lanes won't save you. Grab the wrench with either hand during its countdown, and the belt holds you at the pipe while you screw it back in with the arrows, a quarter turn at a time, clockwise and at a steady pace. A wrong or rushed turn makes the wrench slip and sprays you with water, while stalling, or running into a pipe without the wrench, makes it burst in your face. Harder levels need more turns, hardcore makes you turn it the other way, and pipes come with two practice choices, a pipe helper in the player shop, 11 achievements and their own statistics.

2. Hearing the Water
Pipes now tell you how you're doing by sound alone. You hear the small trickle of a leak from further away as it comes, and grabbing the wrench brings a gush of water around your hands, fading in as you walk up if you grabbed it early. Every good turn eases the gush back so the trickle comes up underneath, while the screws and the trickle rise in pitch as the fitting tightens. Wait too long and the gush swells back up until the pipe bursts, and a slip makes it surge and drops the pitch.

3. Code Locked Doors
Some real doors are now locked by a code instead of a key. A small paper turns up before each one. Pick it up, read it from your inventory to hear the code, then use it near the door to open its keypad and type the code on the number row or numpad. You get one try against a clock that gets shorter on harder levels, and a wrong code or running out of time leaves you to crash into the door. They have their own practice choice, 4 achievements, and the door helpers and the autopilot can enter codes for you.

4. Your Keypad, Your Way
A new door code format in the game tab of the settings menu chooses how a paper reads its code: a digit at a time, in pairs, or as a whole number, and a 0 is never lost whichever you choose. On a controller, the keypad has a dial instead: turn it with up and down to hear each digit, and press A to enter it, with double the time once you use it.

5. Bonus Rounds
Getting through a real door in an endless run can now bring a bonus round, and once you're past your level's last door they keep coming now and then. You're taken to your level's top speed for 30 seconds with nothing on the belt but items, so grab as many as you can. Bonus rounds have their own statistics, 4 achievements, and a start bonus round option in the free run console.

6. The Pass Sound
Every obstacle you get past now plays a pass sound, in every kind of run. It rises in pitch the longer you keep passing them and comes down a little each time something catches you, so you can hear a good streak building. It can be turned off in the game tab of the settings menu.

7. Hardcore Gets Harder
Hardcore runs no longer play the warning notes before each obstacle, so you have to time everything by the obstacle's own sounds, and pipes must be turned the other way round. Both can be changed back in modes.ini if you'd rather play with the old behavior.

8. Deaths by Cause
Your lifetime statistics now count what ended each of your endless runs, from falling into a hazard to a mine going off to falling off the back of the belt, on classic or rhythmic steps. Two old bugs with winds are fixed too: a run ended by a wind no longer says nothing killed you, and how often winds hit you finally shows in your statistics.

9. Results Everywhere
The pause menu now has view session results in rhythmic endless runs and timed runs, showing that run's own results so far, and the results after a timed or rhythmic run can now be copied or exported, just like an endless run's.

10. Cats and More to Tweak
Cats join birds and dogs among the animals, with their own calls, scared away with a clap. The modes.ini file gains new sections for pipes, bonus rounds and code locked doors, so you can change how often they come, how long they last and how hard they are, and the clear options in menus are now off by default.

That's everything I have to offer for this release. I hope you all enjoy what I've brought to the table.

Here's the download link for the game, on GitHub Pages.

https://tsatria03.github.io/projects/games/StrideRush/

Enjoy, and happy sprinting!

The multi-version model: the 4.3 to 4.8 post, as the dev posted it on 2026-12-10 (drafted by Claude, the dev's one edit "There's a minigame" to "There's now a minigame"):

Hey everybody. I just released another huge update, where I added a lot of new things, fixed some bugs, and made plenty of improvements along the way.

Here's what's new from versions 4.3 to 4.8. I'll only be showing 10 of the 60 changes.

1. Mini Runs
A new mode joins play game, opening as you play, with small games each built around one kind of obstacle. Every game starts at easy's speed and strength and gets harder with every level you reach, a new level every 5 obstacles you get past, and you have 1,000 health, no shield and one life. Each obstacle and each level pays gold coins, reaching a game's last level wins it and pays everything it earned all over again, and each game keeps its own records on classic or rhythmic steps. Press shift plus L to hear your level and obstacles cleared, and Y for the gold you've earned so far.

2. Fifteen Minigames
There's now a minigame for every obstacle that can take your health, from jumping swinging spikes in razor's edge to swatting insects in bug hunt, climbing ever taller ladders in sky climber, screwing in pipes in leak patcher, and shooting down helicopters in takedown. From level 4, most of them start throwing their obstacles at you two at a time, and some have twists of their own, such as swift locksmith's door codes growing up to 12 digits long, or fierce gust's winds changing lanes faster with every level. Reach level 5 in one game, or win it, to open the next, and you only get weapons in the games whose obstacles they can hit.

3. Hardcore Minigames
Once hardcore is open, every minigame can be played in hardcore too. Obstacles hit twice as hard, are twice as tough, give no warning notes and come a little closer together, the belt speeds up twice as often, and everything pays twice the gold, with records of its own.

4. The Data Menu
A new data menu sits at the top of the main menu once you show it, from the hidden menu items list in the menu tab of the settings menu. Manage game data decompiles the game's config files so you can edit them, then compiles them back into one file, since the game now ships them packed. Manage user data lets you export your save and your settings into a backups folder, import them back, or delete them for a fresh start, each on its own, and opens your user data folder so you can copy your backups somewhere safe.

5. Statistics in Tabs
Achievement, session and lifetime statistics are now split into tabs, just like the player shop. Achievements are split into complete and incomplete, each with your session and lifetime ones, and lifetime statistics has tabs for deaths, items, obstacles and the records of every kind of run. Each minigame's records open on their own from the minigames tab, so you no longer have to scroll through hundreds of lines to find them.

6. Keeping Things a Surprise
Some achievements are now hidden until you earn them, though they still count in your totals. Menus can hide the modes, difficulty levels and practice choices you haven't unlocked yet, and the game documents no longer spell out what opens what, so every unlock stays a surprise unless you'd like to see them.

7. Your Menus, Your Way
The menu tab of the settings menu now lets you choose which arrow keys move through menus, up and down, left and right, or both, on the keyboard or a controller, and turn home and end on or off. A new hidden menu items list lets you hide things you don't use, from the clear, copy and export options to learn sounds, test speakers and restart game. Every check box and list item now plays a sound as you tick or untick it.

8. Speech Buffers Wait Their Turn
Every speech buffer now waits its turn by default, so messages are heard in full instead of cutting each other off. A new buffer tab in the settings menu chooses which buffers interrupt and which stay silent, the buffer menu has an interrupt option of its own, and alt plus shift plus M switches the current buffer's interrupt, with new on and off sounds for both.

9. Bonus Rounds and Practice
Each bonus round now brings one kind of item at random, such as ammo packs or health potions, or sometimes all of them at once, telling you which as it starts and how many you got as it ends. In practice runs, the hints now come back once a demo hands the run over to you, and the pass sound rises in pitch as you keep getting past obstacles there too.

10. Fixes and Landings
Keys and small papers no longer keep turning up after a run's last door, and a bonus round no longer puts back a key you'd already picked up. Helicopters now lower their landing gear as they finish hovering, and you hear them land when they touch down in another lane, so you know you've dodged them.

That's all for today. Stay tuned for more updates!

Here's the download link for the game, on GitHub Pages.

https://tsatria03.github.io/projects/games/StrideRush/

Enjoy, and happy sprinting!

The final version post (2026-12-13, 5.2): the dev asked for it in New File.txt, pointing at their end-of-game announcement for SimpleFighter in New File2.txt (its 15.0 post: "I'd like to let you all know that this will be the last version this game will ever receive. ...", the repository kept up, "That's all for today. Stay tuned for any future announcements!", "I just wanted to say I'm extremely proud of how far ... has come. I never could have gotten it here without all of you guys.", "Thank you so much for playing it, ... and being part of the ride. Keep having fun, and take care!", "This has been quite the awesome experience."). Drafted on that model as a single-version post: "Hi everyone! I just released the final update for this game!", the last-version lines with no reason given (the dev's SimpleFighter reason, being tired of maintaining it, wasn't assumed), "here's what's new in version 5.2." and all 10 entries as plain lines, the farewell lines (adding "and to think it all started in early November"), the GitHub Pages link and "Enjoy, and happy sprinting!".
Then the dev: "OH I forgot. recall that 4.9 to 5.2 was never released, so you might want to re-structure the post again with those features." So the forum topic's last post was 4.3 to 4.8, and 4.9 to 5.2 (50 changes: 10 + 20 + 10 + 10) went out together as the final post. Redrafted as a major post with the farewell: the greeting folding in the general "added, fixed, improved" line, the last-version lines, "here's what's new from versions 4.9 to 5.2. I'll only be showing 10 of the 50 changes.", 10 titled items (free runs remember, minigame demos, minigame records and achievements by count only, levelling up in minigames, guns and the gun helper, positioning, more to tweak, menu and dialog themes, packed sounds and config with the move note, backups and little touches), then the farewell lines, link and sign-off.
