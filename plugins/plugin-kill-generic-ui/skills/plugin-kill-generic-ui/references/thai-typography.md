# Thai typography for UI

Read this file when the work has Thai text. Many typography rules from Western work don't apply to Thai, and they're why much Thai work looks cheap despite good layout.

## What breaks Thai work (fix first)

| Problem | Cause | Fix |
| --- | --- | --- |
| Upper/lower vowels collide between lines | Western line-height (1.2–1.4) | Thai needs **1.6–1.9** for body; large headings no lower than 1.25 |
| Text looks cramped, hard to read | `tracking-tight` / negative letter-spacing | Thai: **never tighten letter-spacing**. 0 is correct; widen slightly only for very small text |
| ALL CAPS doesn't work | Thai has no uppercase | Emphasize with weight, size, color or spacing instead (a plus, since ALL CAPS eyebrows are already an AI signature) |
| Thai looks smaller than English on the same line | Many Thai fonts have x-heights different from their Latin pair | Pick a Thai font with a same-family Latin pair, or adjust `font-size-adjust` / separate sizes |
| Words break mid-word | Browsers break Thai poorly | Use `word-break: break-word` carefully, use `lang="th"`, avoid `text-align: justify` |
| Text overflows buttons | Thai is ~15–30% longer than English | Design buttons/labels with room for length; don't fix widths to the English text |

**Thai must not be smaller than Latin:** Thai body 16px+, smallest text 14px. Punsongserm et al. (2017) found Thai letters are distinguished by their heads (headless ฮ misread ~40%) and upper vowels and tone marks must be large enough. A survey of Thai government apps (2025) found too-small text and low contrast were the main problems. Use looped (headed) fonts for form text, hints and long body; keep loopless fonts for headings and display.

Also: don't use `text-transform: uppercase` on text mixed with Thai. Beware Thai fonts lacking full weights (the browser fakes bold and vowels skew) — check the font has the weights you'll actually use.

## Thai fonts

**Fonts that work well (free, mostly on Google Fonts)** This table lists safe choices for body text and Operate / Read pages, not a brand voice. For Persuade / Experience pages, find fonts from the direction's world, then randomize per `direction.md` step 5 (IBM Plex Sans Thai and Noto Sans Thai are the Thai fonts AI grabs most when Kanit/Prompt are banned).

| Font | Character | Suits |
| --- | --- | --- |
| IBM Plex Sans Thai | neutral, modern, same-family Latin pair | general UI, dashboards, work needing credibility |
| Noto Sans Thai / Noto Sans Thai Looped | very readable, full weights; looped version has Thai formality | long body, government/education |
| Sarabun | Thai government, familiar, readable | documents, forms, internal systems |
| Anuphan | modern, geometric, clean | new-era products, brands wanting to look clean |
| Bai Jamjuree | angular, characterful, fairly techy | tech, sports, work needing sharpness |
| LINE Seed Sans TH | friendly, round, readable on mobile | consumer apps, chat, services |
| Chonburi / Charmonman / Mali | display with clear mood | headings, logos, events (never for body) |

**Caution (not wrong, but so common in Thailand they became default)**
- **Kanit** and **Prompt** — overused into the standard look of an era of Thai web. Use only with a real reason.
- **Mitr**, **Athiti** — becoming common too
- Windows-bundled fonts (Tahoma, Cordia, Angsana) — feel like old documents. Use only deliberately.

**Quality Thai font sources**: Cadson Demak (free and commercial), Katatrad, fonts from the f0nt.com project for work needing a specific character

## Mixing Thai and English

Always list the Thai font first so a Latin font doesn't render Thai glyphs badly:

```css
font-family: "IBM Plex Sans Thai", "IBM Plex Sans", system-ui, sans-serif;
```

Pairing principles:
- Safest pairs are fonts designed as one family (IBM Plex Sans Thai + IBM Plex Sans, Noto Sans Thai + Noto Sans)
- When pairing across families, match x-height, stroke weight and letter width closely. Look at words with both Thai and English on one line.
- Numerals: use Arabic numerals consistently throughout (Thai numerals only when context truly calls for it, e.g. government documents), and use `tabular-nums` in tables

## Recommended defaults

```css
:root { --line-body: 1.75; --line-heading: 1.3; }

body {
  font-family: "IBM Plex Sans Thai", system-ui, sans-serif;
  font-size: 16px;          /* Thai: not below 15px on screen */
  line-height: var(--line-body);
  letter-spacing: 0;        /* never negative */
  -webkit-font-smoothing: antialiased;
}

h1, h2, h3 { line-height: var(--line-heading); letter-spacing: 0; }

/* very small text must be bigger and breathe more than Western */
.caption { font-size: 14px; line-height: 1.7; }
```

Line length: Thai reads comfortably at ~50–70 characters per line. Wider makes finding the next line hard, since there are no spaces between words to help.

## Check before shipping Thai work

1. Zoom into stacked upper vowel + tone mark spots (e.g. "เชื้อ", "ที่", "หนึ่ง") — do they hit the line above?
2. Try the longest possible text in every button and label — overflow? correct word breaks?
3. Look at lines mixed with English — do both languages look the same size?
4. Check bold weight — real bold from the font, or browser-faked?
5. On mobile, is the smallest text on the page still readable?
