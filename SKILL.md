---
name: in-this-town-recaps
description: Workflow, style rules and measured values for making "In this town..." vertical story shorts (9:16, narrated) that recap manga, manhwa, novels and other media, animated in Blender with Roblox-style block bodies and a flat anime cel look. Use when the user wants to make or continue one of these recap shorts in Blender, build a recap character from reference pictures (body type, fitted clothes, drawn face and eyes, sheet hair), set up the cel shader, write or tighten a recap script, prepare it for an AI voice (tone tags, speakers, pauses), direct and criticise a scene or fight, animate acting, lip sync, capes or hair, place sound, render stills and clips quickly, or check work against the owner's logged corrections. Not for the Roblox Studio version of the format.
---

# "In this town..." recap shorts in Blender

Narrated vertical shorts that recap a story the owner has read. Characters are Roblox-style block bodies, drawn in a flat TV-anime cel
look, built and animated entirely by Python in Blender. This skill records the approach, the values that were tuned, and every
correction the owner gave, so the next session starts where the last one stopped.

Status, stated plainly: the look is approved, and one full part has been scripted, voiced, animated, captioned and mixed (106.5 s). A second
part has its main fight approved and is cut as a whole film, waiting for its voice and the owner's verdict. Nothing has been published from this repository. Parts marked *in test* or
*in progress* are not approved.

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
6. **Approval order: script, then stills or a short test, then render.** Do not build an episode on an unapproved script.
7. **Log every correction the same day** in `references/corrections-log.md`, as the owner's words plus the rule it becomes.
8. **Never work in the owner's open Blender window.** Start separate background Blender processes.
9. **Never patch a rejected clip into a new cut.** Build the shot that was asked for.
10. **Keep this skill alive.** When something passes or changes, update the guide it belongs to the same day: merge, replace or delete the old
    rule instead of adding a second one. That covers script, cohesion and process as much as animation.

## What is settled and what is not
| Area | State |
|---|---|
| Block bodies for six ages, body types for adults | approved direction, values in `references/bodies.md` |
| Flat cel shader, ink outline, rim | approved (first character, night river still) |
| Sheet hair, drawn nose and mouth, base flat eyes | approved |
| Lower, weighted chest options for adult women | approved as options; the base body's own chest stays the default |
| Fitted "UGC-style" everyday clothes | direction given by the owner; first version built, not yet signed off |
| Eye library (lid shapes, lashes, pupils) | test run; bare, natural, winged, doll and feather lashes approved, the rest waiting for the owner |
| Hair motion (only in fast movement or wind) | in use in the finished part |
| Captions (fixed, centred, popping with the word) | approved |
| Script shape, narrator, refrain | from the owner's notes on two scripts, `references/story-and-format.md` |
| Voice script layout, how the narrator speaks | from the owner's notes; tone tags *in test* until a take is judged, `references/voice-acting.md` |
| Directing a scene, splits in black and white, liquid powers, the draw | approved for now on the fourth version of one fight ("always room for polish"), `references/directing.md` |
| Arms that slide off the shoulder, flowing motion, planted feet | in the approved fight, `references/motion-and-cloth.md` |
| Sword sounds | approved; sounds for powers and places in the approved fight, `references/sound.md` |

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
| 1 | Read the source part, list what happened, mark gaps | owner corrects the list | `story-and-format.md` |
| 2 | Write the script; run the freshness and cohesion checks; cut something | **owner approves the script** | `story-and-format.md` |
| 3 | Voice script with tone tags; voice recorded; a start and end for every word. The recording is now the script | owner likes the take; voice is the clock | `voice-acting.md` |
| 4 | List characters and places; build what is missing | checked against enlarged pages | `characters.md` |
| 5 | Write the direction, shot by shot; a second reader attacks it; revise | every shot has one sentence | `directing.md` |
| 5b | Rate every beat 0 to 5 and give it one whole row of the table | no peak with a resting face | `intensity.md` |
| 6 | Block: two dozen small frames per shot on one sheet; fix staging | contacts and faces readable | `directing.md`, `motion-and-cloth.md` |
| 7 | Show stills or a short test of the hardest scene | **owner judges direction and quality** | `rendering-and-checks.md` |
| 8 | Full render in split processes, drawn layer, captions, sound | watched once at speed, once frame by frame | `directing.md`, `sound.md` |
| 9 | Show it; log the reply; update the guides | **owner approves the render** | `corrections-log.md` |

Spend the most animation on one beat per part, and keep the rest simple and clean.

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
- [references/story-and-format.md](references/story-and-format.md) - what a recap is, script, freshness, cohesion, format numbers
- [references/voice-acting.md](references/voice-acting.md) - laying out a script for an AI voice, directing tone, testing takes, word times
- [references/directing.md](references/directing.md) - planning and criticising a scene, action, black and white splits, liquid powers, cuts
- [references/sound.md](references/sound.md) - placing and mixing effects, giving a power its own acoustic
- [references/style-guide.md](references/style-guide.md) - the cel shader, ink outline, rim, what "clay" and "uncanny" meant
- [references/bodies.md](references/bodies.md) - ages, builds, body types, heights, chest options, drawn muscles, the rig
- [references/clothes.md](references/clothes.md) - fitted pieces cut from the body, folds as drawn shapes, which garments get bones
- [references/faces-and-eyes.md](references/faces-and-eyes.md) - the live drawn face, expressions, mouth shapes, the eye library
- [references/hair.md](references/hair.md) - sheet hair, the house method, hair motion
- [references/intensity.md](references/intensity.md) - read before animating a beat: which face, smear, camera, timing and effect its intensity asks for
- [references/motion-and-cloth.md](references/motion-and-cloth.md) - poses, acting timing, walk, speech, arms, sword leaps and cuts, cape and coat follow-through
- [references/characters.md](references/characters.md) - turning references into a character; the four trials as worked lessons
- [references/rendering-and-checks.md](references/rendering-and-checks.md) - scripts, speed tricks, review checklists, open list
- [references/corrections-log.md](references/corrections-log.md) - dated owner corrections and the rule each became
