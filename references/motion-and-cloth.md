# Motion and cloth

The owner's bar: "ensure animations are clean, smooth, and quality". The reference they pointed to was a creator whose clips feel
smooth and animated; the one thing they disliked there was the fingers. So: full acting, no fingers.

## Poses in plain angles
A pose is a small dictionary. Angles are degrees and mean what they say: forward is toward the face, out is away from the body.

| Key | Value |
|---|---|
| `armL`, `armR`, `legL`, `legR` | (forward, out, twist) |
| `elbL`, `elbR` | bend, or (bend, turn) |
| `kneeL`, `kneeR` | bend |
| `chest`, `head`, `hips` | (pitch, roll, yaw) |
| `z` | hip drop in studs |

```python
stand  = dict(armL=(2, 2, 0), armR=(2, 2, 0), elbL=6, elbR=6, legL=(0, 1, 0), legR=(0, 1, 0))
think  = dict(armR=(62, -8, 0), elbR=(108, 0), armL=(38, -14, 0), elbL=(82, 20), head=(4, 8, 6))
folded = dict(armR=(66, -18, 0), elbR=(84, -72), armL=(44, -18, 0), elbL=(80, -76))
```

A solver turns the dictionary into bone quaternions (out, then forward, then twist for limbs). When keying, flip a quaternion's sign if
it points away from the previous key, or the joint spins the long way round.

Elbow turn: negative swings a forward-bent forearm inward (folded arms). For hands behind the back use a negative bend and a positive
turn. Stock poses: stand, hips, shrug, cheer, point, wave, think, cower, recoil, facepalm, laugh, hold, offer, sit, reach, trance.
Stock poses are for background people. A named character always has their own rest pose (`characters.md`).

## Moving between poses: anticipation, overshoot, settle
Poses can be mixed with a factor below 0 or above 1. That is the whole trick:

```python
def go(t, target, dur=.22, over=.14, antic=.18):
    key(t,              current)                          # hold
    key(t + dur * .4,   mix(current, target, -antic))     # wind up the other way
    key(t + dur * 1.0,  mix(current, target, 1 + over))   # land past the pose
    key(t + dur * 1.9,  target)                           # settle
```

Defaults: 0.22 s move, 18 percent anticipation, 14 percent overshoot, settled by 0.42 s. For a slow, heavy character use a longer
duration and small values (the river shot uses 0.46 s, 5 percent overshoot, 8 percent anticipation). For a snap, drop the anticipation
and the overshoot key lands at 70 percent of the duration.

## Never frozen
- **Idle** is a moving hold: every 0.95 s or so (randomised plus or minus 15 percent) the chest shifts about 1.4 degrees, the head
  counters it, the arms drift 1 to 1.6 degrees. An amplitude of 0.55 suits a still, guarded character; 1.5 a lively one.
- **Loop** rocks between two poses at a period (laughing, hammering, waving, sobbing).
- Start idle before the cut and run it past the end of the shot.
- Seed the random generator from the character's name so re-renders match.

## Walk
Step rate comes from leg length and speed, so feet do not skate:

```python
swing  = min(34, 16 + speed / leg * 9)            # degrees; run: min(44, 16 + speed/leg * 5)
stride = 4 * leg * sin(radians(swing))            # studs per full cycle
cycle  = stride / speed                           # seconds; run: x 0.62
```

Eight keys per cycle. Per key: legs swing opposite, knee bend peaks as the leg passes under (34 degrees walking, 62 running), arms
counter-swing (30 degrees walking, 58 running, elbows 16 or 80), chest leans 4 degrees (14 running) and twists 6 against the hips'
7, the body drops as the legs spread and a run adds a small bounce. Amplitude ramps over the first and last three keys so a walk
starts and stops. The body turns to face along the path. An `upper` pose can override arms and head (carrying something while
walking).

## Flow: why code animation looks choppy, and the cure
Owner, on a fight whose staging they liked: "The way things move around losses smoothness and gets choppy rather than having burst or elasticity".
Measured on screen, pixels per frame, four causes showed up. Look for them first:
1. **Easing between every pair of keys.** Each key becomes a full stop. Run one monotone cubic (PCHIP) through all keys instead: it hits every
   pose on its frame, keeps its speed through poses on the way, and slows only where the direction turns.
2. **Solver noise.** A step-search arm solver lands a degree or two off, differently each frame. Tighten its last step and smooth the solved
   angles with a small 1-2-1 filter; let the prop follow the hand.
3. **Camera shake near the frame rate.** A shake that flips direction every frame reads as stutter. About one swing in five frames, dying fast.
4. **Everything or nothing.** Thirty still frames, three fast, sixteen still. Holds must drift.

Then add life, in this order:
- **Shape of a hit**: slow build that is visible, 3 to 4 frame burst, overshoot 2 to 4 frames later, settle, then a slow drift until the next build.
- **Springs on loose parts**: head, chest and the free arm follow the written pose on a second-order spring (3 to 5 Hz, damping about .5). Never on
  the striking hand or on planted feet.
- **Planted feet**: solve each standing leg so the foot stays on its spot from the frame it lands to the frame it leaves.
- **Stretch and squash of the whole body**: 0.84 in a deep crouch, 1.17 as he leaves the ground, 0.80 two frames after landing, 1.05 on the way back.
  Keep the volume. Short; it should be felt, not seen.
- **A smear in the material of the story** (ink, water) behind him on the few frames that are really fast.
- **A drawn smear that replaces the limb** (measured from a clip the owner sent, block body, 30 frames a second): three frames in all. One frame before, the limb is still
  solid but its trailing edge turns ragged. Then one frame where the moving limbs are gone and flat brush strokes stand in for them, while the head and body stay solid.
  Then the limb is back in its new pose, sometimes with one ragged edge left. The strokes are flat, unlit, without an outline, in the limb's own colours (sleeve and hand
  stay separate), torn at the ends, and bent along the arc: curved for a run, straight for a punch. The run holds each pose for four or five slow frames
  between smears, and that contrast is what makes it feel fast. Never two full smear frames in a row. How it is
  built, and how strong to make it: `intensity.md`. Painting it onto the finished frame was sent back: it covered a body that should have hidden it.
- Characters move on every frame when the camera does. "On twos" only for drawn effects.

Check with numbers: list how far head, hip and blade move per frame. A good line rises and falls in long waves; 34, 23, 34, 23 is shaking.

## Run, leap, strike: one chain
Owner, on a run into a strike whose look they loved: "The steps are small and feel like they cover not much distance", "the sword doesn't actually hit the target", the impact "feels like you added it just for wow factor".
- **Drive the run by a step count, not by frames.** A foot lands at every whole number; distance, legs, arms and height all read from it. Slow motion or a longer last leap then cannot slide a foot.
- **Stride:** measured sprinters cover about 2.4 leg lengths a step, about .09 s down and .12 s in the air. For short block legs draw 4 leg lengths, 8 frames a step, 2 of them on the floor. Hips lowest just after landing, highest mid-air.
- **Film it from the side or three-quarter, with things to pass** (pillars, floor lines) and a contact shadow. Head-on, or with an empty floor behind them, a sprint is a treadmill; riding along works once pillars and floor joints streak past.
- **Magic does not run, it bounds: the head stays level, the body works under it.** For someone faster than human: a few long bounds (about eleven frames each, 15 studs growing to 29). Two ways to get it wrong, both made here. Let the head rise and nod with the steps and it reads as "bouncing in a childish way with his head bobbing"; lock hips, chest and arms to stop that and it is "stiff as hell". So fix one thing only, the height of the head, and move the rest: the shoulders turn about 16 degrees each way with the stride and roll about 8, and they carry the arms with them. Pose first, then measure the neck on the rig and let the knees take the difference (it held within 0.03 of a stud).
- **Judge the bob on screen, not in the scene.** A body that surges toward the camera and back grows and shrinks, and a head above the horizon then rises and falls although its height never changed. Project the eyes to pixels for every frame; about 10 px in 1920 passes for level, 50 does not.
- **Nothing arrives together after a blow.** Then put the free arm, the head and the hair on a damped spring behind the pose, each slower than the last, so they come late, run past a little and settle. Not during the run. A held stance keeps breathing and shifting weight.
- **In a sword run the arms are held, never pumped.** "His arm is flapping around" was a free arm swung on a sine wave. Measured in five animators' weapon runs, the weapon arm's angle to the chest changes by nothing at all, and with a katana the free arm's does not either; all the life is the torso turning under a steady head. The free arm trails back beside the blade, a little below level, through the run and the wind-up. It moves once: as an opening cut goes out, it comes through and folds across the front, the counterweight.
- **Take motion from motion.** Before posing an action, find it done well, twice: footage of this character or one like him, and real animation data if there is any (a pack's keyframes can be read and measured: angles, ranges, frame counts). Write the counts down, pose from them, then lay the result under the reference frame by frame. Invented cycles look invented.
- **Carry the blade already loaded.** While he closes in, the sword arm lies across the body and the blade is stowed along the opposite side, pointing back: the place the slash will start from. The whole run is then the wind-up, the glide only tightens it, and nothing has to swing round before the blow. A blade trailing on its own side costs a second move and gives the speed away.
- **He glides out of it; he does not brake.** Someone that fast keeps most of his speed (about two thirds) and skates into the coil on one low stance, both feet skimming, thin fins of his own magic running out from under his soles instead of dust. The launch then grows out of the glide.
- **Bend the planted knee.** A straight leg under low hips goes through the floor. Print each foot's height every frame; the picture will not show it.

## After the cut
- **The blow has to change the man it hits.** He is driven along its path, spun by it, and carries the mark: a ragged cut lying on his clothes, along the line the blade took. A flat disc through his chest looks like a plate stuck in him; find the cloth by casting rays at it.
- **Let the swordsman finish, briefly.** Hold the end of the swing, flick the blade clean, and settle into a low ready stance with his eyes already on what comes next. Each step starts from the end of the last.
- **Putting the sword away belongs to a calm scene,** after the danger is over. If it is needed: the other hand brings the sheath to the point, the sheath stays exactly in line with the blade, the guard travels, and the blade is simply hidden.
- **He falls when he is cut.** The blow tears through and the man goes down in the same breath, thrown the way the blade went. The old trick where he stands unaware until the sword clicks home was tried and turned down: it belongs to slow, showy duels and fights the speed of a blade like this.
- **No dead stop before the blow.** Put the wind-up inside the movement: the hand finds the hilt on the last steps, the draw happens in the last leap, time slows there, and the landing is the cut.
- **Show the target before the blow**, then keep attacker, blade and target in one frame on contact.
- **Place the target from the blade.** Read where the blade is on the contact frame, stand the target there, and part it along the blade's own path. Check the distance as a number: under the target's radius, or it is a miss.
- **Effects need a cause.** Ink frames only on real contact; the target is shoved on the very next frame, then slides, tips and falls late.
- **Review with every effect off first.** If it does not work bare, no smear will save it.

- **A sword leap goes low and forward.** Both hands reach the hilt before the feet leave the floor, body on a diagonal, heels trailing. Upright, one knee up and a fist by the head made the owner ask "Why'd he Mario jump lol".
- **Body before blade in the crouch:** cut to the side view on the last footstep, so the crouch, the push and the leap are one readable shot.
- **Contact, struggle, break.** Steel meets steel and is pushed for about 7 frames, both bodies travelling, before the guard gives way. The struggle is what makes the break feel strong.
- **A thrown body folds round the hit**, opens in the air, lands feet or back first and lets the legs fall late. A straight body falling flat is a plank.

*In test:* the owner has not judged this version yet.

## Swordplay: the body cuts, the arm holds on
Owner, on a chain of cuts: "it moves too awkward for swordplay", "the arm kinda just flails". The arm had been keyed as an angle round the shoulder, in one flat
plane, while the legs ran their own cycle. What fixed it:
- **Write the fist and the blade in the frame of the turned chest**, not in the world. Then hips and chest carry the sword and the arm only opens and folds.
- **Turn about 90 degrees per cut**, hips and chest together: sword side back before it, sword side through after it. Free arm goes the other way.
- **Order**: foot, hips, chest, fist, tip. Before contact the blade trails behind the fist; it passes the fist at contact and runs on after it.
- **Cut on a slant**, near side low to far side high or the reverse. A circle in one plane is a windmill.
- **Time**: real continuous cutting is about .3 s of load, .2 of cut, .2 of hold. At 30 fps: 6 frames loaded, 4 of cut, 3 to 8 held. The held frames are what the eye reads.
- **One long stride per cut**: push off, pass, land in a lunge, stay in it. No running cycle under a cut.
- **The edge faces the way the blade travels.** Compute it from the tip's path, read backwards in time, so the wrist has turned before the cut starts.
- **In the air**: tucked he spins fast, opened he hangs. The blade is cocked over the shoulder before it comes down.
- **A held finish keeps the blade in profile.** Pointed at the lens it disappears.
- **Film it from the sword side, throw the bodies away from the lens.** From the front, the people he cuts stand between him and the camera; from his
  sword side they come from the far side and leave the frame. Swing round to the front only for the last pose.
- **Dark figures in a dark room need a light band behind them**: paper screens, a doorway. Add it to the set before touching the lights.
- **A hit-stop is three repeated frames on the contact**, added in the edit, so the shot itself never has to be rendered again.
- **Block it bare first**: one body, one sword, flat shading, every frame. Under a minute, and all of the above shows. Men, ink and light come after it moves right.

### One-armed cut
Learned from hand-drawn sword fights and checked against them:
- **Gather slowly, release at once.** The last stride hangs and slows for about nine frames while the chest leans back and turns away. The cut itself is two frames.
- **The free arm works.** It reaches at the target during the gather, pulls in as the chest turns, and is thrown back when the blade lands.
- **Drive from the heel.** The hips speed up from heel to contact; the steel stops them, not an ease-out.
- **Let it cost something.** Five frames of blade against blade: the front knee sinks, the other man's feet slide, sparks fall through the poses. Then it breaks and his own weight carries him one step on.
- **Finish in one line.** Shoulder, forearm and blade point the same way in the held pose. Forearm and blade within about 25 degrees, or near 60 and more; between those the hilt pokes through a thick forearm. A blade hidden behind the body has no silhouette.
- **The world answers.** Dust where the heel lands, scrapes under feet that are pushed, coat and hair a few frames late.

## Arms: pinned shoulder, real elbow
Owner, first: "treat the arms more like forearms". Then, on a rig that slid every shoulder a little and straightened every elbow: "when using things halfway, it looks awkward ... You either needa follow and keep the shoulders there while using the bends in arms, or ... follow a more stylistic R6 animation style."
- **Default: the shoulder stays in its socket and the elbow bends.** Solve the hand, then let shoulder angle and elbow share it.
- **Loosen it only for a wide swing or two hands on one hilt**, and then by a leaning-in shoulder, under .4 stud. Never a gap between arm and body.
- **Never half of each.** One global "slide the arm" setting changes every pose in the film. Make it a choice per shot.
- **Both arms work.** The free arm pumps in a run, joins the hilt for a heavy cut, and lets go late in the recovery.
- **One grip per cut.** Choose how the blade sits in the fist and keep it from raise to finish; only the wrist turns. An edge recomputed on every frame twists the sword in the hand (measured: 75 degrees in one frame). Carry the edge from one frame to the next outward from the contact. Measuring every frame against the contact pose flips it (107 degrees in one frame) when the blade points back over the shoulder. Print the turn per frame after any change to the path.
- Judge the silhouette: one line of action, limbs clear of the body, a hold that still moves.

## Hands without fingers, and props
- A small iterative solver finds arm angles so the block hand lands on a point in the character's rest space (fist on hip, hand to mouth).
- A held sword passes **through** the fist: guard tight against the front face of the block hand, pommel coming out behind. Never stuck
  onto the face of the hand.
- Keep the blade's dip below about 16 degrees, or the pommel tears out of the cuff. To lower the tip further, swing the arm back.
- Turn the edge outward so the flat of the blade faces the camera and reads.
- A sheathed sword sits at the hip with the scabbard running back under the coat, never across the belly.
- The handle deserves real modelling: clean wrap diamonds, collars at both ends, a readable guard.
- Render five close-ups of the hand and handle from different sides before calling a grip done.

## Follow-through for capes, coats, skirts and long hair
Run **after** all acting is keyed. For every frame, each bone in each chain is treated as a point on a stick:

```python
vel   = vel * damping + wind * (1 + gust_noise) * (1 + i * .5) + (0, 0, -gravity)
point = point + vel
point += (rest_tip - point) * stiffness * (1 if i == 0 else .65)   # pull back toward the rest direction
point  = head + normalize(point - head) * bone_length              # keep the length
# skirts, tails, capes, aprons: push the point out of two capsules per leg
# limit the bend to about 109 degrees from rest, then convert to a bone rotation
```

`i` is the bone's index down the chain, so tips catch more wind. Settings (stiffness, damping, gravity):

| Kind | Stiffness | Damping | Gravity |
|---|---|---|---|
| hair | 0.15 | 0.80 | 0.010 |
| cape | 0.06 | 0.85 | 0.026 |
| scarf | 0.05 | 0.89 | 0.008 |
| skirt | 0.17 | 0.77 | 0.010 |
| coat tails | 0.11 | 0.82 | 0.012 |
| apron | 0.20 | 0.75 | 0.010 |

The cape was made heavier (from 0.045, 0.885, 0.012) because it floated level behind a plain walk.

**A cape needs a back plane.** Leg capsules are not enough: on a hard stop the cape kept its speed and swung through the body. Each cape
point is now kept behind a plane at the back of the chest, in the chest's own space, so a stop carries it up to the shoulders and it falls
back.

**Hip and thigh bend as one surface.** With shirts ending at the bottom of the torso, a hard hip joint shows as a lump. Around the joint
(torso height 2.34 down to thigh height 1.46) every point takes a smooth 0 to 100 percent of the thigh's swing, and the seat and the thigh
use the same curve. The shirt's hem takes 66 percent of it, blended wide between left and right, so it stays one clean edge. Checked on
several bodies mid stride and sitting.

Wind is a push in studs per frame squared: about 0.01 is a breeze, 0.05 a gale. It can be a function of the frame, for gusts. The river shot used (0.016, 0.010, 0.002) with gust
0.7; the ridge shot (0.030, 0.012, 0.004) with gust 0.8. Run 20 to 30 frames of pre-roll before the first rendered frame so cloth is
already hanging. Hide meshes in the viewport during the bake; stepping frames is much faster with nothing to draw.

Leg collision is what keeps a skirt or coat outside the thighs in a walk: each leg is two capsules (hip to knee, knee to ankle) of
radius about 0.62 of the body's half width plus 0.10.

Short hair uses a different, gated mechanism (`hair.md`).

## What moves and what does not
| Moves | Stays solid |
|---|---|
| capes, coat tails, skirts, aprons, scarf ends, sashes, bows | tees, shirts, trousers, tank tops, knits, jackets' bodies |
| braids, ponytails, long hair | scalp, short hair in a walk |
| hair tips in a dash or strong wind | chest (no bounce, ever) |

A motion test exists for exactly this: three figures walk side by side, one in a fitted tee, one in the long coat, one in a cape, with
a light head wind. It is rendered at a frame step of 12 first for a quick look, then in full.

## Checklist: motion
- [ ] Every pose change has a wind-up and a settle, sized to the character's weight.
- [ ] Nothing is frozen for more than a few frames; idle runs through both ends of the shot.
- [ ] Feet do not slide in the walk (check three frames where a foot is planted).
- [ ] The shot ends on the approved still.
- [ ] Cloth was baked last, with pre-roll, and stays outside the legs.
- [ ] The fitted shirt does not flap. The cape and coat tails do.
- [ ] Props stay in the fist through the whole move.
- [ ] Blinks do not land on the same frame for two characters (different seeds).
