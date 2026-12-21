# Build: one pass at a time, with numbers

This file replaces the old `passes.md` + `tokens.md`. Use it once the direction contract exists. Numbers are starting points, **not house style**: if the project already has a good system, use it; if the direction pulls elsewhere, direction wins; for Thai text, `thai-typography.md` wins on type; for native apps, `native.md` wins.

Do one pass at a time across the whole screen: **spacing → color → icons → copy → type → layout → details → imagery → motion** (spacing first because rhythm changes all reading; copy before type/layout because length sets size; imagery and motion last because the screen must work without them). When editing an existing page that needs almost every line changed, plan in this order, then rewrite in one go.

**Principle governing every pass (from first-impression research by Tuch et al. 2012 and Material 3 Expressive):** keep structure familiar, put distinctiveness in the surface. People rate "simple and familiar-structured" pages highest in the first 50ms. Nav where people expect it, clear reading order, buttons look like buttons. Identity comes from font, color, material, imagery, voice, and one signature move. Expressiveness that actually works makes the **main action bigger and more prominent** (found 33% faster, tasks done 20% faster), not added ornament. Never remove labels from icon buttons (it made use harder in the same research).

## Commit fully to the chosen direction (what keeps work from being a bland standard page)

- **The world lives in the surface, not in control shapes.** Nav, buttons, inputs, tables keep standard shapes; dress them with the world's color, font, corners, lines, density. Never morph them or name them after props. Test: strip all world words and props; if the first screen doesn't say what's sold and why it's desirable, reduce the world and enlarge the real thing. (Operate: the world gives only 4 things, per `modes.md`.)
- **The first screen is a thesis, not a header.** One big clear focal point (the thing sold, the key number, or a large statement) takes ≥ 40% of the screen. Everything else shrinks until, squinting, you see only it. The action entry is clear but smaller. (Operate: an overview that shows problems before details.) Show the product's mechanism at real scale. Memory test: someone views the first screen, closes it, and an hour later can say what they saw. If they can only answer "a mood", it fails.
- **Prove, don't claim.** Show the product working. Sample data is design material; make it as detailed as real. Mark it as sample once, with a small visible line near the section using the most sample data, and in the report. Never label every item. Never leave gray boxes or empty bars in place of content. Never write your assumptions or formulas on the page. For missing data (prices, phone numbers), write copy that works without that number. Sample names (bands, customers, products) look real for the brief's language and locale, not joke names or parody English names. Sample names and times stay in their own slots; never weave them into captions, buttons, or checkout summaries. The sample-notice line goes at the start of the section using it, not the end. Tool sample dates are computed from today. No real data endpoint yet: the post-submit state says in one line that the system isn't connected yet. Never show that sending succeeded or the other side received it. Write it in the brand voice to the user, with a real next step (copy the list), not a message to developers. Leave no status-check links or test buttons on the page. **Never invent steps, conditions, or promises the brief didn't give** (shop calls back within X hours, per-person limits, refunds) as real policy on the page. If the page needs one, write it non-committally and note in the report that it needs confirming.
- **Build content; don't cover gaps with chrome.** Gradient, glass, icon boxes where names, lists, covers, real thumbnails belong are empty space wearing a costume.
- **Richness lives in 1–2 moments.** Quiet chrome, one standout move; everything else just sits in the world's materials.
- **Strong color needs resting places** (Committed / Full palette / Drenched). Every section painted saturated edge to edge = a loud page, not a bold one. Let strong color own the main surfaces but keep quiet zones in light tones of the same world for reading content. Reviewers in our tests flagged pages "red on every line" and "blue all over" as heavy.
- **World patterns don't excuse an equal grid.** 8 equal stamps, 4 equal tags are still a row of equal cards in costume. Give real differences in size or importance, or use lists, tables.
- **Vary the rhythm.** Three or more stacked full-width blocks of equal height and flat fill read as stripes or a flag; give one block the scale, the others a different shape or density. A set of world colors (weekday colors, team colors) shown all at once becomes a rainbow; show the one that matters at full strength and the rest muted or as labels.
- **The ending is not a full-width CTA band.** Full-bleed color band + heading + button at page end is a template ending. End with something of this world (a real form, real contact info, the story's ending).
- **Studio scroll rhythm.** Make each section a truly different beat (scale, density, width, background). At least 1 full-bleed beat and 1 beat that breaks the grid or is surprisingly oversized. Same section opening (heading + gray blurb + list) at most 2 times. Never 3 equal fact columns. End the page with a real ending.
- Revision rounds exist to sharpen, **not dilute**. Torn between "tidy" and "on-direction", choose on-direction. Before shipping, remove 1 ornament from chrome, but never from the world or the moment.
- **Never** rename or change what the product is unasked, invent features, claims, data, or swap old ornament for new (glass grain noise neon bento).

## 1. Spacing

- Scale 4 8 12 16 20 24 32 40 48 64 80 96 128 (multiples of 4 allowed, 2 for nudges inside small controls). Remove arbitrary values like `mt-[13px]`.
- Inside controls 4–12 · related items 2–8 · between groups 12–24 · between sections 32–64 (Persuade 80–128) · more space above headings than below.
- Like items same size. Items must align (icons in one column, numbers right-aligned). No translate or odd margins pushing things off-line.
- Rows 32 dense / 36 normal / 40–44 touch · panel padding ~16, cards 20–24, page edge 24–32.
- Apps: sidebar 240–280, topbar 56–64, menu rows 32–36 with 2–4 gaps (menus break most often; measure after the pass).

## 2. Color (per the contract's color strategy)

- **Restrained** (Read, tools people stare at for hours and briefs wanting calm): neutrals tinted from the world, built from the world's hue, very low chroma (OKLCH chroma ≤ 0.02). 4 background steps (deep, page, card, raised) + border = primary text at 8% + 3 text roles (primary, secondary, faint; faint for meta only). Name accents by story (`ink`, `receipt`), not `primary`.
- **Operate:** the world gives a working palette: a colored shell (colored rail or header, tinted ground), status colors, data-series colors, selection color. **A gray screen with one accent is the category default lacking category craft, not restraint.** Status colors (critical red, degraded orange) sit on a palette only where they mean something. No saturated color on inactive things.
- **Committed / Full palette / Drenched** (Persuade, Experience): the world's color owns the ground and main surfaces; headings use the world's font. A world reduced to an accent on a neutral template = a template with stickers.
- Text ≥ 4.5:1, large text and UI/focus ring ≥ 3:1 (use the WCAG 2 formula; APCA isn't in WCAG 3 yet, use only as an extra check for dark mode and thin type). Secondary text on colored ground is shaded from the ground's hue; never floating gray.
- Color is never the only channel (always pair with icon/text). Tone down semantic colors to fit the set.
- Dark ground: a soft-white primary button with dark text often looks more intentional than a colored one; put accent on selection or key numbers.
- **Color has a lead:** main color ~60–70% of surface, 1 secondary color, accent no more than ~5% of area, only on the primary button and the most important signals. A 4–8 color palette at equal weight means nothing leads. Operate: saturate only what's a problem.
- Remove cross-hue gradients, gradient text, glow, colored shadows, blobs, neon borders, purple-blue, terracotta on cream.

## 3. Icons

One set for the whole job (the project's first; pick one only if none). 16 or 18px, single stroke, colored by text role, 8–10 from label. Remove all emoji or Unicode used as icons. Cut icons that add nothing. **Important icon buttons have a text label.** Icon-only buttons need `aria-label` and a tooltip.

## 4. Copy

Headline says what it does for whom within 10 seconds (people leave in 10–20 seconds). Plain language, short sentences · headlines and section heads are literal, key words first (layer-cake scanners read only headings) · buttons say what will happen; same action name throughout the flow · no `!`, greetings, floating ad-speak, trailing periods on labels · changes state their baseline ("+12% จากเดือนก่อน") · loading buttons keep the label and use "…" ("กำลังบันทึก…") · bind units to numbers with `&nbsp;` · never invent claims, prices, customers, results numbers; ask the user. Sample data looks real but is labeled. Details in `ux-flow.md` section 5.

## 5. Type

- Choose from the direction (not the AI go-to list). One family for the interface + at most 1 pair. Mono only for real code, reference numbers, times. Display serif only for big headings.
- **Hierarchy uses size, weight, spacing, and color together, deliberately**, not size alone. Weight never below 400; headings 500–600 okay. No weight change on hover (layout jumps).
- **Mobile 390px:** no content clipped by overflow hidden. Bars longer than the screen scroll and auto-scroll to the selected value, or wrap. No fake delay before showing results.
- **Body 16px as baseline** (Thai: see `thai-typography.md`). **Every input ≥ 16px on mobile** (iOS auto-zooms below that). Operate may use 13–14 for meta, dense tables, small labels; never below 12 (Thai 14).
- Scale ratio: Operate 1.125–1.2 in fixed rem, not fluid · Persuade/Experience wide contrast: type-led first screen, headline ≥ 5× body (about 80–128px on large screens, mobile 40–56); image-led 56–80px. Sizes clearly apart, not 1.5× every step. **Giant scale once per page.** Other section headings about 2–3× body. Giant type recurring every section becomes a template tic · Operate: must-see numbers 2–3× row text · Read headings 1.2–1.25 · display fonts only at ≥ 32px.
- Content lines 65–70ch (data tables up to 120). Body line-height 1.5–1.6, big headings 1.02–1.15. Headings `text-wrap: balance`, body `text-wrap: pretty`.
- letter-spacing: below 16px = 0 · Latin ≥ 40px −0.02em, ≥ 56px −0.03em, never beyond −0.04em · **Thai always 0** · sentence case, no ALL CAPS, no italics for emphasis.
- Numbers in columns `font-variant-numeric: tabular-nums`, one format.

## 6. Layout

- **The first screen comes from FIRST VIEWPORT in the contract**, not a formula. No split hero (text left, product right, badge row below) and no centered headline + card row, whatever the paint.
- Main message and main action sit in the first screen (57% of viewing time is above the fold, 74% in the first 2 screens). No empty full-height hero; let content peek at the bottom edge to invite scrolling, preventing a "false floor" where people think the page ended.
- 1 primary button + at most 1 secondary. The primary is the biggest, most prominent in the screen. Quiet nav. Equal choices (accept/reject) weigh the same.
- Operate: **write the shell first** (nav, what each work area is for, data read first and its states), then place the signature move. Nav and controls are platform standards. Use real proportions, full viewport, capped at 1440–1600. Responsive is structural (collapse sidebar, responsive tables), not fluid type.
- Dashboard: main chart ≥ 2/3 wide, 280–360 tall. Use bars, lines, sorted tables (position and length read most accurately). No pie/donut/3D in almost all cases. Color for category or status, not magnitude. Time-varying numbers show recent history and where the change began. Stat cards in a row are equal height. A second data set is a list or table, not another chart.
- Long headings left-aligned; center only 1–2 short lines. No equal-width cards of the same content type in a row.
- Mobile: stack in reading order, images after buttons, fewer rows and columns, not a shrunk whole. Use `100dvh`/`h-dvh`, not `100vh`. Respect safe-area.
- Sticky headers must not cover focus (`scroll-padding-top` = header height). Cookie banners don't cover the focused element.

## 7. Details

- radius: keycap/tag 4–6 · rows/inputs/buttons 8–10 · cards 12–16 · panels 14–20. Nested corners: inner = outer − padding (min 4), or 0 site-wide if the direction wants it. Not everything is a pill.
- **Group with spacing and background before lines.** At most 2 line weights per page, one radius family, dashed lines at most 1 spot per screen. No cards in cards. Not every control in an equally thick frame (page looks like a UI kit). Important vs secondary differ by real weight.
- Declare elevation once: border **or** shadow. Light: `0 1px 2px rgb(0 0 0/.05)` small things / `0 8px 24px rgb(0 0 0/.06)` truly floating things. Dark: background steps + `inset 0 1px 0 rgb(255 255 255/.12)`.
- Buttons: hero 48–56 tall, nav 32–36, side padding 16–24. Secondary is raised ground or text link, not outlined every time.
- **Every target ≥ 24×24px (WCAG 2.2 AA), ≥ 44px on mobile.** Drag needs a single-tap alternative. Password fields allow paste. No login puzzles.
- Any confirming button is one line of states: idle → working (disable against double press, keep label, add "…") → success (say what happened, where it went) or error (keep input, name the field, allow retry). Announce results in `role="status"`, errors in `role="alert"`.
- Every interactive element has default hover focus active disabled loading error. Focus ring via box-shadow so it follows corners. Hover inside `@media (hover:hover)`. Ornaments get `pointer-events:none`.
- Forms: labels above fields, don't pre-disable submit, on failed submit focus the first error field, cut every unnecessary field (details `ux-flow.md` section 4).
- State lives in the URL (filter, tab, page) so it's linkable and back works. Fast actions use optimistic update + rollback.
- Edge data: 60-char names, 8-digit numbers, 200 rows must not break.
- Logo = name in the main font + a flat mark. The signature from the direction sits where it belongs, nowhere else.

## 8. Imagery

**Never draw real things (food, people, places, vehicles, trees, buildings, crowds) with basic shapes larger than an icon.** Stars for pastries, circles for people, boxes for stages look amateur instantly. With no real imagery, pick one route: type as image (large, cropped at screen edge, layered color), abstract patterns from the world (geometry, lines, dots that don't try to look real), or real content arranged well (names, prices, times, lists). Diagrams are not hero images.

Ornaments out (blobs, glass orbs, nebulae, glowing grids, robots). Persuade heroes use truthful imagery: search the story's real objects, not the category name. One great image beats five ordinary ones. Dashboard/app moments come from the product (intentional charts, well-set numbers, real content). No image tool: design the page not to need photos; write a shot list or prompts in the report. Leave no empty slots on the page. Details in `visuals.md`, code techniques in `effects.md`.

## 9. Motion

- Motion explains; it isn't ornament. **Generic fade-and-rise, hover lift, parallax, scroll reveal are not a thesis.** The one custom moment **is when the main task succeeds** (add to cart, booking summary, team set): the pressed element changes state in place and the result grows from it to its destination (new row rises from the button, total rolls to the new value). About 600ms max, doesn't block further presses, not a corner toast, and celebrates only results that really happened on the page, not "ส่งแล้ว" if nothing was sent. Operate has no page-load animation sequence.
- Durations: press/toggle 100–150ms · tooltip/dropdown 150–250ms · modal/sheet 200–300ms · large moves ≤ 400ms · exit ~20% faster than enter · the more often seen, the shorter. Very frequent things (context menu, add/remove row) need none.
- easing: enter/exit ease-out · on-screen moves ease-in-out · no linear (except constant spinners). One curve for the whole job, e.g. `cubic-bezier(0.22,1,0.36,1)`.
- dialog/popover start at scale 0.95, not 0. Press shrinks to 0.97. `transform-origin` at the trigger. Slide in 6–12px. Stagger 40–60ms, at most 6 items.
- Animate only transform/opacity (no width height top left margin, no `transition: all`). `will-change` only while animating. Theme switch has no transition. Respect `prefers-reduced-motion` (replace with opacity or drop).
- Loading: < 1 second show nothing · whole page uses skeleton · single part uses a spinner delayed 150–300ms and held at least 300–500ms · > 10 seconds use a progress bar with estimated time.

## Honesty (Persuade)

No fake urgency, fake countdowns, fake low stock. Show full price from the start. Cancel as easy as sign-up. Decline button weighs the same as accept. Privacy-friendly defaults (EU DSA Article 25, FTC). Social proof must be real and specific (4.2–4.5 stars is more credible than 5.0). No real proof: cut that section. Never invent reviews, client logos, numbers, and never show a "รอข้อมูล" placeholder instead.

---

Most numbers adapted from unslop by Damir Sokolovsky ([@heydamir](https://x.com/heydamir)), CC BY 4.0. Operate/Persuade rules adapted from Impeccable (Apache-2.0). Research sources are in `research.md`.
