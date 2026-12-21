# Story and format

## Format numbers
These are the targets the owner works to. Most come from the shared baseline of the short-story format, not from our own finished
videos, because there are none yet. The last column says what our files actually show.

| Item | Target | Shown in our files |
|---|---|---|
| Frame | 1080x1920, 30 fps | yes, every render script |
| Clock | the voice track; every event is anchored to a spoken word | word times exist for one test narration |
| Shot length | median about 1.4 s | no: the two test shots are 3.4 s and 2.34 s hero shots |
| Field of view | 55 to 70 degrees | no: the test shots use 38 and 46 (vertical). Not settled, see below |
| Hook | a face large on screen by 1.5 s | not tested |
| Captions | 1 to 3 words at a time, about 68 to 69 percent down the frame | no caption code exists yet |
| Safe box | x 120 to 900, y 240 to 1260 (pixels, origin top left) | not checked by any script yet |
| Loudness | about -15 LUFS | no audio mix exists yet |
| Approval | script first, then stills, then the render | followed for stills and one clip |

Field of view: the 55 to 70 figure describes a wide "player camera" travelling through a place. The two approved-looking stills were
composed as illustration-like hero frames with a longer lens. Which one the episodes use is an open question for the owner; do not
assume either.

Safe box in practice: keep faces, hands holding props, and anything the sentence is about inside x 120 to 900 and y 240 to 1260. The
bottom third below y 1260 belongs to captions and the platform's interface.

## What a recap is here
The owner reads a work (so far the trials used characters from *Kagurabachi* and one character from a picture the owner supplied) and
the short retells a part of it in the "In this town..." voice: a narrator states a strange fact of the world as if it were normal,
then tells what happened to one person because of it.

A shape that fits a recap (this is a proposal, not something the owner has approved on a real script):
1. **The rule of that world**, first line, said flatly. One sentence the viewer can see.
2. **The person** it lands on, with one concrete detail.
3. **What it cost them**, small then large.
4. **What they decided.** A recap ends on a decision or a reveal from the source, not on an invented twist.
5. **The line that makes someone want the next part.**

Rules for the script file:
- One sentence per line. Every sentence must be showable; if nothing can be seen, rewrite it.
- Names and exact numbers beat vague words. Write numbers as words so text-to-speech and captions agree.
- Do not add story the source does not have. Do not add gear or characters because one reference shows them.
- Estimate length before recording. The one test narration (a public-domain folk tale, used only to test timing) is 71 words in
  23.1 s, about 3.1 words per second with a slow synthetic voice. A human read is usually faster; measure, do not assume.

Checkpoint: show the owner the script, the estimated length, and the list of characters and places it needs. Build after their yes.

## Getting the story right
There are two kinds of short: the owner's own D&D campaign, and recaps of media they have read or watched. For both, what is on screen
must match what happened.
1. **Take the story from the source.** For the campaign that is the owner, in their own words, in any order. For media, read or watch the
   part itself; summaries miss details.
2. **Play it back before writing.** A plain list of what happened, in order, and who was there. The owner corrects that first.
3. **Mark the gaps.** Anything not told is a question to the owner, never a guess: a look, a place, a motive, a line of dialogue.
4. **Every script line points to a line of that list.** If it points to nothing, it was invented: cut it.
5. **Characters by their owner's picture.** A party member looks the way their player sees them. Ask for the picture or token, then
   write down gaze, posture and signature marks as in `characters.md`.
6. **Story only.** No rules, dice, levels, stats or spell names unless the owner asks for one.

## Voice and word times
The voice is recorded or synthesised first. Everything else reads a word list:

```json
[["In", 0.09, 0.201, false], ["this", 0.201, 0.381, false], ["town", 0.381, 0.921, true]]
```

Each entry is word, start, end, and whether the sentence ends there. For the test, an operating-system speech synthesiser wrote the
audio and reported the position of each word as it spoke; ends were taken from the next start. Any tool that yields word starts works
(a forced aligner on a human recording is the likely final route; not chosen yet).

Uses of the list:
- **Shot boundaries** fall on word starts, usually the first word of a sentence or the word that names what appears.
- **Lip sync**: `Actor.say(words)` turns each word into mouth shapes spread across its duration (`faces-and-eyes.md`).
- **Acting beats**: a pose change lands on the stressed word, so its wind-up starts about 0.1 s earlier (`motion-and-cloth.md`).
- **Captions**: groups of 1 to 3 words, shown from the first word's start to the last word's end.

## Shot files
One Python file per shot. Each exposes a duration in seconds and a build function that receives the scene and the first and last
frame. A runner imports the file, starts a clean scene, calls build, and renders the frames it was asked for.

```python
"""Shot c01: the hero in the night river, blade low."""
DUR = 3.4
def build(scene, f0, f1):
    look(scene, shade=(.34, .38, .62), rim=(.50, .80, 1.05), rim_dir=(.80, .75, .10))
    cam = camera(start, aim, fov=38, roll=15)        # keyed at f0 and f1
    hero = get_character('hero'); actor = Actor(hero)
    actor.key(-1, pose_a); actor.go(.80, pose_b, dur=.46, over=.05, antic=.08)
    actor.idle(1.75, DUR + .6, amp=.55)
    bake_follow_through(hero, f0, f1, wind=(.016, .010, .002))   # always last
```

Conventions that kept shots cheap to change:
- Frames are local to the shot and start at 1. Times in the acting calls are seconds from the start of the shot.
- Key a pose slightly before time zero so the shot opens in motion, and let idle run past the end so it never freezes on a cut.
- Approve the still first, then animate so the move **ends** on that exact frame.
- Camera moves are two keys with linear interpolation; a slow push of a few tenths of a stud is enough for a hero frame.
- Bake cloth and hair after all acting is keyed, never before.

## Checklist: story stage
- [ ] The owner approved the script before anything was built.
- [ ] Every sentence has something to look at.
- [ ] Word times exist and were checked by ear at three places (start, middle, end).
- [ ] The first 1.5 s puts a readable face large on screen.
- [ ] No shot is planned longer than about 3 s without a visible change.
- [ ] Faces and key props sit inside the safe box in every planned still.
