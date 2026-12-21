# Clothes

## The rule
Everyday clothes are **fitted solid pieces modelled like Roblox UGC**: one shell that follows the body, with a real hem, cuffs and
collar. They end at the bottom of the torso. They are neither draped nor tucked. The owner's words: "just model it as if you're making
UGC, it doesn't need to be actual fabric".

Only capes, coats, skirts, long hair and similar get moving bones. A tee, trousers, a tank top or a zip-up knit never do.

State: the direction is the owner's. The first fitted version exists and a walk test was rendered with it; the owner has not yet
signed it off.

How we got here (both steps were wrong):
1. First shirts ended inside the trousers. "I don't like how the shirts look tucked in."
2. The fix let the shirt hang loose from the ribs. "You just made the shirt loose." Loose cloth was the wrong reading of "not tucked".

Clothes come from the story being recapped. The owner's base files include outfits; those were not asked for and are not used.

## Cut from the body
Every garment is made in the base body's rest space (`bodies.md`), then reshaped together with the body. That is why one shirt
definition fits a toddler and a heavy adult. The basic operation, a "shell":

1. Copy the faces of a body part (torso, arm or leg).
2. Smooth the copy sideways only (6 passes; 12 on an adult woman's torso so the cloth bridges rather than clings).
3. Push it out along the normal by a small offset.
4. Cut it at a top and bottom height.
5. Give it thickness (about 0.045 studs for a shirt) so the hem and cuff have an edge you can see.
6. Add the ink hull (`style-guide.md`).
7. Record which z range it covers, so that skin is deleted from the body.

```python
def shell(part, z0, z1, off, material, smooth=6, thick=.045):
    mesh = copy_faces(body[part]); smooth_xy(mesh, passes=smooth)
    for v in mesh.verts: v.co += v.normal * off
    cut(mesh, below=z0, above=z1); solidify(mesh, thick)
    cover[part].append((z0, z1)); return outlined(mesh, material)
```

Typical offsets from the skin, in studs: tee 0.062, trousers 0.045, tank top 0.035, jacket 0.125.

## The fitted tee, as numbers
| Value | Meaning | Default |
|---|---|---|
| sleeve | z where the sleeve ends (arms hang from 4 down to 2) | 3.40, just over a quarter of the arm; about 2.1 long |
| hem | z of the bottom edge; 2.0 is the bottom of the torso | 2.0 |
| size | regular, over or under; sets hem, sleeve and how straight it hangs | regular |
| fit | 0 skin close, 1 straight box | 0.38 |
| off | offset from skin | 0.062 |

What makes it read as a made garment rather than paint:
- A raised band 0.10 high at the hem and 0.09 at each cuff. The band **is** the edge of the cloth.
- A ribbed collar ring, and one clean drawn shadow under the chin.
- The lower edge keeps its own width instead of following the waist in, by the `fit` amount. That is "over the waistband, not tucked,
  not draped": it does not cling, and it does not hang free either.
- Shoulder seams and one short pull line at each armpit when `lines` is set. Nothing else.

Trousers: a seat shell from z 1.9 to the rise (2.40 default) plus two leg shells down to the ankle height. A sports top is a tank with
its hem at about 2.8 to 2.9.

## Folds are drawn
- Coloured cloth: automatic flat wedges from the shader (`style-guide.md`).
- White or plain cloth: the wedges look like stains. Use a few explicit crease lines instead: thick at the pull point, thinning to
  nothing, placed at armpits, hem and sleeves.
- Skirt overlaps and robe folds: flat shapes lying on the cloth, passed in as a list of marks (angle, height, width, colour).

## Prints
Draw the print as a transparent PNG (Pillow, flat ink, like a cheap novelty tee) and project it onto the front of the chest in rest
coordinates. Because it is mixed into the base colour **before** the lighting step, the print takes the same shadow as the cloth.

```python
tee(col='#f1efea', art=(png_path, x0, x1, z0, z1))     # e.g. x -.80 to .80, z 2.30 to 3.63
```

## Garments that move
A garment gets bones only if it hangs free of the body:

| Garment | Bones | Pinned at |
|---|---|---|
| cape | 4 chains of 3 across the width | top 10 percent stays on the chest |
| skirt, coat tails, apron | 6 chains of 2 around the waist | top 22 percent stays on hips or chest |
| scarf ends, sashes, bows | 1 chain per free end | at the knot |
| long hair, braid, ponytail | see `hair.md` | at the scalp |

Weights fade in down the length, so the top of the garment is rigid and only the free part swings. The swing itself is baked after
acting (`motion-and-cloth.md`). A long coat is a fitted jacket body plus tails built like an open skirt: the body stays solid, the
tails move.

## Full outfits used in the trials
- **Long leather trench over a zip-up knit**: wide pointed collar over notched lapels, epaulettes, cuff straps, slit pockets, pale
  stitched edges; ribbed stand collar to the jaw with a metal zip pull. Leather stays matte.
- **White novelty tee, dark trousers, straw sandals**: crew neck, seam and pull lines, a projected print.
- **Long closed robe**: crossed collar over a coloured under-layer, broad sash with a flat bow in front, wide lined sleeves, the lining
  showing along the overlap.
- **Fighter's tunic and wide pleated trousers**: covered from neck to ankle, corded sleeves, rope belt.

Lessons:
- Cloth and leather: no specular, dim rim. The first trench was "a bit too shiny".
- Keep braids, sashes and props from hiding the figure when the reference's build matters.
- Do not add gear because one reference shows it ("just give him one sword").
- A collar scale option raises or lowers everything above the neck line together; set it per character so high collars meet the jaw.

## Checklist: clothes
- [ ] Each piece has a visible hem, cuff and collar edge with thickness.
- [ ] A regular shirt ends exactly at the bottom of the torso. A short sleeve covers just over a quarter of the arm, the same on every body.
- [ ] No everyday garment has bones. Capes, coat tails, skirts and scarf ends do.
- [ ] No skin shows through at shoulders, waist or knees in the walk test.
- [ ] Matte. No light patches.
- [ ] Clothes come from the story, not from stock.
- [ ] Minors are fully dressed; adults are covered as the story's setting would dress them.

## Shirt sizes
The owner: "The shirt fit should stop at the bottom of the torso unless an oversized/undersized shirt", and t-shirt sleeves "should be at
about a quarter of the arm".

| Size | Hem | Short sleeve ends | Share of the arm | Hangs straight |
|---|---|---|---|---|
| regular | 2.00, the bottom of the torso | 3.40 | 30 percent | 0.38 |
| over | 1.71, onto the thighs | 2.93, about the elbow | 53 percent | 0.62, slightly loose |
| under | 2.30, at a high waistband, no skin showing | 3.56 | 22 percent | 0.06 |

Pick a size on purpose; a big, careless character suits an oversized tee. Do not set the sleeve per body: muscular bodies once had
shorter ones and they read as cap sleeves.

## Keep the cloth plain
- No seams, pulls or fold wedges painted on shirts, hoodies, knitwear or dresses. A mark placed for a flat front slides off its seam and
  floats across the chest as soon as the body has one, or turns. Only the collar shadow, hem and cuffs are drawn.
- Under each short sleeve and shorts leg, put one even strip of the skin's shadow tone, about 0.10 high. The lamp's own shadow there is
  thin and ragged, and shadow settings do not cure it.
- Heavy coats keep their few large folds.

## On a body with a drawn waist
The shirt keeps the usual length, hem and folds and drops 70 percent of its straight-hanging allowance times the curve, so it closes on the
waist. A cropped version with its own folds made one body look like it came from another set. Trousers are plain, with no automatic fold marks.
