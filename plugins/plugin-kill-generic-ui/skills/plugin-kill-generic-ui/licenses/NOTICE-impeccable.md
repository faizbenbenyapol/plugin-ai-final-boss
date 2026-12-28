# Notice: Impeccable

Parts of this skill are adapted from **Impeccable** by Paul Bakaus
https://github.com/pbakaus/impeccable
Licensed under the Apache License, Version 2.0 (full text: `impeccable-Apache-2.0.txt` in this folder).

## Files derived from Impeccable

| File in this skill | Derived from (Impeccable `skill/`) |
| --- | --- |
| `references/modes.md` | `SKILL.src.md` (Modes), `reference/operate.md`, `reference/mode-operate.md` (v1.2.0: world lends four things, shell-first first viewport, realistic data, self-check), `reference/mode-persuade.md`, `reference/mode-read.md` |
| `references/craft-floor.md` | `reference/craft-floor.md` |
| `references/critique.md` | `reference/critique.md`, `reference/critique-rubric.md`, `reference/audit.md` |
| `references/commands.md` | `reference/init.md`, `shape.md`, `extract.md`, `polish.md`, `bolder.md`, `quieter.md`, `distill.md`, `harden.md`, `onboard.md`, `animate.md`, `colorize.md`, `typeset.md`, `layout.md`, `delight.md`, `overdrive.md`, `clarify.md`, `adapt.md`, `optimize.md` |
| `references/native.md` | `reference/ios.md`, `reference/android.md` |
| `references/direction.md` (v1.2.0, from Impeccable 4.13.8) | `reference/new-work.md` (steps 4-5: color strategy, reflex faces, saturated-look calibration, direction contract), `reference/new-work-world.md` (rut, seven candidates, roll, raise, standing exit) |
| `references/finish-review.md` (v1.2.0) | `SKILL.src.md` / `reference/new-work.md` section 7 (finish review, dispositions), `reference/degraded/finish-reviewer.md` |
| `references/build.md` (v1.2.0) section "ทุ่มเต็มกับทิศทางที่ได้" and Operate/Persuade colour, type and motion rules | `reference/new-work.md` section 6, `reference/mode-operate.md`, `reference/mode-persuade.md`, `reference/typeset.md`, `reference/animate.md`, `reference/harden.md` |
| `references/direction.md` step 0 and the structure roll (v1.2.0) | `reference/new-work.md` sections 2–3 |
| Sections of `SKILL.md` ("โหมดของหน้าจอ", "คำสั่งย่อย", refinement vs. redesign rule) | `SKILL.src.md` |

## Changes made

- Translated into Thai and condensed; rewritten to fit this skill's workflow (steps 0–4, direction, 9 passes; v1.2.0 merges the former passes/tokens files into `build.md`).
- Removed dependencies on the Impeccable CLI engine, live mode, hooks, and critique-storage helpers; the detector is mentioned only as an optional tool when already installed.
- Persona names partly localized; Thai-specific notes added (Thai typography, Thai data formats, Thai font subsetting).
- Critique snapshot format simplified to a plain Markdown file with frontmatter.
- v1.2.0: Impeccable's `concept-seed` CLI roll is replaced by a manual procedure: the agent lists seven candidates with a self-estimated typicality score (after Verbalized Sampling, arXiv 2510.01171) and draws among the low-typicality ones with a shell random number. The decision page, catalog worlds, comps and the finish-reviewer agent definition are not included; the finish review is described as a plain subagent prompt.
- v1.13.0: `harden`, `adapt` and `optimize` in `references/commands.md` condensed to what a capable model would not already do.
- `scripts/slop-scan.mjs` is an independent implementation inspired by Impeccable's detector; it shares no code with it.

`references/native.md` content originates in ehmo's `platform-design-skills` (MIT, https://github.com/ehmo/platform-design-skills), as distilled by Impeccable.

Not affiliated with or endorsed by the Impeccable project.
