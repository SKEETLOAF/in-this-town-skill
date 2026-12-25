# Voice acting: from script to recorded lines

How the approved words become a voice. The owner generates the voices in ElevenLabs, so this covers how the script is laid out, how each line is
directed, and what to test. Built on one narration that went through six rounds of notes. The tags below follow those notes, but **nobody has reported
back on a take made with the final version yet**: treat the tag table as *in test*, the layout and the character rules as settled.

## The voice script
One text block, ready to paste, in story order, with everyone in it.
- **Name a speaker once, when the voice changes**, on its own line. Name the narrator again when they come back. Never repeat a name line by line.
- Do not split the voices into separate blocks. The owner assigns voices.
- Keep the approved words exactly. Directions go in `[brackets]`; nothing else is added. Say so if a spelling was changed for pronunciation.
- One sentence or thought per line. `[short pause]` before a turn or a dry line, `[long pause]` between scenes and around a called name. The pauses are also
  where the recording gets cut to fit the film.
- Save it as its own version next to the reading script. If a line is cut, check the tag it carried: the next line may have lost its tone.
- After pasting, check whether the tool reads the names aloud. If it does, delete the name lines once the voices are set.

## Direct the person, not the line
Before any tag, write two sentences: who is speaking, and what they hold back. Then ask of every line how *that person* would say it.

Worked example, the narrator of the current film: reserved, blunt, controlled. The hatred is in what he says, not in a performance. From that follows:
- **One base voice for the whole part.** Most lines stay in it.
- **Jokes are said straight.** No amused or playful tag; a fish on a stick is funnier when he does not know it is funny.
- **He eases in one place only**, when he speaks about his father.
- **Anger makes him lower and steadier, not louder.** "Do I look sane to you?" lands because the man before him is the one panicking.
- **Side characters may be bigger.** They have one line each to be somebody.

## Writing the tags
- **Base first, then at most one slight colour**, in one bracket: `[serious, slight regret]`, `[low, controlled anger]`. A third word only at a peak.
- **Tag a change, not a line.** If the mood holds, add nothing. More tags than changes makes a restrained person sound like an actor.
- **A tag is read more strongly than it is meant.** Say it aloud as an instruction to an over-eager actor, and imagine the worst take. If the worst take is
  funny or weepy, use a plainer word.
- **Quiet is a choice for a spot, not a rule.** A quiet person may narrate quietly. Check the moment: right after a sword is called, a hushed line sounds like a
  whisper and loses the scene, so that one is spoken.
- **`low` is his weight**: use it where he opens, threatens, calls a name or makes a vow. Leave it off plain information and the light lines, or it stops meaning anything.

| Wanted | Write | Avoid, and why |
|---|---|---|
| his normal telling | `serious`, `matter-of-fact` | `calm, low` on the opening: sleepy |
| weight, threat, a vow | `low` with `commanding`, `determined` or `controlled anger` | `cold`: flat. `low-pitched`: the owner prefers plain `low` |
| anger held in | `controlled anger` | `bitter`, `disgusted`: turn into a performance |
| grief or regret in a big moment | `slight sadness, full voice`, `slight regret` | `quietly`, `softly`, `gently` there: may become a whisper. `heartfelt`: weepy |
| a familiar friend | `matter-of-fact, relaxed` | `fond`, `warmly`: sound smiling and out of character |
| a dry line | `matter-of-fact, dry`, after a pause | `amused`, `playful`: point at the joke |
| a sword's name | `low, commanding`, the same for each; the last a little `more intense` | a different tone per name: they stop sounding like one power |

## Names and stress
Write names normally first; swap in a spelled-out sound only for the one that comes out wrong (captions keep the real spelling). Capitals push stress onto a
syllable ("EN-ten") and may also push the volume: if it is shouted, drop the capitals before changing the tag.

## The tool
From the maker's prompting guide, read on 2026-12-24. It changes often: check it again before relying on it.
- Tags may be combined, and its own examples hold several tones in one bracket.
- It recommends version 4 over version 3 for most uses; both take these tags. Neither takes SSML `<break>` tags: use pause tags, dots and line breaks.
- The pages read say nothing about how long a tag lasts, how many are too many, or what the stability setting does to tags. Find out on a short take.

## Testing
1. Run the opening section alone, then the two or three riskiest lines: the grief line, the threat, the loudest call.
2. Too much? Remove the second word of the tag, then the whole tag, then try a steadier setting. Change one thing per take.
3. Listen for the person, not the emotion: would someone who knows the character believe it?
4. Without ears on the job, say so. Tags are a proposal until the owner has heard them.

## Word times
**The recording is the script**: where it differs from the page, follow the recording. Get a start and end for every word and hang everything on that list:
shot boundaries on word starts, a pose change on the stressed word (its wind-up about 0.1 s earlier), mouth shapes across the word, captions from first start
to last end. A system voice is a timing guide only and never stays in a final.

How it was done for the second film, offline:
1. Split the take at its silences (0.3 s and longer). Line each piece up with a system voice reading the same words, whose word times are known (time warping on
   the sound's shape). Check with a second way: the built-in speech recogniser with the script's line as its only grammar. Both agreed within about 0.05 s.
2. Where take and page may differ, score each possible wording against the piece and keep the closest.
3. Keep the pictures in a version **without captions**. Give each piece a shot and a start frame, then print the silences: under a second inside a scene,
   longer only on a scene change or a move. Only shots with a visible mouth need new renders.
4. Captions come last, from the word times, so a new take changes a list and not the film.
5. Bring lines most of the way to one loudness, not all the way: a yell stays bigger. The other sounds drop about 10 dB under speech and return between lines.

## Repairing a line when no new take is possible
"Static, like a radio" is two measurable faults: hiss between and inside the words, and missing highs and body next to the clean voice in the same take.
Averaging each vibration of the voice with its neighbours removes hiss; matching the tone to the clean voice removes the radio; laying the vibrations out
again slows it or lifts it slightly. General pitch and stretch tools smeared the vowels and made it worse. Change the pitch by less than a tenth. The owner judges by ear.
**One word far too deep** is usually a croak: the voice drops to about 60 vibrations a second at the end of a line. Measure the pitch word by word, down to
50 Hz, or the tool will skip it. Lay the same vibrations closer together so the word sits just under the one before it.

**Drawing out one syllable** ("EN-ten"): hold the hum of the n, never the vowel; a held vowel turns "en" into "eh". Keep the vowel as short as it was
spoken, lay the hum's vibrations down about one and a half times, and keep a short natural stop (about 25 ms) before the consonant. Closing the stop
completely, or leaving the consonant's burst louder than the hum, makes two words: ease the burst by about 5 dB. "A pinch lower" is the whole word slowed by
five in a hundred, throat and all, not only the pitch. Show the mouth on that word, and time the lips to it. When you cannot hear the result, send two or
three labelled versions of the one word instead of one guess.

## Checklist
- [ ] The words match the approved script exactly; cut lines are gone from the voice script and from the captions.
- [ ] A name at every change of voice, and nowhere else.
- [ ] Each tag marks a change, starts from a plain base, and fits the two sentences about the person.
- [ ] No tag that turns into a whisper, a sob or a joke where the moment does not want one.
- [ ] The riskiest lines are named to the owner, with what to delete if they go wrong.
