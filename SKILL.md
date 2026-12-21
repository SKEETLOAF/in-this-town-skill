---
name: in-this-town-recaps
description: Workflow, style rules and measured values for making "In this town..." vertical story shorts (9:16, narrated) that recap manga, manhwa, novels and other media, animated in Blender with Roblox-style block bodies and a flat anime cel look. Use when the user wants to make or continue one of these recap shorts in Blender, build a recap character from reference pictures (body type, fitted clothes, drawn face and eyes, sheet hair), set up the cel shader, animate acting, lip sync, capes or hair, render stills and clips quickly, or check work against the owner's logged corrections. Not for the Roblox Studio version of the format.
---

# "In this town..." recap shorts in Blender

Narrated vertical shorts that recap a story the owner has read. Characters are Roblox-style block bodies, drawn in a flat TV-anime cel
look, built and animated entirely by Python in Blender. This skill records the approach, the values that were tuned, and every
correction the owner gave, so the next session starts where the last one stopped.

Status, stated plainly: the look is approved on four trial characters, one 3.4 s test clip and a walk test exist, and a test narration
was timed. **No finished episode has been voiced, assembled or published.** Parts marked *in progress* are not approved.

This is the Blender sibling of the Roblox Studio format described by the third-party skill at
https://github.com/laSenu/roblox-in-this-town. Ours differs: Blender instead of Studio, recaps of existing media instead of original
rule stories, and a cel look with drawn faces instead of in-engine rendering. Read that skill for the story format and its measured
baseline: an unchanged copy is in `companions/roblox-in-this-town/`, next to the owner's video direction skill. `companions/README.md`
says which file helps at which stage. Where a companion disagrees with this file, this file wins.

## Hard rules
1. **Children and teens always have the flat, neutral body and are fully dressed.** Body-type, chest and muscle options are ignored for
   them in code, not by convention. Adult figures are clothed and never sexualised: no jiggle, no posing for the body, clothes cover.
2. **Reuse from the owner's assets only what the owner named.** The base bodies were asked for; their outfits were not.
3. **The look is flat cel.** One flat tone and one hard shadow per surface, ink outline, backlight rim. No gradients, noise, soft
   shadows or sculpted folds. Shine needs a reason in the scene.
4. **Likeness is attitude, not parts.** Write down gaze, posture and signature marks before modelling. Never show a character in the
   neutral stand.
5. **No fingers.** Block hands; props run through the fist.
6. **Approval order: script, then stills, then render.** Do not animate a shot whose still was not approved.
7. **Log every correction the same day** in `references/corrections-log.md`, as the owner's words plus the rule it becomes.
8. **Never work in the owner's open Blender window.** Start separate background Blender processes.

## What is settled and what is not
| Area | State |
|---|---|
| Block bodies for six ages, body types for adults | approved direction, values in `references/bodies.md` |
| Flat cel shader, ink outline, rim | approved (first character, night river still) |
| Sheet hair, drawn nose and mouth, base flat eyes | approved |
| Lower, weighted chest options for adult women | approved as options; the base body's own chest stays the default |
| Fitted "UGC-style" everyday clothes | direction given by the owner; first version built, not yet signed off |
| Eye library (lid shapes, lashes, pupils) | test run; bare, natural, winged, doll and feather lashes approved, the rest waiting for the owner |
| Hair motion (only in fast movement or wind) | built and tested in one clip, not signed off |
| Captions, music, loudness, final voice, first recap script | not started; numbers in `references/story-and-format.md` are targets |

## Workflow

### Once: build the kit
The kit itself is not in this repository (see `README.md`). Rebuild it from the references, smallest piece first, and render a still
after each step:
1. A scene starter: empty file, EEVEE, 1080x1920, 30 fps, Standard view transform (`references/rendering-and-checks.md`).
2. The cel material and the ink outline (`references/style-guide.md`).
3. A block body with a ten-joint rig for one adult, then ages and body types (`references/bodies.md`).
4. The face shader driven by rig properties, then expressions and mouth shapes (`references/faces-and-eyes.md`).
5. One shirt, trousers and shoes cut from the body (`references/clothes.md`); one hair made of sheets (`references/hair.md`).
6. Poses, the anticipation-overshoot-settle move, idle, walk, speech (`references/motion-and-cloth.md`).
7. Follow-through for capes, coats, skirts and long hair (same file).
8. Sheet scripts that split work over several Blender processes (`references/rendering-and-checks.md`).

### Per character
Read `references/characters.md`. In short:
1. Collect references. If they are black and white, check colours against an official colour picture.
2. Write the character sheet in words: gaze (lid height, brow distance, catchlight or none), mouth, head angle, weight, what the hands
   do, signature marks, and one sentence on who they are.
3. Pick the body on purpose (age, body type, height, chest for adult women). Never the default by accident.
4. Build a rough version: body, clothes from the story, hair, face options, the character's own rest pose and rest face.
5. Render the sheet (front, three-quarter, back, face) and four expressions. Put it beside the references.
6. Grade each part honestly. Fix everything below "good" before the owner sees it.
7. Show it. Log what the owner says the same day.

### Per episode
| # | Step | Gate | Read |
|---|---|---|---|
| 1 | Pick the work and the arc to recap; write the script, one sentence per line | **owner approves the script** | `story-and-format.md` |
| 2 | Record or synthesise the voice; get a start and end time for every word | voice is the clock from here on | `story-and-format.md` |
| 3 | List the characters and places the script needs; build what is missing | sheets checked against references | `characters.md` |
| 4 | Plan shots against word times; one file per shot with a duration and a build function | median shot about 1.4 s | `story-and-format.md` |
| 5 | Render one still per shot at half size; check faces, framing, safe box | **owner approves the stills** | `rendering-and-checks.md` |
| 6 | Animate so each shot ends on its approved still; bake cloth and hair last | motion check at a frame step | `motion-and-cloth.md` |
| 7 | Render in split processes, encode, add glow, captions and sound | **owner approves the render** | `rendering-and-checks.md` |

Steps 4 to 7 as a whole chain have not been run yet. Steps 5 and 6 were run for single test shots.

## Checklist before showing anything
- Flat tones, razor shadow edges, no gradient or noise anywhere on the figure.
- Clothes and leather matte; bright edges only on hair, metal and the lit side.
- Eyes: a sweeping lid, never a plain circle or diamond; flat white, iris cut by the lid, corners close to level. Lashes are optional and
  one solid shape. Nose is a wedge and a dot.
- Hair is one mass with a cut edge; no loose strands.
- The character stands in their own pose with their own face, and reads as that person at thumbnail size.
- Heights differ between characters through legs, torso and arms; head size stays.
- A held prop passes through the fist; nothing extra was added that the owner did not ask for.
- Minors: flat body, fully dressed. Adults: clothed, nothing staged to sexualise.
- The picture was compared with the reference side by side, not from memory.

The full per-stage checklists are in `references/rendering-and-checks.md`.

## Working habits that paid off
- **Everything is code.** A character is a dictionary of options; re-running gives the same character. Change a value, render, compare.
- **Cache built characters on disk**, keyed by a hash of their options and the source files. A cached character loads in about a second.
- **Preview outside Blender when the maths allows it.** Lashes were tuned with a numpy preview that runs the same expressions as the
  shader, then checked on real heads.
- **Split every render** over three or four Blender processes; build characters first so parallel jobs only read the cache.
- **Planning and looking are separate from building.** Plan with the strongest model available; do the work in Blender.
- **Ask about choices the owner can judge** (which eyes, which chest option, does this feel like the character), not about technique.
  When a taste is undecided, show a sheet of options and let them pick.

## References
- [references/story-and-format.md](references/story-and-format.md) - format numbers, script shape for a recap, voice timing, shot files
- [references/style-guide.md](references/style-guide.md) - the cel shader, ink outline, rim, what "clay" and "uncanny" meant
- [references/bodies.md](references/bodies.md) - ages, builds, body types, heights, chest options, drawn muscles, the rig
- [references/clothes.md](references/clothes.md) - fitted pieces cut from the body, folds as drawn shapes, which garments get bones
- [references/faces-and-eyes.md](references/faces-and-eyes.md) - the live drawn face, expressions, mouth shapes, the eye library
- [references/hair.md](references/hair.md) - sheet hair, the house method, hair motion
- [references/motion-and-cloth.md](references/motion-and-cloth.md) - poses, acting timing, walk, speech, cape and coat follow-through
- [references/characters.md](references/characters.md) - turning references into a character; the four trials as worked lessons
- [references/rendering-and-checks.md](references/rendering-and-checks.md) - scripts, speed tricks, review checklists, open list
- [references/corrections-log.md](references/corrections-log.md) - dated owner corrections and the rule each became
