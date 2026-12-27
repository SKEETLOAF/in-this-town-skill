# Craft skills for In This Town

Use these six optional skills with the [Blender recap workflow](https://github.com/SKEETLOAF/in-this-town-skill/blob/main/SKILL.md). The original skill owns the story, character designs, cel look and production order. Choose the craft that can answer the question in front of you.

**For a recap**, get the script approved first. Time the action to the recorded words and compose for a vertical 9:16 frame. Show stills or a short test of the hardest scene for approval before the full render. Follow the recap skill's background Blender workflow. Apply the game examples to staging and readability. Skip gameplay, Studio and input checks when producing a rendered video.

For camera and story references, see the [companion guide](https://github.com/SKEETLOAF/in-this-town-skill/blob/main/companions/README.md). The recap skill takes priority when guidance differs. These six add-ons live separately from the companion copies.

| Open | Try this on one shot |
|---|---|
| [Directing](Skills/craft-directing/SKILL.md) | “The narrator says the lift is empty. Let the viewer notice the rope move before the deckhand does. Keep the line exactly as written.” |
| [Modeling](Skills/craft-modeling/SKILL.md) | “Check the winch silhouette in the vertical crop. Can we see the rope path and the character's grip at phone size?” |
| [Animation](Skills/craft-animation/SKILL.md) | “Time the first tug to the recorded word. Make the second one pull the wrist before the shoulder. Check the sleeve after the arm stops.” |
| [VFX](Skills/craft-vfx/SKILL.md) | “Compare spray on and off. Can we count the two tugs from the way water leaves the rope without losing the face?” |
| [Cutscenes](Skills/craft-cutscenes/SKILL.md) | “Check the cut from the glove to the reaction. Match the rope direction and keep the knock audible across the cut.” |
| [UI and UX](Skills/craft-ui-ux/SKILL.md) | “Keep the captions centered at 68.5% down the frame. If they cover the eyes or rope, reframe the shot. Check again with the platform controls visible.” |

## Use the skills

For a single task, name the relevant file in the checkout. For example, “Read `SKILL.md` and `craft-skills/Skills/craft-directing/SKILL.md`. Review my opening still for the first narrated sentence. Keep the script unchanged.” This also works without installing the extra skills.

To download the six add-ons, guide and installer together, open `Game-Craft-Skills.zip` in this folder on GitHub and choose **Download raw file**. Extract it before running the installer. The original recap skill stays at the repository root. If you already use these six skills from the Craft Library or TOAT, keep your existing installation.

To make all six available across projects, open this folder in a terminal and run the following with Python 3.9 or later. On Windows you can use `py` in place of `python`.

```sh
python install.py
python install.py --check
```

The script copies missing skills into `~/.agents/skills/` for Codex and `~/.claude/skills/` for Claude Code. Use `--agent codex` or `--agent claude` for one client. It preserves existing copies and links, including a linked Game Craft Library. The check reports whether each skill is current, different or missing. To install manually, copy each desired folder from `Skills/` into the corresponding skills directory.

You can also name the skill directly. For example, type `$craft-animation` in Codex or `/craft-animation` in Claude Code and add the request. Use the folder names in the links above. Start a fresh session after adding skills if the current list is stale.

## The signal rope

Read the [short scene and its six handoffs](Skills/craft-directing/references/field-notes.md). A deckhand pulls a signal rope once. Two answering tugs tell the player someone is alive below. Each skill's field notes take the same beat through a different decision. They are original worked examples. No playable scene or footage is implied.

When a moment fails, start where the failure first becomes visible. If three pulls look identical, inspect which object initiates the movement. If the action reads clearly until the spray arrives, inspect the effect. If the player understands the reply but cannot act, check the camera return and input focus. Keep the pieces that already work.

## How feedback changes the next pass

Keep routine checks private. When a review is requested, lead with what the evidence supports, its effect on the player and the smallest useful test. Say when the evidence supports leaving it alone. A quick fix can end with the result and any important untested condition. A request for a prompt alone gets a prompt alone.

Keep project decisions in the project. Use `live-learning` if available. Respect read-only tasks and access boundaries.

1. **Retrieve** the current decision, relevant board, corrections and the last comparable check. Identify which applies to this task. A newer explicit decision can retire an older assumption.
2. **Record** explicit feedback as it arrives, dated and quoted in the appropriate project note. Distinguish personal taste, fit for this scene, a demonstrated failure and an agent proposal. If a lasting workflow instruction applies across games, update the owning shared skill. Link to the note instead of copying the whole history.
3. **Test** a proposed fix on the same shot, input sequence or build. Record what changed and what remained untested. Update the project handoff when work lands. Keep guesses labelled until evidence changes them.
4. **Maintain** the smallest useful rule. Reopen the saved file. On the next comparable job, replay the check and narrow or retire a lesson when counterevidence appears. If a save was unavailable, disclose that gap. Learning here means maintained files and repeated checks.

A fictional example shows how to keep the scope clear. *Healer reveal, reduced effects. The second burst reads as another healing tick in the busy cast. Keep the burst for the celebration. Next time, compare visible pulses with actual ticks in a crowded replay.* This gives the next agent a check without banning decorative effects.

## Reuse and maintenance

These six Game Craft Library skills support creative work on In This Town and other projects. The examples are exercises. The current game's design documents govern its mechanics and art direction. The other named library skills are optional. [Mastercraft video prompting](https://github.com/SKEETLOAF/ai-video-prompting-kling/tree/main/skills/mastercraft-video-prompts) provides the model-specific guidance.

This repository contains a snapshot. Keep recurring decisions in `SKILL.md`, examples in `references/field-notes.md` and picker text in `agents/openai.yaml`. After an edit, replay the original failure and a clean counterexample. Keep private feedback in the project’s own notes.
