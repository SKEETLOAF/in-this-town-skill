# in-this-town-recaps

A Claude Code skill that records how one creator ("the owner") makes "In this town..." vertical story shorts that recap media they
have read, animated in Blender with Roblox-style block bodies and a flat anime cel look.

It is a working notebook turned into a skill: the workflow, the tuned values, short code snippets that explain each technique, a
checklist per stage, and a dated log of the owner's corrections. It is honest about its state: two parts are finished,
the second is posted and sits in `examples/`, and anything not yet approved is marked.

## Install
Copy or clone this repository into your Claude Code skills folder so that `SKILL.md` sits at
`~/.claude/skills/in-this-town-recaps/SKILL.md`:

```
git clone https://github.com/SKEETLOAF/in-this-town-skill ~/.claude/skills/in-this-town-recaps
```

Start a new Claude Code session. The skill loads when you ask for a recap short of this kind, or when you name it.

## What you need
- Blender 5.1 (the notes were written against it; EEVEE is the renderer)
- Python with numpy and Pillow outside Blender (previews, sheets, muscle maps)
- ffmpeg (encoding and the glow pass)
- A shell that can start several background processes

## What is included
- `SKILL.md`: the end-to-end workflow, hard rules and the state of each area
- `references/`: one topic per file (story, directing, sound, style, bodies, clothes, faces and eyes, hair, motion, characters, rendering, corrections)
- `examples/recap-02-posted.mp4`: the second recap exactly as the owner posted it (2 min 53 s, vertical, 27 MB). Judge a new part against it
- `companions/`: unchanged copies of two other skills used while planning: the Roblox Studio version of this format by laSenu (MIT) and the
  owner's video direction skill. `companions/README.md` says who made each and which file to open at which stage

## What is not included
- **The Blender kit.** The owner has not decided whether to publish it. The references contain snippets and values, enough to rebuild
  the approach, not the code itself.
- **The owner's base bodies.** The characters are reshaped from the owner's own block-style male and female base body files. Those are
  private. Bring your own block bodies; `references/bodies.md` gives the proportions.
- **Reference pictures, model sheets, working renders, voice files.** None are reproduced; the one finished film is in `examples/`. The references describe what was learned from them.
- Third-party text inside our own files. The Roblox Studio version of this format is a separate skill by laSenu,
  https://github.com/laSenu/roblox-in-this-town. An unchanged copy sits in `companions/` with its MIT licence; `SKILL.md` and
  `references/` here are our own writing.

## Content rules
Children and teens always have flat, neutral bodies and are fully dressed. Adult figures are clothed and never sexualised. The works
and characters named in the examples belong to their owners; the trials were private style tests.

## Licence
None chosen yet for our own files. Until the owner adds one, all rights are reserved. `companions/roblox-in-this-town/` is under the MIT
licence in that folder.
