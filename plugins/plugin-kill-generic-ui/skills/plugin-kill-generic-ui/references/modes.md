# Screen modes: boldness must fit the viewer's task

Adapted from Impeccable (Paul Bakaus, Apache-2.0). See notes in `licenses/NOTICE-impeccable.md`.

**Read only this table and the chosen mode's section.** Don't read the whole file.

Pick the mode from **the screen being built**, not the whole product: a dev tool's landing page is still Persuade; a fashion brand's docs page is still Read. Write the mode in direction line 1 (after "screen's main job").

| Mode | Viewer comes to | Examples | Boldness shows through |
| --- | --- | --- | --- |
| **Persuade** | decide and act | landing, marketing, pricing, sign-up | clear direction; brand world owns the space; real images when the brief needs them |
| **Operate** | get work done | apps, dashboard, admin, settings, tables, tools | precision and calm; familiar patterns are a plus |
| **Read** | understand something | docs, articles, guides, changelog | structure for understanding first; brand world lives in the frame, not the reading column |
| **Experience** | be with the work | portfolio, gallery, showcase | the work leads from the first view; chrome recedes |

Persuade and Experience: go all in, bold, with a point of view. Committed / Full palette / Drenched color strategies allowed (`direction.md` step 5).
Operate and Read: boldness is precision, restraint and deliberately chosen familiarity.

## Persuade

- First view must make the offer understood and desirable, have a visible action, and prove what only this product can do.
- The action must be real and usable, but an **entry point** smaller than the focal point: airline = route and date search fields; clinic = open time slots; shop = add-to-cart button; or one prominent button leading to the full form on the same page. Decorative links pointing elsewhere don't count. A multi-field form that takes over the first view and buries what's sold is wrong. Values chosen in the entry carry into the full form as editable values, not re-asked as new fields; the full form sits no more than one screen below. The main task completes on one page. The entry must be alive: changing date, size or option instantly updates the focal point or nearby price on the same screen.
- The brand world may be the page's "structure" but never its "painting" or "cosplay costume": controls don't turn into props; menus embedded in a storefront still read as links; text on materials stays readable text; the primary button is clearly clickable; the next section starts as a section, not a continuing painting.
- **Material coverage:** the world's material is the background and main surfaces; the world's font sets headings. A world reduced to an accent on a neutral template = the category default with a sticker. But coverage isn't performing everywhere: **one standout move**; everything else just sits in the world's material, no theater. More clutter is louder, not bolder.
- Two extremes that kill direction: the page is a full-screen poster with nothing usable, or a generic product page (heading + tagline + button, then a row of equal cards). Split hero (text left, product right, badge row below) is a template whatever color it's painted.
- Object worlds (book, shop, sign): show one object, one angle, one scale, true to real form. A book opens to two pages; no third page.

## Experience

The work leads from the first viewport. Everything that isn't the work (menu, name, contact) is quiet and small. Apply the "structure, not painting" rule as in Persuade.

## Read

- The reader's question leads. Wayfinding and comprehension must never suffer at any step. Docs read as docs, articles as articles.
- **World owns the frame; reading column stays calm.** Frame = masthead, nav bar, background, title and section heads, code/table/callout styling. Use full color and signature font there. Reading column: reading font, real contrast, line length 60–75 characters (Thai: see `thai-typography.md`), nothing moving behind text.
- Models that transfer well: reference books, transit timetables, field guides, technical manuals, newspaper navigation. Tools or UI from the user's world usually become costumes; take only type, color, density and one signature.
- Monospace for code, parameters, small labels; not body or headings.
- Check: does the reader know where they are and where to go next? Is the content comfortable to read? Then cover the product name: if it could be anyone's docs = frame hasn't taken the world. If it reads as art before document = world spilled into the column; pull back.

## Operate (deep dive)

**Product slop test:** does someone familiar with this product type trust the screen instantly, or stop to think at every slightly-off component? Product UI fails not by blandness but by **unjustified strangeness**: over-styled buttons, mismatched form controls, excess motion, display fonts in labels, reinvented affordances for standard tasks. Good tools disappear into the work.

**The world gives 4 things, only these:** type, palette, density and one signature move. **Never layout, navigation pattern or controls.** Worlds from work tools (terminal, control room, cockpit) or movie UI, taken whole, become costumes on a work screen: terminal F-key bars, gauge bezels, ledger paper instead of tables. All banned.

- **First view: write the shell first:** nav, what each work area is for, data read first and its state. Then say where the signature move lives. **Name the move concretely, and the move must be a way of showing data** ("hourly rain drawn as a radar strip under the day header", "service health drawn as a metro map"). A world that shows up only as a color set hasn't found its move. If the move makes row heads, cards or columns look like objects (highway signs, tear-off calendar pages, fabric patterns, tickets), cut it; in our tests judges read these as costumes on a work screen every time. Then make the move the first thing seen on screen: clearly sized (full width of the work area, not a dot in a card) and the only place with saturated color; everything else quiet. A clean work screen with nothing standing out gets low wow from judges.
- **Work screen focal point:** the work-area header is one sentence stating the current problem in words, heading size ("ยังไม่มีทีม 3 งาน · พฤหัสเสี่ยงฝน 2 งาน"), paired with one next-task button beside it. No problems: say all clear. Never a row of number cards. Actions that leave pending work for someone (moved a date, must notify customer) get a pending tag on that item until done. Every external data block has loading and fetch-failed states.
- **Real data on screen:** product name, plausible values with units, real labels, and **one interesting state** (alert, degraded service, empty filter result). No placeholder boxes. Key numbers that change over time show recent history with the point where change began.
- **Numbers and charts:** between hierarchy levels change only one or two of size, weight, color; labels always quieter than values (dark value, gray label). Bars start at zero, no dual Y axes, label lines/bars directly instead of a legend, at most 5–7 category colors. With color removed, status and hierarchy must still read from lightness differences.
- **Actions keep data honest:** a change that commits (assign, move, cancel) happens on an explicit press, never on radio change or arrow keys. Show a broken constraint (a person or resource double-booked, overlapping slots) before the commit, with the fix one press away; never allow it silently. Removing or undoing an assignment is always possible. Each problem type gets its own encoding (unassigned ≠ at risk); one color never carries two problems. Thai labels in dense views stay ≥ 14px: get density from spacing and fewer columns, not smaller Thai text. Never print a data-freshness stamp ("อัปเดตล่าสุด 08:00") the brief didn't give; compute it from page load or leave it out.
- **Polish bar is the best product in the category:** straight grid, consistent spacing, real type scale, clear hierarchy. The signature move is added on an already clean screen, never replaces cleanliness.
- **Self-check:** cover the name — does it still read as a product in this category? Can a user work from this screen? Is it at least as clean as the category standard and more distinctive? If it reads as a world object first = over-styled; pull back to the 4 things.

- **Type** — one family is usually enough. Fixed rem scale, not fluid (clamp headings that shrink in sidebars look worse). Step ratio 1.125–1.2. Data tables may run 120 characters.
- **Color** — the world's palette does real work: colored shell (colored rail or header, tinted background), status colors, data series colors, selection color, and the signature move. **A gray screen with one accent is the category default without the category's polish, not restraint.** Status colors (red critical, orange degraded) sit on the palette only where meaningful. Full status set (hover focus active disabled selected loading error warning success info). A second neutral layer for sidebar/toolbar (slightly warmer or cooler than content background). One screen may go full color with reason, e.g. onboarding welcome.
- **Layout** — structural responsiveness (collapsing sidebar, responsive tables, columns per breakpoint), not fluid type.
- **Component** — every clickable has default hover focus active disabled loading error; loading uses skeleton; empty state teaches usage; one shape set for buttons, forms, icons system-wide; dropdowns must escape `overflow: hidden` containers (use `<dialog>`, popover API, `position: fixed` or portal).
- **Motion** — 150–250ms, state communication only. No page-load animation sequences.
- **Banned** — "บันทึก" buttons looking different in two places (one is wrong); display fonts in labels/buttons/data; reinvented scrollbars, forms, modals for coolness; saturated color on inactive states; modal as first idea (try inline or progressive disclosure first).
- **Allowed** — system fonts; standard menus (top bar + side nav, breadcrumb, tab, command palette); high density when users need it; consistency over novelty (keep delight for moments, not the whole page).

## Modes and subcommands

Commands in `commands.md` are interpreted per mode, e.g. `quieter` on Persuade = calmer color, more whitespace, point of view intact; on Operate = less noise, flatter cards, less color and motion, so the tool disappears into the work.
