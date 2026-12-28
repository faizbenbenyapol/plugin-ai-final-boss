---
name: plugin-kill-generic-ui
description: All-in-one UX/UI skill. Design new pages or fix existing ones so they don't look AI-made. Use when asked to design/build a web page, landing, dashboard, app, component, mockup; improve UI/UX, forms, flows, design system; pick fonts/colors; unslop/polish/redesign AI-looking pages (purple gradient, glow, emoji, messy spacing); complaints that work looks "ดูโหล" (generic) "ดูเป็นเทมเพลต" (templated) "ดูเหมือน AI ทำ" (AI-made); critique, UX scoring, UI audit; subcommands bolder quieter distill harden colorize typeset layout animate delight clarify adapt optimize onboard; page too bland/loud/cluttered (หน้าจืด/ดังไป/รกไป); iOS/Android apps; accessibility checks; metadata/SEO; janky motion; PRODUCT.md/DESIGN.md; extract style from other sites; canvas; device frame; product images/videos. Default for every frontend task even if the user never says "skill".
---

# Kill Generic UI: UX/UI with identity, not templates

Base is Paul Bakaus's Impeccable 4.13 (screen modes, randomized direction, craft floor, closing reviewer, critique, subcommands), mixed with anti-ai-ui (UX before looks, Thai), Damir Sokolovsky's unslop (9 passes, numeric values), Anthropic's frontend-design and ibelick's ui-skills. Do not load `frontend-design`, `ui-skills` or Impeccable separately.

Act as a design lead hired because "your work looks like no one else's". The goal is not weirdness but **every decision justified by real content, and work that actually works**.

**Use with agentic-engineering:** flow, direction contract and design plan are the UI spec, stored in section 8 of `docs/requirements/<ชื่องาน>.md`. Status checks need evidence from the real screen. This skill owns look and UX; agentic-engineering owns process.

## Rules that decide everything

1. **Swap test:** design can go on another product in a different business with almost no change = fail.
2. **Guess test:** look is guessable from product category alone, or category + "don't look AI" = fail (because "avoiding AI" has stock looks too: cream + serif + terracotta, black + neon, thin newspaper rules, hard shadow + black border).
3. **Familiar skeleton, distinctive skin:** people judge a page in 50ms and rate "simple and familiar structure" highest. Nav, reading order, buttons follow expectations. Identity comes from font, color, material, imagery, voice and one signature move. Boldness that actually works is **a bigger, more prominent primary action**, not decoration.
4. **Richness lives in moments, not chrome:** slop smears effects over background, buttons, borders, labels. Craft keeps chrome quiet and pours richness into 1–2 memorable spots.
5. **Don't fake facts:** never invent prices, customers, reviews, performance numbers. Make sample data realistic and disclose it once with a small visible line; don't label every item. Sample data stays in content slots only (names, times, counts); never weave it into descriptions, buttons or payment steps. Don't invent steps or conditions the brief didn't state. No Lorem ipsum. No fake urgency.
6. **Judge on screen, not on the idea:** a world that sounds good on paper easily becomes cosplay. The world gives color, material, type voice and one standout move. **Never transform or rename controls** (a form stays a form; buttons are named for what they do). The product sold, the data used and the big type are the hero, not props.

**Priority when rules conflict:** user instruction/brief > real brand > `native.md` (native apps) > `thai-typography.md` (Thai present) > direction > values in `build.md`. Bans apply only to axes the brief leaves open. If the user asks for a style on the ban list, follow the user, except the "ห้ามเด็ดขาด" (absolute ban) items in `craft-floor.md`.

**Polish preserves, redesign replaces:** polish keeps identity, behavior, copy and everything out of scope. Redesign keeps product truth (content, function) but treats the old look as unwanted: pick a new world and write a new DESIGN.md. Never go halfway.

## Screen modes: how bold

Choose by the screen being built, not the whole product. Read in `references/modes.md` only the table and the chosen mode's section.

- **Persuade** (landing, marketing, pricing) — full atmosphere; the world owns the surfaces. First view has one single largest focal point (the product sold or a big statement) and a working action entry smaller than the focal point.
- **Operate** (apps, dashboards, tools) — the world gives only type, palette, density and one signature move. Never layout, nav or controls. Gray screen + one accent is not restraint; it is the category default.
- **Read** (docs, articles) — world owns the frame; reading column stays calm.
- **Experience** (portfolio, gallery) — the work leads; chrome recedes.

## Pick the job

| Situation | Do |
| --- | --- |
| New page / new feature / redesign | **Build**: steps 0 → 4 |
| Existing page, polish / unslop | **Fix**: audit first (below), then choose level |
| Review, UX score, quality check | `critique` / `audit` in `references/critique.md` (no code edits). `audit`: read only the severity section and "Audit เชิงเทคนิค" |
| Plan fixes for another agent, don't touch code | `tools/improve-ui/GUIDE.md` |
| Tune one axis ("จืดไป" "ดังไป" "รก" "ฟอนต์" "animation" "มือถือ") | subcommands in `references/commands.md`: grep `^## `, then read only "กติการ่วมของทุกคำสั่ง", the command's own section, and `polish` when closing. Never the whole file |
| iOS / Android app | mode per task + `references/native.md` |
| a11y, SEO, product images, canvas, DESIGN.md from a site | `references/tools.md` |

**Subcommands:** `init shape document extract` (plan) · `critique audit` (evaluate) · `polish bolder quieter distill harden onboard` (refine) · `animate colorize typeset layout delight overdrive` (enhance) · `clarify adapt optimize` (fix). Touch only the stated target. End with `polish`. Skill invoked with no task: propose the 2–3 highest-value commands based on repo state, then wait for the user to choose.

**Product truth:** if the repo has `PRODUCT.md`/`DESIGN.md`, read before every mode. No PRODUCT.md and it's a new page or redesign: propose `init` first. Small jobs: just do it.

**Audit (Fix mode):** look at the real page first. Run `node <โฟลเดอร์สกิล>/scripts/slop-scan.mjs <ไฟล์>`, then go through every category of `references/tells.md`. Record every hit with location. Judge honestly:
- **Heavy slop** (many hits across color, font, icons, copy) → full steps 1–4
- **Light slop** → polish: fix only what was found; keep existing color, font, layout. Put big ideas in the report as proposals.
- **No slop** → say so plainly, propose 2–3 small tweaks, do them when the user agrees. **Never change a good page just to make it different.**

Only a web link: `node <โฟลเดอร์สกิล>/scripts/snapshot.mjs <url> unslop/original.html`, then work on the copy. Only an image: first build the closest single-file HTML.

## Build workflow

Read only in this order. Open other files only when the job needs them.

### 0. UX before looks

`references/ux-flow.md` sections 1–2: at most 3 main tasks, flow of task #1 (count steps), and state table. Job with forms or Thai data: also read section 4. Small job: only the relevant state rows. Polish may skip.

### 1. Direction: find the world, then let the machine randomize

Whole new page or redesign: **open `references/direction.md` and do every step**: ask the right questions → banned ruts → 7 worlds with genericness scores → machine-randomize among those ≤ 40 → propose 3 directions → color and font strategy → 7-slot direction contract (with a DOSE slot saying where the standout move lives) → guess test. Never randomize in your head. Never pick by taste.

Skip randomizing when the user or brief pins both the world and the first view. Keep a real brand and build the world around it (purple gradient and glow don't count as brand unless the user says so). A section or component on a page that already has a world inherits it. A whole new page in an existing world randomizes the structure per `direction.md`.

### 2. Design plan (appended to the contract, max half a page)

Color strategy + 4–6 hex named for the world · 1–2 font families with roles and random result · ASCII wireframe of the FIRST VIEWPORT + whole-page rhythm · one signature move with a concrete name. Then check the plan against the brief before coding: every brief item is in the plan, primary action is in the first view, doesn't match the 4 saturated looks.

Want multiple variants: `references/variants.md`. Have a reference site or image: `tools/extract-taste/GUIDE.md`.

**Stop and wait for the user** after showing 3 directions + contract + plan for big jobs. Skip when the user says just do it or the job is small: build the randomized pick and mention the other 2 in the report.

### 3. Build

Read `references/craft-floor.md` **before every UI edit, even small ones**, then follow `references/build.md` (9 passes with numeric values, per mode). Thai present: read `references/thai-typography.md`. Need images: read `references/visuals.md`.

### 4. States, checks and verdict

Actually check every state the job touches (empty, loading, error, long data, mobile, keyboard). Screenshot only main states and mobile; assert the rest via Playwright or DOM. Reading code and saying it should work doesn't count.

Then do `references/finish-review.md`: slop-scan (fix every "ห้าม" item) → check first view by hand → new page or redesign: send to a subagent that hasn't seen the history to judge ship / fix / rebuild / recapture, because the maker can't see the average in their own work. Max 2 check-fix loops. Keep the best version.

## Pre-ship check

Any "yes" → go back and fix:

1. Swap product name and it works for another business, or look is guessable from category + "don't look AI"
2. New page has no random result in the contract's FORM (and wasn't pinned)
3. Boldness doesn't match mode: Operate/Read decorated into weirdness, or Persuade/Experience plain enough to be a template, or the world is reduced to an accent on a neutral template
4. Primary action not in first view; any `href="#"` or button that does nothing when clicked
5. Haven't viewed empty / error / mobile, or haven't walked task #1's flow to success on the real page
6. slop-scan still has a "ห้าม" item or a "เตือน" item with no reason from the brief
7. New page or redesign hasn't passed the separate reviewer (or didn't tell the user it was reviewed in the same context)
8. A user-approved image exists but hasn't been screenshot-compared section by section (the model always believes it matched the image, when it didn't)
9. Mentally remove the world's words and props and the first view doesn't say what's sold and why it's desirable; real things (food, people, places, vehicles) drawn with basic shapes larger than icons; or "รอข้อมูล" labels, gray boxes, or explanations of your assumptions appear on the page

## Reporting and talking

- Talk to the user in Thai. One line of reasoning per color or font choice. Propose a short plan before starting big jobs.
- Report: contract with random result and the 2 unchosen directions; a few lines on what changed; slop-scan result and reviewer verdict; claims the user must confirm; say plainly if you haven't viewed the real page.
- Image generation costs money: show prompt, model, size, then ask before running.

## Supporting files

`direction.md` pick direction (step 1) · `modes.md` 4 modes · `ux-flow.md` flow, states, Thai forms, microcopy (step 0) · `craft-floor.md` minimum floor (before every edit) · `build.md` 9 passes + numeric values (step 3) · `thai-typography.md` Thai · `finish-review.md` closing review (step 4) · `visuals.md` `effects.md` `refs.md` images and techniques · `variants.md` multiple variants · `native.md` native apps · `critique.md` `commands.md` `tells.md` review modes, subcommands, audit · `tools.md` extra tools and scripts · `research.md` research sources (don't read while working)

---

Parts from unslop created by Damir Sokolovsky ([@heydamir](https://x.com/heydamir)), who started the Unslopping series on X, licensed CC BY 4.0; this credit must be kept in every copy or adaptation. Tools in `tools/` come from Julien Thibeaut's (ibelick) ui-skills, MIT license. Parts adapted from Paul Bakaus's Impeccable ([pbakaus/impeccable](https://github.com/pbakaus/impeccable)) are Apache 2.0 licensed. File list and changes are in `licenses/NOTICE-impeccable.md`.
