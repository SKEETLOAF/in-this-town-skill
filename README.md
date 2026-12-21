# in-this-town-recaps

A Claude Code skill that records how one creator ("the owner") makes "In this town..." vertical story shorts that recap media they
have read, animated in Blender with Roblox-style block bodies and a flat anime cel look.

It is a working notebook turned into a skill: the workflow, the tuned values, short code snippets that explain each technique, a
checklist per stage, and a dated log of the owner's corrections. It is honest about its state: four trial characters and two short
test clips exist; no finished episode has been voiced or published.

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
- `references/`: one topic per file (format, style, bodies, clothes, faces and eyes, hair, motion, characters, rendering, corrections)

## What is not included
- **The Blender kit.** The owner has not decided whether to publish it. The references contain snippets and values, enough to rebuild
  the approach, not the code itself.
- **The owner's base bodies.** The characters are reshaped from the owner's own block-style male and female base body files. Those are
  private. Bring your own block bodies; `references/bodies.md` gives the proportions.
- **Reference pictures, model sheets, renders, voice files.** None are reproduced. The references describe what was learned from them.
- Any third-party text. The Roblox Studio version of this format is documented by a separate skill,
  https://github.com/laSenu/roblox-in-this-town. This one differs (Blender, recaps, cel look) and copies nothing from it.

## Content rules
Children and teens always have flat, neutral bodies and are fully dressed. Adult figures are clothed and never sexualised. The works
and characters named in the examples belong to their owners; the trials were private style tests.

## Licence
None chosen yet. Until the owner adds one, all rights are reserved.
