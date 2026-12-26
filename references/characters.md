# Characters: from references to a recap character

## The lesson that shaped the method
After the first trial the owner said:

> "You should pay careful attention to how the eyes are, the character's demeanor and personality. Even from the standard pose, your
> first character resembled [him] slightly but it also didn't feel like [him]."

Likeness is attitude, not parts. A character with the right hair, coat and scar, standing in the neutral pose with the default face,
is a costume on a mannequin.

## Method
1. **Collect references.** Several, from the source and from official art. If the source is black and white, check colours against an
   official colour picture before choosing any hex value.
2. **Write the sheet in words before modelling.** No Blender yet.
   - Gaze: how far the lids rest down, how close the brows sit to the lids, catchlight or none, where the eyes point.
   - Mouth: width, curve, open or shut at rest.
   - Head: dipped or lifted, turned or square.
   - Weight: which leg, how the hips and chest counter each other.
   - Hands: what each one is doing.
   - Weapon hand: which hand holds it and which hip carries it, read from at least three source panels, never assumed right-handed.
   - Signature marks: the two or three things a fan would draw first (a scar, a fringe notch, a shirt slogan, an earring).
   - One sentence on who they are, written above the pose in the character file. It decides every later choice.
3. **Choose the body on purpose** (`bodies.md`): age, body type, height against the other characters, chest option for adult women.
   Do not tone a build down from the reference.
4. **Build rough**: body, clothes taken from the story (`clothes.md`), hair by the sheet method (`hair.md`), face options
   (`faces-and-eyes.md`).
5. **Give them their own rest pose and rest face**, plus three or four named faces that belong to them (not the stock list).
6. **Render**: front, three-quarter, back and a face close-up, then the named faces side by side.
7. **Compare with the references side by side.** Grade each part: bad, okay, good. Fix everything below good. Then compare once more
   at thumbnail size: does it read as that person?
8. **Show the owner.** Put the new character beside an approved one so style drift is visible.
9. **Log what they say the same day** (`corrections-log.md`), then fix only what was said.

A character file is small: one dictionary of build options, one rest face, one rest pose, optional named faces, and a function that
returns the built (cached) character with its props attached.

```python
C = dict(name='smith', build='fit', skin='#eec09c',
         wear=[('sandals', {}), ('pants', dict(col='#39415a')), ('tee', dict(col='#f1efea', lines='#a79fae', art=PRINT))],
         hair=('smith_crop',), hair_col='#201f27', iris='#6e4038', shine=0, iris_r=.78,
         brow_thick=2.15, brow_blunt=1, eye_h=.60, lid_w=.42, nose=1, bags=.45)
# Who he is: the best at his craft, and a complete goof with a straight face. Big, loose, unbothered.
FACE = dict(open_L=.56, open_R=.56, brow_R=.16, smile=-.10, mouth_w=1.3, look_y=-.10)
POSE = dict(hips=(0, 4, -6), chest=(-6, -5, -3), head=(-7, 7, -4), legL=(5, 4, 0), kneeL=6, armL=(-4, 7, 0), elbL=14)
```

## The four trials as worked lessons
All four were private style tests. No reference art is reproduced here.

### Trial 1: Chihiro Rokuhira (*Kagurabachi*), the house style
Written sheet: heavy lids over a dull red iris with no catchlight; flat brows resting on the lids; a small flat mouth; head dipped and
turned with the eyes coming back to camera; weight on one leg; blade held low. In one line: a grieving smith's son who has already
decided; he looks at you, he does not perform for you.

What went wrong, in order, and what each taught:
1. First pass was called "not close to the style I want, fix the clay like feel and those uncanny eyes". This produced the flat cel
   look and the flat eye (`style-guide.md`, `faces-and-eyes.md`). Then "Nose too".
2. Hair was "a wet mop"; the scar was "just some vector symbols rather than paying attention to detail". This produced the sheet
   method for hair and the rule that scars are drawn as healed skin.
3. It resembled him but did not feel like him. This produced the written sheet and the own-pose rule.
4. "I like it more, but the clothes are a bit too shiny." Cloth and leather went matte.
5. Sword placement and handle: the grip rules in `motion-and-cloth.md`.
6. "Just give him one sword." One reference showed a second, sheathed blade; it was removed. Do not add gear from a single picture.

Outcome: "I like the [character] concept so far, let's work on keeping this style and translating it to others." This look is the
house style for every recap character. The same character stars in the one finished test clip (night river, 3.4 s).

### Trial 2: Kunishige Rokuhira (*Kagurabachi*), translating the style to a grown man
Brief: the first character's father, at home, in a silly graphic tee, no gear yet. Written sheet: big, loose, unbothered; a deadpan
face that means every word on the shirt; one fist on his hip showing the shirt off without admitting it. Colours were checked against
the official character visual because the sheets were monochrome.

Lessons:
- Grown men's faces: the bridge-and-nostril nose, thin lid strokes (0.42), blunt thick brows, a chin tuft drawn on the jaw so it drops
  when he talks, eye bags kept under 0.5 or he looks puffy.
- White tee: automatic fold wedges read as stains; use seam and pull lines. The print is projected so it shares the cloth's shadow.
- Short choppy hair: two close tiers at the sides, bulk on top.
- Set a parent a clear head taller than the child, and render them together.

### Trial 3: Tsurasaya, from a picture the owner supplied
Written sheet: she smiles with her eyes shut; hands folded behind her back; head tilted; long hair gathered to one shoulder in a heavy
braid; a long closed robe. In one line: dangerous and warm in the same breath, and the smile does not change.

The owner's correction was that the figure's build had been toned down from the reference and that the two characters' "heights aren't
varied". Lessons:
- Keep a grown character's build as the reference shows it. This is what led to the body types, the `tall` option and the chest options
  in `bodies.md`. She is drawn as an adult, fully covered by the robe, and posed for character, not for display.
- Make heights clearly different, through legs, torso and arms.
- Do not let a braid or a prop hide the figure.
- Eyes that rest shut needed the "shut means shut" fix and the small cheek curve.
- The picture's second figure was captioned as a young boy, so he was not built for a pairing of two adult women.

### Trial 4: Tomoe, an original character
An adult swordswoman invented to stand beside trial 3, with a deliberately different silhouette: shorter, slim, high ponytail to the
ankles, covered from neck to ankle in a fighter's tunic and wide pleated trousers. Written sheet: arms folded, chin down, watching
sideways; a veteran waiting for you to finish being wrong.

Lessons:
- Folded arms need the negative elbow turn; a ponytail is gather plus stream and must run in front of the body surface.
- Two characters rendered together expose sameness fast: different height, different body type, different eye treatment, different
  rest pose. If any two match, change one.
- Seeing several characters together is also where the owner noticed that every eye tilted the same way (`faces-and-eyes.md`).

## Small rules that came out of the trials
- Never present a character in the neutral stand, even on a turnaround sheet.
- Give each character a zoom factor for the face close-up if their head sits differently in frame.
- A character seen from the back must still be identifiable: check the back view for the hair outline and one signature mark.
- If a taste question is open (which eyes, which chest option), render a labelled sheet of options. Do not pick silently.
- Stock background people may use stock hair and stock poses. Named characters never do.

## Checklist: character
- [ ] The written sheet exists and was written before modelling.
- [ ] Colours were checked against a colour source.
- [ ] Body type, height and chest option were chosen and can be defended from the references.
- [ ] Own rest pose, own rest face, three or four own named faces.
- [ ] Sheet rendered: front, three-quarter, back, face, expressions.
- [ ] Compared side by side with references; nothing below good remains.
- [ ] Reads as the character at thumbnail size and from behind.
- [ ] Rendered beside an approved character; style matches, silhouette differs.
- [ ] No gear, accessory or second character added that the owner did not ask for.
- [ ] If the source character is a minor: flat body, fully dressed, child eye treatment where the age calls for it.
