---
name: project_paid_version_decision
description: the dev considered selling Stride Rush on itch.io (2026-12-12) and decided to keep it free for now; the BASS license facts and the engine findings behind that, so it isn't worked out again
metadata:
  type: project
---

The dev (2026-12-12), after asking about itch.io, paid audio games, demos, BASS licensing and miniaudio: "I think I'll leave the game free for now, even though players will have an extremely hard time if they choose to rebuild it from source."

**Why it stays free:** a paid build would need a BASS license, and porting away from BASS isn't worth it. The findings:
- BASS (un4seen.com/bass.html, read 2026-12-12): free only "if you are a non-commercial entity (eg. an individual) and you are not making any money from your product (through sales, advertising, etc)". Donations aren't mentioned; ask un4seen in writing before taking any. Licenses are one-time, no royalties, updates included, per platform (40 percent off each extra): Shareware 125 euros for an individual's own products, any number of them, up to 40 euros each with a demo ("try before you buy") or 10 euros without; Single Commercial 950 euros; Unlimited Commercial 3,450 euros. A $2.99 game fits the shareware license with or without a demo.
- Building from source is hard: the game targets the legacy BASS fork ([[project_engine_pinned_nvgt]]), which needs a C++ toolchain, SCons and its own dependencies; upstream NVGT's windev.zip follows the current engine.
- Upstream NVGT's built-in sound is miniaudio (public domain or MIT-0, free to sell with). Its legacy_sound plugin (plugin/legacy_sound) links bass, bass_fx and bassmix, so using it still needs the BASS license. Most sound function names Stride Rush uses still exist upstream (play_stationary_extended, play_1d, sound_global_hrtf, the device list; packs as pack_interface), so a port is less a rewrite than a full re-tune by ear, judged not worth it.
- The dev has told forum players the games are free because they're open source ([[reference_forum_topic_feedback]]). That answer to defender's post 29 (donations or itch.io) came before the dev knew BASS needs a license for paid use (dev, 2026-12-12: "That was before I knew bass required a licence to operate."); a donations question would now also need un4seen's word.

**How to apply:** don't suggest selling the game or porting to miniaudio unless the dev raises it again. If they do, start from these facts, recommend the shareware license over a port, and remind them to confirm un4seen's current terms.
