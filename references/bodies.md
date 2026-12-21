# Bodies

The owner's brief: keep the Roblox-style bodies, with a body for each age, gender and build, "kid to old people, boy to girl, fit to
unfit". Muscles are not the focus.

The characters are reshaped copies of **the owner's base bodies**: a block-style male and a block-style female mesh in six parts
(head, torso, two arms, two legs). Those files are private and not included. Any six-part block body works if you put it in the same
rest space.

## Content rule
Children and teens (baby, toddler, kid, teen) always get the flat, neutral torso and are fully dressed. The body-type, chest and muscle
options below apply to adults and elders only. The kit enforces this in code: for those four ages the options are dropped before
anything is built, and the shape multipliers for chest and hips are reset to 1. Adult figures are clothed in every sheet and shot and
are never staged to sexualise them.

## Rest space
Units are studs. The character faces -Y. Feet at z 0, hips at z 2, neck at z 4, top of the head about z 5.3. The torso spans x -1 to 1;
arms sit at |x| 1 to 2. Every garment height in `clothes.md` (hem, sleeve end, waistband) is a z value in this space. Each vertex keeps
its rest position as a mesh attribute, so shaders can draw folds, prints and muscles in coordinates that do not move with the pose.

## Ages
Multipliers applied when the rest space is mapped to the character. "Leg" and "torso" are lengths in studs; the rest are scale factors.

| Age | Leg | Torso | Width | Depth | Arm length | Arm width | Head | Stoop (deg) |
|---|---|---|---|---|---|---|---|---|
| baby | 0.46 | 0.86 | 0.60 | 0.74 | 0.72 | 0.52 | 1.04 | 0 |
| toddler | 0.78 | 1.04 | 0.66 | 0.76 | 0.94 | 0.58 | 1.08 | 0 |
| kid | 1.24 | 1.36 | 0.74 | 0.80 | 1.30 | 0.68 | 1.12 | 0 |
| teen | 1.74 | 1.74 | 0.84 | 0.86 | 1.74 | 0.80 | 1.14 | 0 |
| adult | 2.00 | 2.00 | 0.96 | 0.96 | 2.00 | 0.94 | 1.18 | 0 |
| elder | 1.74 | 1.78 | 0.86 | 0.92 | 1.80 | 0.80 | 1.16 | 13 |

The head barely shrinks with age, so small children read as children by proportion. Women: legs x0.98, torso x0.97, width x0.95, arm
width x0.92, arm length x0.97.

## Builds (all ages)
| Build | Width | Depth | Arms | Belly |
|---|---|---|---|---|
| slim | 0.88 | 0.88 | 0.84 | 0 |
| standard | 1 | 1 | 1 | 0 |
| fit | 1.04 | 1.00 | 1.06 | 0 |
| broad | 1.12 | 1.08 | 1.14 | 0.05 |
| soft | 1.08 | 1.12 | 1.04 | 0.22 |
| heavy | 1.22 | 1.24 | 1.12 | 0.52 |

## Body types (adults, plain words)
A body type picks a build and a set of girth multipliers. One smooth outline is blended through four heights (hips, waist, chest,
shoulders) with Gaussian weights, so there is never a step in the silhouette.

| Type | Build | Shoulder | Chest | Waist | Hips | Arm | Leg | Notes |
|---|---|---|---|---|---|---|---|---|
| slim | slim | 0.96 | 1 | 0.98 | 0.96 | 0.88 | 0.95 | |
| average | standard | 1 | 1 | 1 | 1 | 1 | 1 | |
| fit | standard | 1.02 | 1 | 1 | 1 | 1 | 1 | muscle lines level 1 |
| toned | standard | 1.05 | 1.03 | 1 | 1.01 | 1.04 | 1 | level 2 |
| muscular | fit | 1.13 | 1.10 | 1.07 | 1.05 | 1.14 | 1.03 | level 3 |
| thick | standard | 1.04 | 1.04 | 1 | 1.20 | 1.12 | 1.20 | men; the woman has her own outline, below |
| pudgy | soft | 1 | 1.02 | 1.22 | 1.12 | 1.08 | 1.10 | |

Women use the same words with slimmer arms and shoulders, plus six silhouette types from a body-shape sheet the owner sent:

| Type | Shoulder | Chest | Waist | Hips | Arm | Leg | Extra |
|---|---|---|---|---|---|---|---|
| pear | 0.95 | 0.96 | 0.98 | 1.19 | 0.94 | 1.15 | |
| apple | 1.02 | 1.08 | 1.27 | 1.04 | 1.06 | 0.96 | belly 0.42 |
| leggy | 0.97 | 1 | 0.97 | 1.04 | 0.90 | 0.96 | leg length x1.24, torso x0.93 |
| rectangle | 0.98 | 0.98 | 1.14 | 0.94 | 0.92 | 0.93 | |
| athletic | 1.07 | 1.04 | 1.03 | 1.05 | 1.00 | 1.06 | muscle lines level 2 |
| slender | uses slim, flat chest | | | | | | |

### The thick woman: one outline, not multipliers
The owner on the first version: "it looks a bit disconnected and doesn't capture the body type you're going for". It was built from
multipliers: wide hips on a normal waist, then a straight box for each leg. The hips stuck out like a shelf and nothing led into the legs.

The fix is one outline that runs from the ribs to the ankle, as half widths where 1 is the straight block. This is the full curve; she
uses **75 percent** of it, blended back toward the block:

| Where | chest | waist | hip | thigh | knee | calf | ankle |
|---|---|---|---|---|---|---|---|
| Half width | 0.93 | 0.75 | 1.19 | 1.20 falling to 1.10 | 0.95 | 0.92 | 0.80 |

- The widest point is at the top of the thigh, just **below** the hip joint, so hip and thigh are one curve.
- Each leg has an outer and an inner edge. The thighs touch; a gap opens only from the knee down.
- Depth follows the same idea (1.12 at the hip, 0.92 at the waist), so the side view connects too.
- Legs are 8 percent longer, shoulders and arms 0.98. The chest is a separate choice.
- Corners of the table are rounded off by averaging five nearby samples. A sharp waist reads as a dent.
- Hips and thighs share skin weights across the joint. With a hard joint, the seat stays behind as a lump when she strides.
- Same shirt, same hem height and same drawn folds as every other body, only closer at the waist. Its hem takes about two thirds of the
  thigh's movement, blended wide across the front, or it steps in the middle of a stride.
- **She has to belong to the set.** At 100 percent, with legs 30 percent longer, a cropped shirt and extra folds, the owner said "it stands
  out a bit much compared to the other body types". Judge a new body in the full lineup, between its nearest neighbours, never alone.

It is a silhouette, not an outfit: everyday clothes, neutral poses.

Rules that came from corrections:
- **Men stay near the straight block.** A waist that curved in was called "too molded" and not R6 enough. Men's torsos are pulled
  45 percent of the way back toward a straight-sided block.
- **Pick the type on purpose** for every adult character. Never the default by accident, and never tone a grown character's build down
  from the reference.

## Height
`tall` runs 0.84 to 1.25. It lengthens legs fully, torso by half the amount and arms by 70 percent; **the head stays the same size**.
The owner's correction was that a group's "heights aren't varied": make heights clearly different, through limbs and torso.

Known inconsistency: two of the four trial characters are also scaled uniformly (x1.07 and x1.04), which grows the head as well. That
predates the `tall` option and should be replaced by it.

## Chest options (adult women)
- **base** (default): the base female body's own chest, untouched. The owner: "just use the woman body" from their base files, "and
  maybe a regular flat chest".
- **flat**.
- **a, b, c, d, e, f, gg**: the base chest is taken off and one round form is added. Depths in studs: 0.09, 0.18, 0.30, 0.40, 0.48, 0.56, 0.74.
  Words map onto them: small = a, medium = c, full = d, large and top-heavy = f.

(The kit's own name for the default option is the name of the owner's base body set; it is written as "base" here.)

**Any chest goes on any woman.** Body type and chest are two separate choices: no body type implies a chest, and a number between 0.09 and
0.74 works as well as a letter. Checked as a grid of flat, a, c, d, f and gg on slim, fit, toned, muscular, thick, average and pudgy.

**Never a point.** The owner: "I meant the point at the chest". Two straight slopes meeting at the fullest place read as a point, and it
gets worse with size. From b up the profile is one curve above and below that place. Four things put a point back, so check the side view:
- Cloth drawn straight from the fullest place to the hem. Let it follow the round underside instead.
- A ridge of the base body's own chest left under the new one. Take off slightly more, a little lower.
- A wide waist setting that stretches the chest too. Scale the body first, then add the chest.
- A short, deep torso. Reduce the depth on it (the pudgy body uses about 84 percent at the largest sizes) and stop the belly adding to it.

Shape of the added form, which is what the owner approved ("I like the cups though, keep those"): a long easy slope from the
collarbone, fullest **below** the middle, a short round underside. The centre drops as depth grows (z = 3.36 - 0.24 x depth). The
brief was "round", "as if they have a bit of weight", "don't have them just pointing out", and no jiggle physics. There is no bounce
anywhere in the kit and none should be added.

Practical trap: measure how far the base chest stands off a flat front **before** clothes delete the hidden skin, or there is nothing
left to subtract. The kit ray-casts a 61 by 61 grid across the front of the bare torso once and keeps the result.

Adult women are built from the plain version of the base body, without its built-in wrap garment, so our own clothes sit straight on
the body with no ridge under them. They are still always dressed.

## Muscles are drawn, not modelled
The owner asked for references on "where muscles could be, and how they can be expressed without turning the avatar into wonky
deformations". So definition never bends the mesh:
- A script paints line maps with Pillow: red channel = drawn line, green = one flat shadow tone. One map per part (torso, arm, leg),
  per sex, per level (1 fit, 2 toned, 3 muscular).
- Each part is unrolled around its four sides in rest space and the map is wrapped on with its own UV layer, so it follows every build.
- Women get the same groups, fewer of them, rounder and lighter; the stomach reads as two soft lines before any blocks.
- Opacity by level, torso / arm / leg. Men: level 1 (.30, .26, .16), level 2 (.50, .44, .24), level 3 (.78, .70, .40). Women:
  (.28, .22, .14), (.42, .34, .20), (.62, .52, .32). Legs are always faintest: the owner said lines read "funny on the legs" and asked
  for "less opacity on muscles, especially for those with marginally less definition".

Mesh changes for muscle are tiny (a chest plate offset of 0.035 studs per unit, a 2.2 percent upper-arm swell) and can be left out.

## The rig
Ten moving joints: hips, chest, head, upper arm and forearm each side, thigh and shin each side (plus a root and two hand markers).
Elbows, knees and a waist are hidden inside the blocks. Rotations are quaternions. Skin weights are smooth blends across a joint band
(torso: hips to chest between z 2.35 and 3.15; arm: z 2.62 to 3.22; leg: z 0.72 to 1.34). Garments with moving parts add their own
bone chains (`motion-and-cloth.md`).

Skin that a garment covers is deleted from the body mesh, so nothing pokes through in motion.

## Sheets
Three sheets were rendered to judge bodies: all men's and women's types in the same tee and trousers; the six women's silhouette types
in a sports top and leggings; and the chest options front and side, once in a tee and once in a fitted top (the fitted top shows the
form with no loose cloth over it). Use the same clothes across a sheet so only the body differs.

## Checklist: body
- [ ] Age, body type, height and (adult women) chest option were chosen from the references and written in the character file.
- [ ] Minor: flat body, no body-type options, fully dressed.
- [ ] Men read as a block with straight sides.
- [ ] Next to another character, the height difference is obvious and the heads are the same size.
- [ ] Muscle lines, if any, are faint, and fainter on the legs.
- [ ] Nothing bounces.
