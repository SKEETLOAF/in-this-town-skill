# Faces and eyes

The owner's requirement: faces "able to be animated, especially for lip syncing and expressions".

## A face drawn live by the shader
There is no face texture and no face geometry. The front of the head has a UV layer where x and y run from -1 to 1, and the material
draws every feature there with distance maths. Each feature is controlled by a number, each number is a custom property on the rig,
and a driver copies it into the material. So a face is keyed like any other animation, and expressions blend instead of popping.

Building blocks:

```python
def seg(px, py, ax, ay, bx, by, r, r1=None):
    """Distance to a tapered stroke from a to b: radius r at a, r1 at b. Below 0 is inside."""
    dx, dy = bx - ax, by - ay; qx, qy = px - ax, py - ay
    h = clamp((qx*dx + qy*dy) / (dx*dx + dy*dy))
    ux, uy = qx - h*dx, qy - h*dy
    return sqrt(ux*ux + uy*uy) - (r + h * ((r1 if r1 is not None else r) - r))

def below(v, edge, soft=.012):          # anti-aliased "v < edge"
    return clamp((edge - v) / soft + .5)

color = mix(color, INK, below(seg(x, y, ...), 0))      # paint one stroke
```

In Blender each operator is a Math node. A small wrapper class with `__add__`, `__mul__`, `.abs()`, `.max()` and so on lets the face
be written as ordinary expressions that build the node tree. Add the drivers **last**: wiring a tree that already has drivers is slow.

Mirror once: work with `ax = abs(x)` and a sign, and pick left or right values with a mask, so both eyes come from one description.

## The controls
Twenty-six properties, each with a default and a range:

| Group | Properties |
|---|---|
| Lids | `open_L`, `open_R` (0 shut to 1.25 wide), `cheek` (lower lid pushed up by a smile), `lid_slant` |
| Eyes | `eye_size`, `pupil`, `look_x`, `look_y` |
| Brows | `brow_L`, `brow_R` (height), `brow_ang`, `brow_arch` |
| Mouth | `mouth_w`, `mouth_open`, `smile`, `skew`, `mouth_x`, `teeth`, `grit`, `clench`, `tongue` |
| Marks | `blush`, `tear`, `sweat`, `gloom`, `glow` |

Expressions are just dictionaries of these (neutral, smile, happy, laugh, smug, bored, sad, cry, angry, furious, shock, scared,
suspicious, determined, evil, love, sleepy, embarrassed, trance, wince). Example values:

```python
angry = dict(brow_ang=.85, brow_L=-.55, brow_R=-.55, smile=-.55, lid_slant=.7, open_L=.8, open_R=.8, pupil=.8)
shock = dict(open_L=1.25, open_R=1.25, eye_size=1.22, pupil=.38, brow_L=.85, brow_R=.85, mouth_open=1, mouth_w=.62)
```

A stock list is a starting point. Each recap character gets its own rest face and three or four named faces of its own
(`characters.md`).

## Anger that belongs to him
A stock "furious" (round eyes, a small oval of ruled teeth) was sent back as not fitting the character. Look up how the author draws this
person angry before using any strong face. For a restrained fighter that meant `clench`:
- **Eyes narrower, not wider.** Lids pressed flat onto small irises (`open` .56 to .70, `pupil` .55 to .64), brows thick, steep and almost
  touching the lids, two or three short creases between the inner brow ends, not on the forehead.
- **Mouth**: a wide, squared slit, barely parted, a little lopsided. One plain band of upper teeth, a slightly darker band below, dark
  corners. No lines between teeth: they read as piano keys at phone size.
- **Chin down**, so he glares from under the brow. A low camera already lifts the chin; take about 10 degrees off the head.
- **Play it**: widest on the hit, jaw set about four frames later, held for eight, then calm over seven. Calm faces must switch `clench` off.

## The approved flat features
- **Eye**: black lid stroke, flat white with one flat lid shadow, iris cut off by the lid, two flat iris tones, one small highlight (or
  none), a bare lower line under the outer part only.
- **Nose**: one tiny flat wedge and a dot. A grown man can have a flat bridge wedge and two nostril ticks instead. Nothing modelled.
- **Mouth**: one line when shut, a flat dark shape when open, flat teeth and tongue inside.
- **Brow**: one tapered stroke. Thickness, length, bluntness, height above the lid and slope are per character.
- **Shut means shut**: at `open = 0` the lids meet with no slit of white; a small `cheek` value keeps the gentle downward curve of a
  smiling closed eye.
- **Scars**: a pale gash with a darker edge, tapered and uneven, with small pucker ticks where it healed. Never an icon.

Per-character static options, with the ranges used so far: eye height 0.60 to 1.32 (higher is rounder and younger), eye width 0.92 to
1.10, iris radius 0.78 to 1.24, lid stroke weight 0.42 (thin, grown man) to 1.25, highlight 0 or 1, brow thickness 0.70 to 2.15.

## Small children
The owner on an early baby: "The baby's eyes aren't very baby, these look eerie." A `young` value (0 adult, about 0.45 child, 1 baby)
blends every eye constant: big round dark irises, almost no white, no lash wing, no crease, eyes low and wide on the face, tiny soft
brows, a permanent faint cheek blush. Never reuse the adult almond eye on a small child. Minors also cannot receive the heavy-lidded
adult eye preset; the code swaps it for the soft one.

## Mouth shapes for speech
Seven shapes, each only an opening and a width, so any expression can talk:

| Shape | Open | Width | Letters |
|---|---|---|---|
| rest | 0 | 0.85 | m, b, p |
| a | 0.85 | 1.05 | a |
| e | 0.42 | 1.25 | e, i, y |
| o | 0.72 | 0.58 | o |
| u | 0.38 | 0.42 | u, w |
| f | 0.20 | 0.95 | f, v |
| l | 0.50 | 0.90 | l, t, d |

A word becomes shapes by walking its letters, skipping a silent final "e" and merging repeats; the shapes share the word's duration
equally. Each shape fades in and out over 0.06 s and starts 0.05 s early. This is spelling-based, not phonetic: good enough for block
faces at this size in one talking test, untested on a human voice.

## Baking the face track
One pass per character writes keys for every property, layering in this order: expression blends (smoothstep over 0.12 s by default),
eye darts (0.09 s), blinks, then speech on top. Blinks are random every 1.6 to 3.6 s with an occasional double (15 percent), last
0.17 s (0.06 closing, 0.11 opening), and are skipped while the eyes are wide or glowing. Keys are written only when a value changes.

## Eye tilt: keep it small
The owner, after a sheet of eye types: "you always make eyes tilt down, some eyes can be neutral or tilt up, some piercing ... and
others softer or cute", then, on the next sheet, that the tilt was too extreme and read as a caricature: "Ease them a bit."

Rule: vary eyes through **lid line, iris size, lashes and brows**. Tilt stays tiny in both directions. In the base eye, whole-eye tilt
is clamped to 0.10 and outer-corner lift to 0.035 in code, and the presets use far less (0.015 to 0.045).

Base presets (the kit's `eyes=` option): neutral, upturned, downturned, piercing, a heavy-lidded one, soft, cute. They set tilt, lift,
eye height, iris size, lid weight, how far the lid rests down, and brow slope.

## The eye library (test run; five lash styles approved)
The owner asked for "various sets of eyes and the ones with detailed kinda anime art lashes", as "just a test run". On the sheets:
"There should be eyes, and then optional lash variants", and not every eye should "feel feminine". Existing characters keep their first
eyes until the owner picks.

Three independent choices per character: lid shape, lashes, pupil. A character with no lash choice gets a bare lid.

### Lid shapes
Named by mood: energetic, dreamy, sassy, bold, unbothered, soft, hungry, doe, almond, tired, stern, sharp, keen, glare, hooded, narrow.
The masculine sheet is keen, stern, glare, hooded, narrow, unbothered, tired and energetic with a bare or heavy lid, a brow about twice
as thick and an iris 8 percent smaller. It is the same eye maths, so any shape can go on anyone.

Reference sheets pair each mood with a circle, a box, a triangle or a diamond. **That is the idea behind the eye, never its outline.**
The first version drew the outlines literally and the owner said some "just look like shapes rather than stylized eyes shapes". What
fixed it, for every shape:
- The upper lid climbs fast from the inner corner, peaks early (u about -0.2 to 0.3), then sweeps long and slow to the outer corner.
- The lower lid is shallower, lowest past the middle, with a straight run down from the inner corner.
- The iris is taller than wide, tucked under the upper lid and resting on the lower one. Only a predatory eye shows white all round.
- The lower line is inked only on the outer half. The inner half is left open.
- Corners never close on both sides at the same height with the same curve. Symmetry is what makes it read as geometry.

Each shape is two outlines given as points in the eye's own space, u from -1 at the inner corner to +1 at the outer, v in eye heights,
plus width, height, iris scale, brow slope and height, and the gap of the crease above the lid:

```python
almond = dict(up=[(-1, -.10), (-.78, .34), (-.35, .78), (.1, .86), (.55, .66), (.85, .34), (1, .08)],
              lo=[(-1, -.10), (-.6, -.38), (0, -.58), (.45, -.56), (.8, -.30), (1, .08)], iris=1.14)
stern  = dict(up=[(-1, -.08), (-.72, .14), (-.2, .36), (.35, .46), (.78, .36), (1, .06)],
              lo=[(-1, -.08), (-.55, -.40), (.05, -.52), (.55, -.46), (.86, -.20), (1, .06)],
              w=1.06, h=.94, iris=1.0, brow=(.19, .085), fold=.20)
```

The outlines run through a smooth curve node. The lid blends between the lower outline (shut) and the upper outline (open) with the
`open` property, so every shape blinks.

**Corner heights stay close to level** (about 0.22 eye heights apart at most, which is a few hundredths of the face). Attitude comes
from the lid line, the wing, the iris size (0.82 hungry to 1.46 doe) and the brow.

### Lash styles
Approved as drawn: **bare, natural, winged, doll, feather**. Redrawn after feedback, not yet signed off: manga, full, under. Heavy is a
thick lid with no wing, for men.

The rule from the owner: "outline the lash and then fill, I don't want the wispy look on every lash". So a lash set is **one solid
shape**: the lid stroke, the wing and a few broad points merged before colouring, outlined in ink, then filled. Never loose hairs, never
teeth hanging into the eye. If a style looks messy, use fewer and wider points.

| Style | Lid inner / mid / outer | Wing length, rise | Upper points | Lower points |
|---|---|---|---|---|
| bare | .011 / .020 / .024 | almost none | none | none |
| heavy | .020 / .032 / .036 | none | none | none |
| natural | .010 / .024 / .034 | .064, .026 | 2 near the outer corner | 2 |
| winged | .008 / .026 / .046 | .125, .058 | 1 | 1, dark corner |
| doll | .011 / .026 / .034 | .060, .030 | 6, fanned -26 to 50 degrees | 4 |
| feather | .024 / .040 / .048 | .115, .050 | 4 broad | 3 broad, pale fill |
| manga | .011 / .034 / .050 | .100, .034 | 2 very broad, plum fill | 2 broad, dark corner |
| full | .013 / .030 / .040 | .080, .038 | 5 broad | 3 broad |
| under | .010 / .024 / .030 | .044, level | none | 3 broad, dark corner |

The wing is a wedge between two bowed lines that starts halfway along the lid, hollow on top so it flicks. A straight wedge looks like a
shark fin.

One lash is a curved spike, wide at the root and a needle at the tip:

```python
def lash(px, py, lean_deg, length, half_width, curl):
    c, s = sin(radians(lean_deg)), cos(radians(lean_deg))
    t = px*c + py*s                         # distance along the lash
    k = clamp(t / length)
    v = px*s - py*c - t*t*curl              # distance across, bent by the curl
    return max(abs(v) - (1 - k) * half_width, -t - half_width*.6, t - length)
```

Lashes ride on the lid: each root is evaluated at the lid's current height, so they travel with a blink, and they are clipped at the lid
edge so no root shows inside the eye. Below about a fifth open the upper lashes flip and hang down over the cheek and the wing collapses
into a short tail; without that the wing turns into a black wedge halfway through every blink. The lid stroke, wing and upper
lashes are merged into **one ink shape** (a minimum of distances) before colouring, so there are no seams between them. In Blender the
lash is a node group reused per lash, which keeps the tree small.

**Pupils**: round, slit, ring, target, hollow, star, spark, cross, heart, square, flower, goat, none. Each is one distance field inside
the iris; the star-like ones fold the angle into one sector and test against a single edge. Iris detail (a bright lower crescent with
cut rays, a dark cap, an ink ring) can be switched off for flat graphic eyes.

### How lashes are tuned
Rendering a face in Blender to judge one lash takes tens of seconds. So the eye maths was written against a tiny interface (add,
multiply, min, max, abs, sqrt, sin, clamp, "below"), and a preview script supplies a **numpy** class with the same interface. The same
function then draws an eye card as an array in well under a second.

```python
class X:                                   # numpy stand-in for the node wrapper
    def __init__(s, v): s.v = np.asarray(v, float)
    def __add__(s, o): return X(s.v + val(o))
    def max(s, o):     return X(np.maximum(s.v, val(o)))
    def below(s, e, soft=.0066): return X(np.clip((val(e) - s.v) / soft + .5, 0, 1))
    ...
# inject it as the module the eye code imports, then call the very same draw() function
```

Method:
1. Tune lash numbers in the numpy preview until the card matches the intent.
2. Render the same set on flat cards in Blender (twelve cards split over four processes) to confirm the node version agrees. The one
   known difference is the lid curve: Blender's automatic curve handles are imitated in numpy with a monotone cubic.
3. Check on real heads, at shot size, with a blink and two expressions. A lash that looks right on a card can clog at 1080 wide.
4. Show the owner a labelled sheet and let them pick.

Sheets made so far: twelve lid shapes, eight masculine ones, eight lash styles, twelve pupils, a four-step blink, and eight real heads
with seven expressions each (rest, half shut, shut, happy, laughing, angry, shocked). The heads sheet is what exposed the blink wedge;
the cards had hidden it.

## Checklist: face
- [ ] Two flat iris tones, one small highlight or none, iris cut by the upper lid.
- [ ] Eye corners close to level. The character's attitude survives with tilt set to zero.
- [ ] Nose is a wedge and a dot. No shading on it.
- [ ] Eyes shut fully; lashes follow the lid; checked at 60, 30 and 0 percent open, not only open and shut.
- [ ] The eye outline is not a circle, box, triangle or diamond.
- [ ] Lashes are one filled shape. On a man, the lid alone does the work.
- [ ] Rest face and three or four named faces rendered side by side; each reads at thumbnail size.
- [ ] A small child has the child eye, not a scaled adult eye.
- [ ] Talking test: mouth closes on m, b, p; expression holds while talking.
