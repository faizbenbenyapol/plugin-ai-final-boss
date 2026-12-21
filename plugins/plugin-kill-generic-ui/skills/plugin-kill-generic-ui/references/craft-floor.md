# Craft floor: minimum floor before every UI edit

Adapted from Impeccable (Paul Bakaus, Apache-2.0). See `licenses/NOTICE-impeccable.md`

**Read this file right before every UI edit, even a small tweak.** Skip when only planning or only reviewing. Don't announce reading it; apply silently.

A brief the user pinned, or an agreed world, beats every item in this file except items marked **(never)**. This is a floor, not a ceiling: once all items are green, spend remaining effort on direction. When torn between "tidy" and "bold per direction", choose bold.

## Check (all together, in each look at the real page)

View at the real viewport size you'll ship. Fix everything one pass shows, then look again. Don't look one spot at a time.

- **Contrast** — normal text and placeholder ≥ 4.5:1, large text ≥ 3:1, controls, icons, focus ring ≥ 3:1 on colored backgrounds. Derive secondary text from that background's hue; never gray.
- **Depth** — shadows need an offset and soft blur. A colored shadow at offset 0 (halo) is decoration.
- **Spacing** — same group close, different groups apart, more space above a heading than below. Check real computed values.
- **Type** — body line length 65–75ch (Thai: see `thai-typography.md`), display max 6rem, negative letter-spacing no tighter than -0.04em (-0.02 to -0.03 usually better; Thai never negative), headings `text-wrap: balance`, body `text-wrap: pretty`. Test with real text at every breakpoint; no overflow.
- **Motion** — one designed moment, not scattered effects or the same fade on every section. Use exponential ease-out from an already-visible start state. Beyond transform/opacity, blur, backdrop-filter, clip-path, mask, shadow are fine when smooth.
- **States** — hover, disabled, loading, error, empty + real content. Working controls, responsive, keyboard focus.
- **WCAG 2.2 AA** — targets ≥ 24×24px (mobile ≥ 44), sticky header/banner doesn't cover focused items, dragging has a single-click alternative, password fields allow paste, no puzzles at login, important icon buttons have a text label.
- **Minimum sizes** — body 16px (Thai: see `thai-typography.md`), every input ≥ 16px on mobile. No `href="#"` links or buttons that do nothing.
- **Browser surfaces** — style text selection, caret, scrollbar, focus ring, `text-underline-offset`, and use `font-variant-numeric: tabular-nums` for aligned numbers. Take them from the palette; don't leave defaults.
- **Copy** — use the product's own language. Buttons name the action; errors state the problem and the fix. Ask before changing factual copy or adding claims.
- **Brief complete** — every brief item exists and is findable within a few seconds.

## Reject (genre defaults, not bans, unless marked never)

A brief can permit these. If no one chose it, rewrite that element.

**Page structure**
- Equal-size icon+heading+text card grid as page structure / cards inside cards (always wrong)
- hero-metric template: big number, small label, supporting stats, accent
- **eyebrow/kicker above headings (never: delete the label)**
- Section numbers 01 / 02 / 03, unless the order is information users need
- Modal for work that needn't interrupt or trap focus

**Surface habits**
- gradient text (use weight or size instead)
- glass/blur as decoration instead of a functional effect
- **One-side color stripe on a rounded box** (one-side border, inset shadow, pseudo-element), any color, any state. Use a full border, tinted background, or leading icon/label instead.
- Hard offset shadow (`box-shadow: 4px 4px 0`) outside a genuine neobrutalist world
- sparklines, progress rings, soft-shadow rounded rectangles standing in for content
- monospace as a "looks technical" costume instead of for code, data, measurements
- System fonts (Impact, Arial Black, system sans) as the world's display voice. Find a fitting font and self-host.
- **Unicode characters or emoji as icons.** Use a real library or SVG with one stroke and weight set.
- Geometric masks (circle, polygon, radial-gradient) approximating edges of free-form photos. Use a real alpha matte or cutout.
- **Loaded symbols as decoration (never)**, e.g. rising-sun rays, Confederate flag, Nazi-era marks or variants. Use neutral shapes instead (factual documents may keep them).
- Choosing light/dark theme by product category instead of by real use context (who, where, what ambient light)

**Details AI tends to miss**
- Declare elevation once: border **or** shadow, not a 1px border under a wide soft shadow. Card radius 12–16px; small controls may be pills.
- Real illustration or none. No sketchy line SVG, `doodle` class, or `feTurbulence` grain. Sharp geometry, diagrams, animated lines, shaders are fine.
- Background patterns only when from the story's world. `repeating-linear-gradient` stripes and two-axis grids need a real canvas, map, blueprint or instrument underneath.
- Claims and settings come from given facts. Placeholder values must be labeled plainly.

## Which file when

This file is the short pre-edit checklist. `tells.md` is the full catalog for audits and fix explanations. If they conflict, "never" items here win; otherwise use the order in SKILL.md's "ลำดับเมื่อกฎขัดกัน" section.
