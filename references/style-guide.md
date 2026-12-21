# Style guide: the flat cel look

Approved on the first trial character in a night river still. The owner's words for what they want: a "clean cel shade look with a
backlight", "inspired by anime and manhwas for art style and texture".

## The rules
- One flat tone plus one hard shadow per surface. No gradient inside a tone, no noise, no soft shadow edge.
- Folds are flat dark wedges and drawn lines. Never sculpted lumps.
- An ink outline around every form. On the backlit side the outline itself turns bright: that is the rim.
- Cloth and leather are matte. Shine needs a reason in the scene (wet, metal, a lamp right there).
- Bright edges are saved for hair, metal and the lit side.
- Every shot has a backlight.

## Two failure words the owner used
**"Clay"**: gradients inside a tone, soft shadow edges, lumpy sculpted folds, noise blotches. Fix: threshold the light, draw the folds.

**"Uncanny"** (eyes and nose): realistic lids, eye bags, glossy gradient irises, a shaded 3D nose, a closed smile. Fix: the flat
TV-anime eye and a nose made of one wedge and a dot (`faces-and-eyes.md`).

## How the shader works
The renderer is EEVEE with the Standard view transform, so colours come out as written. Each material is an emission shader fed by a
small node tree that does its own lighting:

1. A white diffuse BSDF goes through Shader to RGB. Its brightest channel `V` is "how lit is this point".
2. A hard step on `V` between 0.200 and 0.208 gives a mask `k`: 1 in light, 0 in shadow, with an edge about one pixel wide.
3. Shadow colour is the base colour times a scene-wide shade tint; light colour is the base times the light's hue, lifted toward white.
4. Rim: a step on facing ratio (0.80 to 0.81) times a step on "normal points toward the backlight" (0.10 to 0.12), times a per-material
   strength, adds the scene's rim colour.
5. Distance fog mixes toward a scene colour between a near and a far distance.

A smoothstep with a tiny gap is what makes the edge "razor" without aliasing:

```python
def step(x, a, b):                 # a and b almost equal: a hard edge one pixel soft
    k = clamp((x - a) / (b - a)); return k * k * (3 - 2 * k)

lit   = step(V, .200, .208)                              # the one shadow edge
rim   = step(1 - abs(dot(N, I)), .80, .81) * step(dot(N, rim_dir), .10, .12)
color = base * mix(shade_tint, light_hue, lit) + rim_color * rim * rim_strength
```

Scene-wide values live as custom properties on the scene and are read in every material through a view-layer attribute node, so one
call re-lights everything:

```python
look(scene, shade=(.42, .40, .60),      # what a surface keeps in shadow (a cool tint)
            rim=(0, 0, 0),              # backlight colour; (.50, .80, 1.05) for the moonlit still
            rim_dir=(.3, 1, .5),        # where the backlight comes FROM
            key_dir=(-.4, -.7, .6), fog=(.1, .1, .2), fog_at=(60, 200))
```

Per material kind, three numbers: a faint wash, a specular strength, a rim strength.

| Kind | Wash | Specular | Rim |
|---|---|---|---|
| cloth, coat | 0 | 0 | 0.35 |
| leather | 0 | 0 | 0.30 |
| skin | 0 | 0 | 1.0 |
| hair | 0 | 0 | 1.15 |
| metal | 0.03 | 0.9 | 0.8 |
| gem | 0 | 1.2 | 0.8 |
| stone | 0.10 | 0 | 0.3 |
| wood | 0.06 | 0 | 0.3 |

Cloth and leather have zero specular on purpose: the first cel pass was called "a bit too shiny" and "obnoxiously shiny without
reason". Skin shadow is warmed (shade tint times about 1.42, 1.06, 0.92) so shadowed skin does not go grey.

## Folds on cloth
Drawn in the shader, in the garment's rest coordinates, so they do not swim when the body moves: two stretched noise fields with zero
detail, thresholded hard, biased so the wedges are wide at the hem, cuff or shoulder and run out to a point. They darken the base by
about 20 percent on cloth and 34 percent on coats. On white or plain shirts these automatic wedges read as stains: switch them off and
draw a few explicit seam and pull lines instead (`clothes.md`).

## The ink outline
The classic inverted hull, built into the mesh rather than added as a modifier:
1. Duplicate the mesh, push every vertex out along its normal by about 0.011 to 0.013 studs, flip the faces.
2. Vertices that share a position share one averaged direction, so the line never splits where planes meet.
3. Give the copy an ink material with backface culling on.
4. The ink material adds the rim colour where its (flipped) normal faces the backlight, with a step at 0.60 to 0.64.

```python
ink = dark_ink + rim_color * step(-dot(N, rim_dir), .60, .64) * rim_amount
# rim_amount: 1.0 on hair, 0.38 on clothes and everything else
```

So on the moon side the black line becomes a bright line, and on the other side it stays ink. This is the "backlight is the outline"
rule and the reason hair edges glow while clothes only get a dim edge.

## A cleaner shadow on fitted tops
On the front of an adult woman's top, cast self-shadow made a ragged patch under the chest. The fix (`clean=True` in the kit) shades
that region by form alone: the dot product of the normal with the main light, undersides counting for about a third, thresholded at
0.020 to 0.030. Result: one smooth shadow shape instead of a torn one.

## Lighting set-ups that were used
| Set-up | Shade tint | Rim | Sun | World |
|---|---|---|---|---|
| Character sheet (neutral) | (.36, .33, .52) | (.55, .85, 1.0) from (.85, .75, .08) | warm white, strength 1.1, from front left above | muted rose, 0.5 |
| Night river | (.34, .38, .62) | (.50, .80, 1.05) from (.80, .75, .10) | pale blue, 1.0 | blue, 0.16 |
| Moonlit ridge | (.27, .23, .50) | (.72, .84, 1.25) from (.35, 1, .30) | cool key 1.15 plus a violet fill 0.36 | indigo, 0.34 |

Sun lamps use a tiny angle (0.05 degrees) so cast shadows stay hard.

## Post
One glow pass in ffmpeg: isolate the brightest part with a curve, blur it (sigma 16), screen it back at 45 percent. Do the blend in
planar RGB (`gbrp`); blending in YUV turned the whole clip purple (`rendering-and-checks.md` has the filter).

## Checklist: look
- [ ] Zoom to 200 percent on a cheek, a sleeve and the hair: two tones and a line, nothing else.
- [ ] No light patch on cloth or leather that the scene does not explain.
- [ ] The rim sits on the side the backlight comes from, bright on hair, dim on clothes.
- [ ] Folds are shapes with points, not bumps.
- [ ] Scars and marks are drawn as real skin detail (tapered, uneven), never a plain icon.
