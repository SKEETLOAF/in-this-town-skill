# Rendering and checks

## Scene start
Every render begins from an empty factory file, so nothing leaks between runs:

```python
def start(w=1080, h=1920, pct=100, samples=16):
    bpy.ops.wm.read_factory_settings(use_empty=True)
    s = bpy.context.scene
    s.render.engine = 'BLENDER_EEVEE'
    s.eevee.taa_render_samples = samples
    s.render.resolution_x, s.render.resolution_y, s.render.resolution_percentage = w, h, pct
    s.render.fps = 30
    s.view_settings.view_transform = 'Standard'      # colours come out as written; Filmic or AgX would grey the flat tones
    return s
```

Notes: 16 samples is enough because the look has no soft gradients to converge. Camera sensor fit is vertical, so the field of view
number is the vertical angle. Sheets use an orthographic camera so proportions can be compared between characters.

Never use the owner's open Blender session. All work runs in background processes (`blender -b -P script.py -- args`).

## Speed tricks
1. **Cache built characters.** Building a character (cutting clothes, hair, weights, face shader) is the slow part. Write the built
   collection to a small library file plus a pickle of its plain attributes, named by a hash of the option dictionary and the source
   files that define characters. Any change to an option or to that code makes a new cache entry; otherwise the character loads in
   about a second.
2. **Build first, then fan out.** Run one process per character to fill the cache, wait, then start the render processes. Parallel
   jobs that all try to build the same character waste the gain.
3. **Split frames across processes.** Three processes for a clip, four for sheets. Each builds the same scene and renders its own
   frame range.
4. **Stills at half size.** A 50 percent still answers framing and pose questions.
5. **Frame step for motion checks.** Render every 12th frame first; render everything only when that looks right.
6. **Filter the log.** Pipe Blender's output through a filter that keeps errors and your own marker lines.
7. **Give every process a timeout** (about 100 s for a still, longer for clips), so a hung build cannot block the batch.
8. **Preview outside Blender** whenever the maths can run in numpy (eye cards, muscle maps, shirt prints).
9. **Hide meshes during bakes** that step through frames.

Splitting a clip, as a sketch:

```bash
N=102; T=$(( (N + 2) / 3 ))
for i in 0 1 2; do
  A=$(( i * T + 1 )); Z=$(( (i + 1) * T )); [ $Z -gt $N ] && Z=$N
  blender -b -P run_shot.py -- c01 frames/ 100 1 $A $Z > log$i.txt 2>&1 &
done; wait
grep -hE "Error|RENDERED" log*.txt
```

The shot runner takes: shot name, output folder, size percent, frame step, then either a first and last frame or a comma-separated
list of single frames. It prints one line when the scene is built and one when frames are rendered, with timings.

Measured: two characters, three views and four expressions each plus a side-by-side picture, came out in about 30 seconds in parallel.
No timing for a full clip was written down.

## Encode and glow
Frames are JPEG at quality 95. One ffmpeg call encodes and adds the glow:

```bash
ffmpeg -framerate 30 -i frames/%04d.jpg -frames:v $N -filter_complex \
 "[0]format=gbrp,split[a][b];[b]curves=all='0/0 0.62/0 1/1',gblur=sigma=16[g];[a][g]blend=all_mode=screen:all_opacity=0.45,format=yuv420p" \
 -c:v libx264 -crf 17 -preset medium -movflags +faststart out.mp4
```

The curve keeps only what is brighter than 0.62, the blur spreads it, the screen blend adds it back at 45 percent. **Convert to `gbrp`
before the blend.** Blending in YUV shifts the chroma planes and the whole clip turns purple.

Audio (voice, music, effects at about -15 LUFS) and captions are added after this. Neither step exists yet.

## Sheets
A sheet is several small renders pasted together with Pillow, with a plain label under each figure. Keep the clothes, light and camera
identical across a sheet so only the thing being judged differs.

| Sheet | Contents | Judges |
|---|---|---|
| character | front, three-quarter, back (700x1100 each), face close-up (1000x1000) | likeness, clothes, hair |
| faces | the character's four named faces | acting range |
| pair | two characters side by side, plus both character sheets | height, silhouette, style drift |
| grip | five close-ups of a hand and handle | prop holding |
| body types | all men's and all women's types in the same tee and trousers | bodies |
| silhouette types | six women's types in a sports top and leggings | bodies |
| chest options | front and side, in a tee and in a fitted top | chest form |
| muscles | front, side, back for fit, toned, muscular, both sexes | drawn definition |
| eyes | flat cards: lid shapes, lash styles, pupils | the eye library |
| walk | three figures walking: fitted tee, coat, cape | what moves and what stays |
| talk | four ages saying the narration with changing expressions | lip sync, expression blends |

The character sheet uses rig yaw of -10, -38 and 160 degrees for the three body views and -14 for the face.

## Review checklists by stage

### Before the owner sees a character
- [ ] Look: two tones and a line everywhere; matte cloth; rim on the backlit side.
- [ ] Face: flat eye, level corners, wedge-and-dot nose, shuts fully.
- [ ] Hair: one mass, cut edge, no strands, identifiable outline.
- [ ] Body: chosen on purpose; men blocky; heights differ; minors flat and fully dressed.
- [ ] Clothes: fitted, visible edges, hem at the bottom of the torso unless oversized or undersized; from the story.
- [ ] Attitude: own pose and face; reads at thumbnail size.
- [ ] Compared side by side with the references and with an approved character.

### Before the owner sees stills
- [ ] One still per shot, at half size, in story order on one sheet.
- [ ] A readable face is large on screen within the first 1.5 s.
- [ ] Faces and key props are inside x 120 to 900, y 240 to 1260.
- [ ] No face in pure profile or turned away unless the sentence calls for it.
- [ ] The camera is not inside anything; nothing important is cut by the frame edge.
- [ ] A backlight is present and the rim reads.
- [ ] Night shots are readable on a phone at low brightness.

### Before the owner sees a render
- [ ] Each shot ends on its approved still.
- [ ] Watched at full speed once and frame by frame once.
- [ ] No frozen figure, no sliding foot, no cloth through a leg, no prop leaving a hand.
- [ ] Lip sync checked on three words; mouth closed on m, b, p.
- [ ] No purple cast (glow blended in planar RGB).
- [ ] Shot changes fall on word starts.
- [ ] Captions (when they exist) are 1 to 3 words, about 68 to 69 percent down, inside the safe box, in sync.
- [ ] Loudness (when a mix exists) is about -15 LUFS.

### After the owner responds
- [ ] Their words are in `corrections-log.md` today, with the rule they become.
- [ ] Only what they named was changed. Praise was checked for what it was actually about.
- [ ] The same frame is shown again after the fix.

## Open / not settled yet
- **Eye library**: test run. Bare, natural, winged, doll and feather lashes are approved; the redrawn lashes, the lid shapes, the
  masculine set and the pupils have not been signed off. Existing characters keep their eyes until the owner picks.
- **Hair motion**: works in one test clip (sprint, stop, gust); not signed off.
- **Fitted clothes**: direction given, first version built, not signed off.
- **Cape follow-through settings**: retuned with a back plane and tested in one clip; not signed off.
- **Field of view**: target 55 to 70, test shots use 38 and 46. Needs an owner decision.
- **Shot length**: target median about 1.4 s; nothing has been cut to that rhythm yet.
- **Captions, safe-box check, loudness, music, sound effects**: no code exists.
- **Voice**: only a synthetic timing test. The final voice and how word times will be obtained are not chosen.
- **First recap story**: not chosen. No script has been through the approval gate.
- **Stock background cast and the talking-face test**: made before the flat cel style was approved; not re-rendered in it.
- **Drawn nose types**: a nose-type sheet was sent by the owner; only the wedge-and-dot and one grown man's nose exist.
- **Uniform scale on two trial characters**: should be replaced by the height option that keeps the head size.
- **Muscle definition**: built for future use; the owner said muscles are not the focus.
- **Whether the Blender kit is published**: undecided.
- **Licence for this repository**: not chosen.
