# Finish review: let fresh eyes judge

Adapted from the finish review step of Impeccable 4.13 (Paul Bakaus, Apache-2.0). See `licenses/NOTICE-impeccable.md`

Whoever just built the work can't see the average in it, because their context is full of their own reasons. The work always "looks OK" to its maker. This step lets someone who didn't see the process judge.

Use every time you build a new page or redesign (build mode, and edit mode with heavy slop). Small tweaks and subcommands may skip it but must still run slop-scan.

## 1. Mechanical scan (every job)

```bash
node <โฟลเดอร์สกิล>/scripts/slop-scan.mjs <ไฟล์หรือโฟลเดอร์ที่แก้>
```

The script has no dependencies. It reads html css jsx tsx vue svelte astro files and reports code-detectable signatures (gradient text, glow, eyebrow, one-side color stripe, hard shadow, emoji, stock fonts, saturated palettes, etc.). Level `ห้าม`: fix every item. Level `เตือน`: fix, or write a reason from the brief/direction for keeping it. `--json` gives JSON output.

Fix everything in one pass, then rerun once. Never loop item by item.

## 2. Collect evidence

Screenshot the first viewport at desktop (1440×900) and mobile (390×844). For interactive pages, also capture empty / error / long-data states. Wait for animations to finish before capturing. Open every image once to confirm it isn't blank or half-rendered.

**Check the first viewport by hand** (instead of impeccable's CLI): at 1440×900 and 390×844 the main action is visible without scrolling, no dead space, no `href="#"` or buttons that do nothing, no leftover unintended "ตัวอย่าง" label or placeholder, sticky header doesn't cover focus.

Can't capture (no browser): say so plainly and give the reviewer the code plus slop-scan output instead. The reviewer must know there are no images.

## 3. Send to a separate reviewer

With a subagent tool: start a new subagent **that can't see the chat history**. Send only:

- the user's request and the answers the user confirmed
- the direction contract (7 fields)
- paths of the built files, and screenshots
- latest slop-scan output
- paths of `references/craft-floor.md` and `references/direction.md` step 7

Instruct the reviewer:

> You are a design director who didn't make this. Your job is to find where it fell into the average, not to praise.
> 1. Guess test: given only the product category, could you guess this look? Given category + "don't look AI-made"?
> 2. Mentally remove the name and logo. Does it still belong to this product, or could it sit on another business?
> 3. Check against the contract field by field: is OWN-WORLD recognizable even without content? Does FIRST VIEWPORT match what's written? Does every action in STORY actually work? Is the signature move only where DOSE says, or do saturated color and patterns spread to every section?
> 4. Persuade/Experience: mentally remove the world's words and props. Does the first viewport still say what's sold and why it's desirable? Blurred-eye view: is there one focal point? Are controls disguised as props? Are real objects drawn with basic shapes, waiting-for-data labels, or gray boxes? Do sections open the same way repeatedly, with equal-weight borders on everything? Does the world own the main surfaces or is it just an accent on a template? / Operate: with the name hidden, does it still read as a product in this category? Does the main task really work? Does the world supply only type, palette, density and one signature move, or is it dressed as a tool kit? Is there real data with units and one state worth looking at? All modes: does sample data leak into descriptions or the payment step? Does the full form re-ask values already chosen? Are developer notes or test links left on the page?
> 5. Walk craft-floor's "Check" and "Reject" sections (read from the file, don't recall).
> 6. Persuade / Experience pages: write a 2-sentence competition-judge critique: the page's strongest point and **weakest point**. If the weakest point is any of these, do not rule `ship`: sections after the first viewport revert to plain heading + list + form blocks / first viewport is just a name on a color field or striped band, or a boxed data table / the world says nothing about what's sold or the work itself (highway signs for a music event) / the same choice appears twice in the first viewport / full-screen novelty type or saturated color reads as dated to the brief's audience / literal decor (pins, string, grommets, tassel curtains) instead of an idea. These are what real human judges docked most often in our tests.
> Answer with one verdict word: `ship` / `fix` / `rebuild` / `recapture`, then up to 10 fixes, each with a location (file, selector) and what it should be.

No subagent tool: do steps 1–6 yourself after building, reading only the contract, files and images as if seeing them for the first time. Then tell the user in one line that you reviewed in the same context.

## 4. Act on the verdict

- **ship** — report results, then go to the record step (DESIGN.md)
Total review-fix rounds max 2, and **keep the best version, not the latest** (ReLook research found iterative fixing can make things worse). If a fix round doesn't improve, stop and use the previous version.

- **fix** — fix only the reviewer's items, in one pass. Recapture the same set of shots and send to the same reviewer for a final look. Don't hunt for new issues yourself.
- **rebuild** — the work left the direction wholesale. Rebuild the named parts from the contract, then send for a full new review. Tell the user. On a second rebuild, ask the user first.
- **recapture** — evidence unusable (blank images, incomplete load). Recapture, then do a full new review.

## 5. Record

New page or new world: write/update DESIGN.md from what was actually built (use `tools/create-design-md/GUIDE.md`), not from the plan. Extensions within an existing world don't need a new DESIGN.md.
