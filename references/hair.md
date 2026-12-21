# Hair

## The house method
The owner wants new hair in the same style as the stock hairs that come with their base bodies: big swept masses with painted strands
and pointed tips, clean, no noisy speckle. Their correction on the first attempt at a recap character:

> "The hair looks like a wet mop, too many loose strands rather than following the method."

So: **continuous faces first, broad planes, points cut out of the edge. No separate strands.** One solid mass with a clean jagged
silhouette and a few big locks.

Stock hairs from the owner's files may be used on background characters. Recap characters get their own hair, built with the pieces
below. (Those stock hair files are private and not included.)

## Pieces
All positions are in head rest space: the head is centred near (0, 0.04) and runs from about z 4.1 to 5.3; angles go round the head
with -90 degrees at the face.

| Piece | What it makes | Use for |
|---|---|---|
| cap | a scalp shell, hairline high over the face and lower round the sides and back | under everything; alone it is a buzz cut |
| tier | a ring of hair between two elevations whose edge is cut into n broad points flying outward | spiky and choppy hair |
| rise | hair growing up off a straight hairline: roots on the forehead, points at the top | upswept fringes |
| panel | a fringe sheet whose cut edge is a list of (angle, height) points; the ends stay vertical, so a notch stays square | bangs with a designed outline |
| drape | planes that run unbroken from the parting to a cut edge | sleek long hair |
| gather + stream | hair combed off the face to a tie, then a few broad planes round a swinging path | ponytails |
| plait | fat lobes folding left and right over each other along a path | a thick braid |

Each point of a tier is two flat-reading planes meeting at a ridge (a valley line, a ridge line, a valley line), closed underneath
back onto the head so it is a solid wedge and not a flap. Widths, lengths and the ridge position get a little random variation from a
seed tied to the character's name, so the same character always gets the same hair.

```python
# spiky crop: three tiers of broad points, hair rising off the hairline, two cut fringe panels
tier(d, e0=62, e1=28, n=7, ln=.34, out=1.0, up=.2)      # crown
tier(d, e0=40, e1=6,  n=9, ln=.30, out=1.0)             # sides and back
rise(d, n=5, a0=-150, a1=-30, ln=.30)                   # off the forehead
panel(d, [(-140, 4.72), (-118, 4.60), (-100, 4.86)])    # left fringe; the gap to the right panel is the notch
```

(The numbers in this snippet are illustrative, not the tuned values of a trial character.)

## Lessons
- **Short hair**: two close tiers at the sides, bulk on top. More layers than that look like stacked paper.
- **Sleek long hair**: use drape so every plane runs from the parting to the cut edge and no second "bowl" line crosses the crown. Use
  tiers only for spiky or choppy hair.
- **Braids and ponytails**: keep the path about 0.2 studs in front of the body surface or it sinks into the robe.
- **Do not let a braid hide the figure** when the build matters to the likeness.
- **Signature outline first**: a square notch between two fringe panels, a widow's peak, sideburns to the jaw hinge. These are what
  make the hair read as that character at thumbnail size.

## Shading
Hair uses the cel material (`style-guide.md`) with a strand layer drawn from a per-vertex coordinate (across the lock, along the lock,
and where the highlight band sits):
- dark grooves between strands and a few fine lines, all hard-edged;
- one hard highlight band across each lock, breaking up toward the tips;
- slightly darker ends;
- an optional colour glint (`sheen=(r, g, b)`) for blue-black or red-black hair.

A per-vertex tone value varies each lock by a few percent so neighbours separate without an outline between them. The ink outline's rim
is at full strength on hair, which is where the backlit glow comes from.

## Hair motion (in progress)
The owner: hair should be "able to be animated as well, but not like too much. Just if there's high speed movement or wind, it can have
a little effect and weight."

Rule: hair is still in a walk or a talk. It leans back in a sprint, a dash or strong wind, with a little weight, then settles. Never
floppy.

Two mechanisms. Tested on three characters in one clip (sprint, hard stop, wind gust); the owner has not signed off the numbers:

**Long hair, braids, ponytails** carry bone chains down their length (3 or 4 bones) and use the same follow-through as capes
(`motion-and-cloth.md`), with stiff settings: stiffness 0.15, damping 0.80, gravity 0.010. A braid or tail is weighted so the first
third stays with the head.

**Short and medium hair** gets four "sway" bones on the head (back, front, left, right). The scalp is not weighted to them at all; the
tips are, with the front at less than half strength so a fringe never lifts off the face much. Per frame:

```python
air   = lerp(air, wind * 11 - head_velocity, .5)        # air moving past the head, smoothed
amount = 1 - exp(-max(0, speed(air) - CALM) * 2.4)      # nothing below the calm speed
target = direction(air) * amount * MAX_LEAN             # per sway bone, only if the air pushes it outward
vel = (vel + (target - lean) * .115) * .76; lean += vel # a soft, well-damped spring: weight, then settle
```

with `CALM = 0.24` studs per frame (about 7 studs per second, faster than a walk) and `MAX_LEAN = 24` degrees. A small noise term
(plus or minus 22 percent) keeps it from looking mechanical.

Very short, buzzed and tight curly hair gets no sway bones: moving it reads as a loose helmet. No story shot uses hair motion yet.

## Checklist: hair
- [ ] One mass. Count the loose strands: zero.
- [ ] The silhouette alone identifies the character.
- [ ] No more than two layers at the sides of short hair.
- [ ] Flat tones, one hard highlight band, no speckle.
- [ ] Long hair sits in front of the body, not inside it, in the rest pose and in the walk.
- [ ] In a walk the hair does not move. In a dash it leans a little and settles (how quickly is still being tuned).
