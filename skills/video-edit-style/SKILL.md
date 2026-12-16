---
name: video-edit-style
description: >-
  The owner's personal video editing style and list of past mistakes. Read before
  editing, cutting, captioning or adding graphics to any of their videos (reels,
  shorts, talking heads, explainers about microplastics and health), and whenever
  they give feedback on an edit. Every correction they give is recorded here.
---

# Video edit style (owner's rules)

## Who the videos are for

Instagram account of РОО: a public (non-profit) organisation working on ecology, environmental
protection, water resources and climate change research. The job is quality eco content that:
- sparks interest;
- explains complex processes in plain language;
- looks professional and recognisable.

Design must look modern, professional, aesthetic and solid. Calm, restrained, premium; never
loud, never playful, never "template".

Read all of this before making an edit. The rules in "Corrections" come from the owner's own
feedback and override anything else, including defaults of other video skills.

When the owner gives feedback on an edit:
1. Add each point to "Corrections" below as a rule: date, what was wrong, what to do instead.
2. Commit and push the change to github.com/voitkevichek/claude-video-kit
   (`skills/video-edit-style/SKILL.md`), so the next session knows it. In a cloud session, first
   attach the repo with push access (add_repo voitkevichek/claude-video-kit, access "push"),
   edit the file in that checkout, commit, push.
3. Fix the current video by the new rule.

## Reference style (from 5 example reels, 2026-12-12)

Measured from the owner's examples (vertical reels: science/microplastics explainer,
two-person podcast cut, interview cut, Forbes Podcast cut, AI/science explainer):

- **Format:** vertical 9:16 (1080×1920), 50–72 s.
- **Pace:** a cut or a visual change every 2.5–4 s (8–24 cuts per minute). No static shot longer than ~5 s.
- **Captions on every word of speech**, burned in, lower-middle of the frame (below the face,
  above the bottom UI zone): 1–3 words at a time, bold sans-serif, often ALL CAPS;
  the key word in each phrase highlighted in the accent colour (see Brand below).
  Interview style variant: sentence case serif, 2 lines, white with soft shadow.
- **Top headline for key facts** (rejected for reels, see "Reels rules" 2): big ALL-CAPS title at the top of the frame with the number or
  term ("231 915 ЧАСТИЦ", "ДО 98% В ЛАБОРАТОРИИ", "ЛОВУШКА ДЛЯ ПЛАСТИКА", "ИЗВЛЕЧЬ НАНОПЛАСТИК?").
- **B-roll on key words:** full-screen or half-screen images/footage illustrating the word
  (bacteria, chewing gum, birds, history), often with the caption kept over them.
- **Speakers:** reframed tight (chest-up) in 9:16; branded or textured background behind a
  cut-out speaker in explainer style; two-speaker podcast → stacked split screen.
- **Ending:** a call to action card (full episode / film / channel), 2–4 s.

## Brand (from owner's feedback, 2026-12-12)

- **Font: Montserrat** (owner's choice, 2026-12-12; free, SIL OFL, installed by install.sh into
  `~/.local/share/fonts/montserrat`, family name `Montserrat`, variable weight).
- **Headlines:** Montserrat ExtraBold (800), ALL CAPS.
- **Longer supporting text** (anything besides headlines and captions, when there is a lot of it): Montserrat Medium (500).
- **Captions:** Montserrat ExtraBold (800), ALL CAPS (for reels: sentence case, see "Reels rules"), 2 lines max, centered: white `#FCFCFC` text, the
  highlighted words in warm sand-gold `#E8C894`.
- **Text shadow** (captions and headlines): soft dark drop shadow, no outline, no box:
  `0 4px 18px rgba(0,0,0,0.55), 0 1px 3px rgba(0,0,0,0.45)`. The text must read on any background.
- **Palette:** white + the one gold accent + dark neutrals for panels (near-black, 60–80% opacity).
  No other bright colours. Never two different accent colours in one video.
- If the font is missing, install it (install.sh step) rather than falling back to another font.

## B-roll sources

1. The owner's own footage, if they send any (nature, water, expeditions): use it first.
2. **Pixabay** (free stock, commercial use, no attribution): `https://pixabay.com/api/videos/?key=$PIXABAY_API_KEY&q=...`
   and `https://pixabay.com/api/?key=$PIXABAY_API_KEY&q=...&image_type=photo`; files come from `cdn.pixabay.com`.
   The key is the environment variable `PIXABAY_API_KEY` (set by the owner in the environment settings);
   never print it, never write it into files or logs.
3. **NASA Image and Video Library** (no key, mostly public domain): `https://images-api.nasa.gov/search?q=...&media_type=video|image`,
   assets on `images-assets.nasa.gov`. Strong for Earth from space, oceans, ice, climate. Check each item's
   rights note; do not use NASA logos or imply endorsement.
4. Prefer vertical or easily croppable shots, calm and premium-looking (slow camera moves, natural light),
   no stock clichés (people pointing at screens, cheesy smiles). Grade B-roll to sit with the main footage.

## Video journal and the edit-analyst agent
- Every video has a card in the private repo `voitkevichek/claude-video-journal` (`videos/*.md`): source range, hook, timeline of devices with seconds, each version, the owner's feedback **verbatim**, what was approved / rejected.
- After sending a version, update the card. After the owner's feedback, add it verbatim and mark approved / rejected. When the owner sends Instagram statistics, save them in `metrics/` from `metrics/_template.md`.
- In a new session, attach the journal first (add_repo with push access, clone to `/home/user/claude-video-journal`).
- After every full render, before sending it to the owner, run the `edit-reviewer` agent on the final file (give it only the file path, the format and the source transcript, not the edit plan). Fix what it finds, then send. Do not run it on 3–4 s tests.
- Run the `edit-analyst` agent after a feedback round, when new statistics arrive, and before planning a new video. Apply its proposed rule changes only after the owner approves them.
- Never put metrics or feedback quotes into this public repo.

## Using other style skills (talking-head-edit-style by Sergienko)
`talking-head-edit-style` is installed as a source of **techniques**, not as the owner's style. Where it conflicts with this file, this file wins:
- it says no zoom and no end cards, white lowercase captions, Helvetica/Heading Now, navy + amber (#E8A048) themes — the owner uses Montserrat, gold #E8C894, gentle push-ins, sentence-case captions and an end card with the ЦМЭиК logo;
- it puts music at about −26 LUFS under the voice — fine to follow, the owner only asked that music never competes with the voice.
Worth borrowing (still check with the owner when it changes the look): retake detection by comparing phrases (MFCC similarity) when Whisper merges takes; Robust Video Matting for a cleaner person mask; Instagram safe zone (top 250 px, bottom 420 px, right ~130 px in the lower half, sides 65 px); storyboard stills before rendering; checking the finished cut by transcribing it again; deep, soft sound effects on graphic moves.

## Corrections (owner's feedback, newest last)

### 2026-12-12 — feedback on draft_v1 / draft_v2 (nanoplastic & ageing video)

1. **Add footage beyond the main camera.** The owner likes B-roll: stock or archive footage and
   images that illustrate what is being said (cells, plastic, water, nature, lab, microscopy),
   on key words. A talking head alone is not enough.
2. **Gentle push-ins.** Use a light, slow zoom (Ken Burns, about 100% → 106–110% over the line)
   where the meaning calls for it: a key statement, a conclusion, an emotional or important
   moment. Smooth only; no hard punch-zooms for this account.
3. **Cuts were too harsh, too visible and too frequent.** In draft_v1 every pause on a static
   shot became a jump cut (36 cuts in 3 min), and the jumps show. Instead:
   - do not remove every pause: keep natural breathing room (leave pauses up to ~0.6–0.7 s; trim
     only longer ones, and trim them down to ~0.35–0.45 s, not to 0.2 s);
   - hide each remaining cut on the same shot: cover it with B-roll, or switch framing across
     the cut (e.g. 100% ↔ 110–115% scale, reframed on the face), or cut on a natural movement;
   - never leave a visible jump of the head/hands on an unchanged framing;
   - 30–60 ms audio crossfades at every cut, so the audio join is not audible either.
4. **Graphics were too colourful.** draft_v2 used mint + amber accents; the brand allows one
   accent only (sand-gold, see Brand). Panels dark and calm, typography does the work.

### 2026-12-12 — my own lessons while cutting the first 9:16 reels
- **Retakes hide inside stretched words.** draft_v1 kept a false start ("То есть то, что раньше было растянуто на то…" then a restart). Whisper and MFA smeared it into one very long word. Before cutting, look for words longer than ~1 s or odd gaps, and re-transcribe that window on its own to catch restarts.
- **Vertical layout from a 16:9 talking head.** Crop around the face (face centre at x 540, eyes around y 750–850). Top graphics must end above the hairline (about y 600) and never cover the eyes; if a list does not fit, make it compact (label 24 px, items about 36 px) on a dark 60–70% panel. Captions sit at about y 1300, below the face, above Instagram's bottom UI.
- **Wide shots upscale badly.** Zoom a 1080p wide shot to at most ~1.25× for 9:16; past that it gets soft.
- **Clips must stand alone.** When cutting a fragment, drop sentences that point at something cut out ("Именно тогда…"), or cut straight to the list.
- **On-screen text uses the correct form** even if the speaker misspoke (теломер, митохондрий), and mention such fixes to the owner.

### 2026-12-12 — feedback on the first 9:16 reels (reel1)
- **Picture was out of sync with the sound (my bug).** The speaker video had no trim, so every piece played from the start of the source. Always pass `trimBefore` (Remotion 4: `startFrom` is the old name) and, before sending, check sync: compare a rendered frame with the source frame at the expected time.
- **Speaker must be centred in the frame.** Check a still from every segment of the final file, not only the layout preview.
- **Hook text too big and over the face; too much text at once.** One short phrase, smaller, in free space (above the head or on B-roll). One focal point per moment.
- **No second row of "subtitles" at the top.** A centred headline repeating the speech reads like double captions and does not highlight anything. Highlight key facts with other devices (see the plan in the reel1 rework): keyword callouts, text behind the speaker, myth → fact strike-through, picture-in-picture cards, number counters.
- **Captions: sentence case, not caps, smaller** (about 50–56 px), key word in gold.
- **No quick flashes.** Never show the speaker (or any shot) for ~1 s between two B-roll clips; every shot at least ~2 s. Merge neighbouring B-roll or keep the speaker on screen longer.
- Font, gold colour and shadow are approved.

### 2026-12-12 — feedback on reel1 v2
- **Approved:** the blurred "focus card" (speaker blurs, one key statement in the middle, captions hidden) — a good device for the main idea. Small outlined word chips at the top look good.
- **Don't duplicate captions** while chips or a focus card show the same words: hide the captions for that moment.
- **Overlays end at a cut.** When the shot changes to B-roll, top chips/labels from the speaker shot must disappear; bring them back on the speaker shot if needed (e.g. for the strike-through).
- The owner likes **applique (paper cut-out / collage) animation**; offer it for key moments (for reels: see "Reels rules" 6).

## Reels rules (Instagram 9:16), approved by the owner 2026-12-16

These 9 rules apply to **reels only** (vertical Instagram videos). They override anything above
for reels. Other formats (YouTube long videos, Shorts and others) get their own rules; do not
apply these to them unless the owner says so.

1. **Captions:** Montserrat ExtraBold, sentence case (not caps), 48–56 px, up to 2 lines, key word
   in gold #E8C894, the current word highlighted.
2. **No top headline that repeats the speech.** Highlight key facts with word chips above the
   head, a focus card or a myth → fact strike-through.
3. **One text layer at a time.** At any moment only one text element is on screen: hook, chips,
   focus card or captions. While other text shows, captions are hidden.
4. **Check every shot change before sending:** overlays from the previous shot are gone, no shot
   is shorter than ~2 s, a cut to B-roll is soft (~0.3 s blur), a cut on the same shot is hidden.
5. **Self-check before sending:** a still from every segment (speaker centred), a rendered frame
   compared with the source at the same time (sync), the finished cut transcribed again (retakes).
6. **Applique animation:** the owner likes it, but decide per reel (rejected for reel1); offer it
   as a 5–6 s test first, never straight into a version.
7. **Approved devices:** thin gold line animation, text appearing out of blur, soft transitions.
8. **Do not offer** picture-in-picture or a progress bar unless the owner asks for them.
9. **Task format:** if a request could mean one video or several, ask before editing.
