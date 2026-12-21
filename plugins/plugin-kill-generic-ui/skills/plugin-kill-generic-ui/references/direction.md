# Choosing a direction: why work still slips, and the steps that stop it

Adapted from Impeccable 4.13 (`new-work.md`, `new-work-world.md`) by Paul Bakaus (Apache-2.0). See `licenses/NOTICE-impeccable.md`.

Use this file in steps 1–2 of SKILL.md when building a **whole new page** or a **redesign** with no agreed world yet. For adding a section, component or state to a page that already has a world, inherit that world. Do not pick a new direction, and do not turn a small part into a search for a new identity.

## Why randomize

A model's first answer is the category average (Anthropic: distributional convergence). Banning items one by one only moves the average (ban Inter, land on Space Grotesk), and "escaping AI" has its own standard look (cream + serif + terracotta). Verbalized Sampling research (arXiv 2510.01171) found that writing several answers with probabilities instead of one raises diversity 1.6–2.1× with no quality loss. So **write the average out first, then choose by real randomness, not model taste** (model taste is the average).

## Step 0: Ask the right questions (before step 1, when someone can answer)

Ask 2–3 questions by mode. Skip any the brief/repo already answers.
- **Persuade:** who acts, what must they believe first, what real evidence exists (numbers, customers, images).
- **Operate:** what is the main job, what data must be seen first, what states exist, how often is it used.
- All modes: "What would make the result polished but feel wrong?" (yields their own bans).

**Never propose a look in a question.** A direction named in a question is the direction the answer will confirm. With no one to answer, skip this step.

## New page in an existing world: randomize the structure, not the world

A whole new page in an app or site that already has a world (e.g. a new pricing page, a new settings page) inherits the world, but **the structure must not be the content type's template**: write 5–7 truly different structures (what leads, how space is divided, reading order), score each for genericness, then machine-randomize among those ≤ 40, as in step 3. Content type (price table, date list, form) does not decide structure.

## Step 1: Write the rut to avoid

Before thinking of directions, write these three lines clearly, then **never use them as options**:

- **The page this category always ships**, e.g. SaaS: centered hero + 3 cards; clinic: blue-white + smiling doctor photo; coffee shop: brown-cream + coffee beans.
- **The predictable opposite**: what people think is "unconventional" for this category (SaaS as a newspaper, coffee shop as black-yellow brutalist).
- **The "escape AI" version** of this category (see the 4 looks below).

If the brief or product name carries a built-in image (name "Lighthouse", a product about books), the literal reading also counts as a rut. Allow it as at most 1 option.

## Step 2: List 7 worlds from the users' culture

From the world of the **users** (not of the product category), list 7 visual systems, objects, places or rituals this group knows with eyes closed. Each has:

- **Why** it speaks to this group, and **how this world makes the product or main job more desirable or more readable** (colors and materials that make sweets look tasty; type that makes a timetable readable from afar). Can't point to it = the world is just scenery; cut it. A world that only fits by turning controls into props (checkboxes as ปิ่นโต (stacked tiffin) tiers, card options as cassette sides) = costume; add 20 to genericness.
- **Distance from the scene**: 0 = things customers or users actually see at the place and time of this work (the shopfront sign, this office's work orders, the river the event is on); 1 = same culture, different place; 2 = borrowed from another trade or place (highway signs for a solar crew, port signage for a music event). Distance 1 adds 10 to genericness, distance 2 adds 25. Real judges read borrowings as "forced" at once.
- **Look**: ground and main colors, voice of the type, and the recognizable signature (1 line).
- **Big first-viewport image**: write it as a drawable image in 1 line: what object or color mass, how big (≥ 40% of the viewport), made of what in CSS (full-screen color block, giant number or word, real product photo, map, table). Score 1–3: 3 = someone who never saw the page remembers the image after closing it; 2 = pretty but a strip or pattern around content; 1 = needs explaining to be seen. Worlds near the scene often get only 2 when read as pattern; find their largest real-life part (the whole event banner, not its corner) before scoring.
- **Genericness (0–100)**: estimate what percent of other AIs given this brief would pick this world. Give a blunt number, no politeness.

Sources of good worlds: **things that show real values or time for this subject** (water-level gauges, maps, calendars, order slips, timetables, product cross-sections). In our tests these scored highest because the big image and the data are one piece; signs, banners and stage sets tend to come out as text boxes or costumes and score lowest. Also: graphic and print traditions this group reads daily (labels, tickets, receipts, forms, programs, cassette covers, identity systems, infographics), places and rituals, how this subject looked before the web, and "if this product were a physical object, what would it be". Nameable abstract systems (Swiss poster, government document standards) count as worlds too.

Rules:
- **Span at least 3 material families** (e.g. printed paper / metal and signage / fabric and craft / light and screens / space and architecture / nature). If more than 3 of 7 share one family, you are still stuck on the subject's most obvious object; dig further.
- **Operate / Read pages:** never take a world from the tools users already work in (terminal for devs, oscilloscope for engineers); it yields a "costume" of the tool.
- **Persuade / Experience pages:** the users' tools count as a rut; allow at most 1.
- Near-duplicates count as one.
- Cut any that can't carry the product's truth (claims, features, data that don't exist) before randomizing, not after.

## Step 3: Randomize for real, don't choose

This is the most important step. Never skip it, even in a hurry:

1. Shortlist step-2 survivors with **genericness ≤ 40**; Persuade / Experience pages also need **big first-viewport image = 3** (if fewer than 3 remain, use the lower half of the list by genericness among those with big image ≥ 2). Operate / Read pages skip the big-image criterion; their focal point is in `modes.md`. A natural world with no big image gives a tidy page nobody remembers.
2. **Randomize by machine**, never in your head; a model "randomizing" repeats the same number:
   ```bash
   node -e "console.log(1 + require('crypto').randomInt(N))"   # N = number shortlisted
   ```
   No node: `shuf -i 1-N -n 1` or `python3 -c "import secrets;print(1+secrets.randbelow(N))"`. No tools at all: use the current time's seconds mod N and say so in the report.
3. The result is the **assigned direction**. Record the draw in the contract's FORM.
4. **Elevate**: compare your own #1 pick (the one that "feels most right") on 2 axes: do users feel it is theirs, and is the product easy to understand. Find **1 discipline** it has that assigned lacks (color boldness, grid tightness, structural honesty) and add it to assigned, written as its own line. Borrow discipline, never clothes (the other's fonts, button shadows, patterns do not count as discipline).

Skip randomizing in one case only: the user or brief pins both "world" and "first viewport" in quotable words. Record `random: not randomized (pinned: "<user's words>")`. Partially pinned (e.g. only color): still randomize the open axes. **A pinned world pins only the world, not its softest version.** Take it to the full intensity that world has.

Re-randomize only when assigned cannot carry the product's truth or job; state a factual reason. **Taste is not a reason** ("I don't really like it" is the average pulling back).

## Step 4: Offer the user a choice

Show 3 options in plain language (short 2–3 word name + one sentence on how it looks, e.g. "ป้ายรถเมล์: ตัวใหญ่ สีเหลืองดำ อ่านจากไกลได้"):

1. **The randomized direction** (elevated) — always first.
2. **The other strongest option** — your favorite, if it isn't the randomized one; say plainly if it is familiar.
3. **The industry-standard version** — the category's standard look, done with full craft, not ironically. It is the user's exit, not yours. Never recommend it.

If the user picks the standard: ask for 2–3 products they want to match, then meet that standard with full craft. No sneaked-in gimmicks.

Working with no one to answer (agent running alone, user says "just do it"): build the randomized direction, and name the other 2 in the report.

## Step 5: Decide the world (color, fonts, light or dark)

**Color strategy, chosen before colors:**

| Strategy | What | Fits |
| --- | --- | --- |
| Restrained | Neutrals tinted from the world + one accent | Operate, Read (color must still do real work, not just be bland) |
| Committed | One saturated color owns 30–60% of the area | Persuade, Experience |
| Full palette | 3–4 colors with nameable roles | Persuade, Experience, multi-series data |
| Drenched | The whole page is that color | Persuade, Experience |

Persuade / Experience pages may use bold strategies unless the brief forbids it. Color is decided at page level: color blocks own whole areas, not small accent dots on gray. **"One accent, used sparingly" on every job is the source of bland standard pages.** It is the default of Restrained only.

**Light or dark has no default:** write 1 sentence on who uses it, where, in what ambient light, and let that sentence answer (a mechanic in a shop in afternoon sun ≠ someone watching a series in bed at 1 a.m.). Never choose by category ("dev tools must be dark"). Put this sentence in OWN-WORLD too. The answer means the area where people read and type. If the first viewport has a large dark color block though the answer is light, say what the block is for.

**One color, one role:** a color that marks identity (doctor, branch, category) must be far from status colors in both hue and meaning, and always carries a label. Never let color alone say who. Colors the world borrows with their original meaning (green-yellow-orange of health thresholds, red of signals) are allowed only when that meaning matches the page.

**Fonts, chosen like picking an object from that world:**
- Operate / Read: a system stack or a workhorse UI font works well; familiarity is a strength.
- Persuade / Experience: needs a point of view. These are **AI reflex fonts**; reaching for one means you stopped looking: Inter (as display), Poppins, Geist, Manrope, Plus Jakarta Sans, DM Sans, DM Serif, Outfit, Syne, Space Grotesk, Space Mono, IBM Plex, Instrument Sans, Instrument Serif, Fraunces, Playfair Display, Cormorant, Lora, Crimson, Newsreader, and on the Thai side Kanit, Prompt, Mitr, IBM Plex Sans Thai, Noto Sans Thai (the last two are fine for Operate/Read body text, but are not a brand voice).
- Using a font from that list needs a reason no other font can meet, and **"fits the subject" is not a reason** (books→serif, crafts→handwriting, tech→mono are the associations this list exists to break).
- Method: list 4–5 fonts that sound like the chosen world's voice (outside the list above; Google Fonts, Fontshare, Cadson Demak, f0nt.com allowed), then **machine-randomize again** as in step 3. For Thai work, check weights are complete per `thai-typography.md`. List only fonts whose real look you know; beside each write its form (looped, loopless, square, handwritten, decorative). Cut any you're unsure of. **If the draw is handwritten or decorative** (Sriracha Srisakdi Pattaya Charm Mali Itim), use it only for one big word in the first viewport; section heads, list names, prices and buttons use a readable text face. No stacked multi-layer shadows or two-color WordArt outlines. Put the drawn font and its form in OWN-WORLD. Never claim a font is something it isn't.

## Step 6: Direction contract (write before code)

7 fields, short, about 190 words total. Store in section 8 of the requirements file (agentic-engineering) or the page's brief file. **Never put it in code shipped to the browser** (comment, data-*, meta, JSON-LD).

- **THESIS** — the one idea this page owns, and the category default it rejects.
- **OWN-WORLD** — palette and component language recognizable **even with all content removed**.
- **STORY** — what the viewer understands, believes, then does.
- **FIRST VIEWPORT** — exact first-viewport composition: what the single focal point is and how much space it takes (≥ 40% of the viewport, must win at a squint), what sits where, at what scale, where the primary button is (Persuade: action entry ≤ 25% of the viewport, one prominent button or 1–2 start fields; the full form further down), and which data is sample data someone must confirm. Never show what the system doesn't really do yet (confirm booking, issue number, approve) as done. (Operate: write shell before nav, work area, data read first, empty, loading and error states, then say where the concretely named signature move sits.)
- **FORM** — the chosen world, its position in the list of 7, genericness, and the draw (`random: 3/5 via crypto.randomInt`) or `not randomized (pinned: "...")`.
- **DOSE** — where the loud move lives (1–2 spots, e.g. the appointment card in the first viewport) and what the rest uses (ground, type, the world's lines, quietly). Saturated color or pattern in every section is loud, not bold. Forms, tables and long text always sit on the world's neutral ground, even with Drenched.
- **FINISH** — copy this: "Not through the separate review and not recorded in DESIGN.md = not done."

Any field that reads as mere mood ("warm, trustworthy") means no decision yet; rewrite it.

## Step 7: Self-check before building

**The guess test:** if someone could guess the look from the product category alone, **or from product category + "trying not to look AI"** = fail; go back to step 3.

**4 saturated looks** (correct when the brief asks; landing here when the brief left it open = self-check failed):
1. Warm cream ground + high-contrast serif display + terracotta or signal-red accent
2. Near-black ground + single neon accent + glowing borders
3. Newspaper editorial: hairlines, italic serif headings, small letter-spaced mono labels
4. Flat saturated ink + black boxes + hard offset shadows + bold condensed display

**Claude's own habit:** warm subjects, books, family or children tend to come out as cream ground, italic serif, lamplight, even when the direction didn't ask. Treat the first palette that comes to mind as **already used**. If OWN-WORLD of an unpinned Persuade page contains cream, paper, parchment, ivory or lamplight, redo it from that world's saturated materials first (the world of books has cloth covers, binding thread, dust jackets, endpapers in the full spectrum; cream paper is its smallest corner).

**Pattern doesn't wash a generic grid:** 4 equal cards dressed as stamps or signs are still an equal card grid. Size and position must come from content importance.

**Negative constraints don't ban energy:** a brief saying "no gamification, no hype" bans only those devices; it does not order a quiet page. A description of product behavior ("helps quietly") does not set the page's energy.
