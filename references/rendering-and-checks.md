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
   **Several scenes at once.** When the stills are approved, one planner writes a shot list (frames, line, movement, still) and one brief; one agent
   animates each scene in its own file; the planner reviews, polishes and joins. Start this only on the owner's yes, asked for each job. All
   agents together stay under the machine's limit of render processes.
   **Full size is the exception: one process at a time.** On a machine with 16 GB or less and a nearly full system drive, two or three full-size renders make the page file
   grow until the drive is full, and frames come out empty or cut short. Check the free space, then check that every JPEG ends in FF D9.
4. **Stills at half size.** A 50 percent still answers framing and pose questions.
5. **Frame step for motion checks.** Render every 12th frame first; render everything only when that looks right.
   Flat things lying on each other (print on paper) need a clear height difference, or they flicker once the camera moves; look at them in single frames.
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

Audio (voice, music, effects at about -15 LUFS) and captions are added after this: `sound.md`, `voice-acting.md`, and
"Captions" in `story-and-format.md`, "Format numbers".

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
- [ ] Captions are 1 to 3 words, in the one fixed spot, in sync, and cover no eyes.
- [ ] The lists in `directing.md` and `sound.md` pass.
- [ ] No shot repeats another shot's job.
- [ ] For each key frame, everything the direction promises was named and pointed at (both halves, every man, the prop in the fist).
- [ ] The speed list has no shaking and no dead holds (`motion-and-cloth.md`, "Flow").

### Before the owner sees a whole film
- [ ] One edit list names every frame of the film; it reports how many are missing (must be none) and the exact length.
- [ ] Every caption is really drawn: compare a frame in the middle of each line with the same frame before captions. Frames made before a fix keep
      the old fault, so remake every shot the fix touches.
- [ ] No freeze, no black gap that was not planned, no single-frame flash. Each big jump inside a shot was looked at and is a move, not a fault.
- [ ] One contact sheet of the whole film, a picture about every two seconds, read from start to end without sound: the story is clear.

### After the owner responds
- [ ] Their words are in `corrections-log.md` today, with the rule they become.
- [ ] Only what they named was changed. Praise was checked for what it was actually about.
- [ ] The same frame is shown again after the fix.

## Open / not settled yet
- **Eye library**: bare, natural, winged, doll and feather lashes are approved; lid shapes, the masculine set and the pupils are not.
- **Fitted clothes** and **cape follow-through settings**: in use, never formally signed off.
- **Sliding arms, liquid creatures, the water acoustic**: in the approved fight, not yet used elsewhere.
- **Supporting cast's hair**: rebuilt to the hero's method after a rejection; waiting for the owner.
- **Voices of the second film**: one take is laid over the whole film (`voice-acting.md`, "Word times"). The owner likes every voice except the friend's, which was repaired; that repair has not been judged yet.
- **Whether the Blender kit is published**, and a **licence** for this repository: undecided.
