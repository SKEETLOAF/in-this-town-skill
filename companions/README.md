# Companion skills

Unchanged copies of two other skills (without their `evals/` test folders), kept here so a recap session has everything in one place. They are read as references. The rules in
this skill's own `SKILL.md` win where they disagree. The commit each copy came from is in the `.source` file beside it.

| Folder | By | Licence | Read it for | Ignore |
|---|---|---|---|---|
| `roblox-in-this-town/` | [laSenu](https://github.com/laSenu/roblox-in-this-town) and contributors | MIT, see `roblox-in-this-town/LICENSE` | what viral shorts share (`references/viral_patterns.md`), script structure (`story.md`), staging (`directing.md`), shots (`camera_and_shots.md`) | everything about Roblox Studio itself; we render in Blender |
| `mastercraft-video-prompts/` | [SKEETLOAF](https://github.com/SKEETLOAF/ai-video-prompting-kling) | none chosen, same owner as this repository | shot planning, lens and light choices, drawn-animation timing (`references/drawn-animation.md`), acting, editing | writing prompts for video generators, unless the owner asks for a generated clip |

## Which file for which stage
| Stage | Open |
|---|---|
| Picking and shaping the story | `roblox-in-this-town/references/story.md`, then `viral_patterns.md` |
| Shot list | `roblox-in-this-town/references/directing.md`, `mastercraft-video-prompts/references/cinematography.md` |
| Acting and timing | `mastercraft-video-prompts/references/drawn-animation.md`, `expressive-animation.md` |
| Light and colour of a place | `mastercraft-video-prompts/references/lighting-grade.md` |
| Cutting it together | `mastercraft-video-prompts/references/editing.md` |

## Updating
Run `sh companions/update.sh`. It fetches both repositories again and replaces the copies. Do not edit the copies by hand: the next
update would erase the change. Fix the original instead, or write the difference into this skill's own references.
