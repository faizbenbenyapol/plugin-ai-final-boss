#!/usr/bin/env node
// slop-scan: หาลายเซ็น "งาน AI" ที่จับได้ด้วยโค้ดในไฟล์ UI (ไม่มี dependency)
// รับ: path ของไฟล์หรือโฟลเดอร์ (หลายตัวได้), --json ให้ผลเป็น JSON
// คืน: exit 1 เมื่อเจอข้อระดับ "ห้าม", exit 0 เมื่อเจอแค่ "เตือน" หรือไม่เจอ
// อ่านไฟล์อย่างเดียว ไม่รันโค้ดในไฟล์ที่สแกน
import { readFileSync, readdirSync, statSync } from 'node:fs';
import { join, extname, relative } from 'node:path';

const EXTS = new Set(['.html', '.htm', '.css', '.scss', '.jsx', '.tsx', '.js', '.ts', '.vue', '.svelte', '.astro', '.mdx']);
const SKIP_DIRS = new Set(['node_modules', '.git', 'dist', 'build', '.next', 'out', 'coverage', 'vendor']);
const BAN = 'ห้าม';
const WARN = 'เตือน';

// ฟอนต์ติดปาก AI (ดู references/direction.md ขั้นที่ 5)
const REFLEX_FONTS = ['Inter', 'Poppins', 'Geist', 'Manrope', 'Plus Jakarta Sans', 'DM Sans', 'DM Serif', 'Outfit', 'Syne',
  'Space Grotesk', 'Space Mono', 'IBM Plex', 'Instrument Sans', 'Instrument Serif', 'Fraunces', 'Playfair Display',
  'Cormorant', 'Lora', 'Crimson', 'Newsreader', 'Kanit', 'Prompt', 'Mitr'];
const SERIF_NAMES = /(?<!sans-)\bserif\b(?!-)|Fraunces|Playfair|Cormorant|Lora|Crimson|Newsreader|Instrument Serif|DM Serif|Source Serif|Libre Baskerville|EB Garamond|Garamond|Georgia|Times/i;

const args = process.argv.slice(2);
const asJson = args.includes('--json');
const targets = args.filter(a => a !== '--json');
if (!targets.length) {
  console.error('ใช้: node slop-scan.mjs <ไฟล์หรือโฟลเดอร์> [...] [--json]');
  process.exit(2);
}

function walk(p, out) {
  let st;
  try { st = statSync(p); } catch { console.error(`ไม่พบ ${p}`); return; }
  if (st.isDirectory()) {
    for (const name of readdirSync(p)) if (!SKIP_DIRS.has(name)) walk(join(p, name), out);
  } else if (EXTS.has(extname(p).toLowerCase()) && st.size < 2_000_000) out.push(p);
}

// ---------- สี ----------
function parseColors(s) {
  const out = [];
  for (const m of s.matchAll(/#([0-9a-f]{8}|[0-9a-f]{6}|[0-9a-f]{3,4})\b/gi)) {
    let h = m[1];
    if (h.length <= 4) h = [...h.slice(0, 3)].map(c => c + c).join('');
    out.push(rgbToHsl(parseInt(h.slice(0, 2), 16), parseInt(h.slice(2, 4), 16), parseInt(h.slice(4, 6), 16)));
  }
  for (const m of s.matchAll(/rgba?\(\s*(\d+)[ ,]+(\d+)[ ,]+(\d+)/gi)) out.push(rgbToHsl(+m[1], +m[2], +m[3]));
  for (const m of s.matchAll(/hsla?\(\s*([\d.]+)(?:deg)?[ ,]+([\d.]+)%[ ,]+([\d.]+)%/gi)) out.push({ h: +m[1] % 360, s: +m[2] / 100, l: +m[3] / 100 });
  return out;
}
function rgbToHsl(r, g, b) {
  r /= 255; g /= 255; b /= 255;
  const max = Math.max(r, g, b), min = Math.min(r, g, b), l = (max + min) / 2;
  if (max === min) return { h: 0, s: 0, l };
  const d = max - min;
  const s = l > 0.5 ? d / (2 - max - min) : d / (max + min);
  let h = max === r ? (g - b) / d + (g < b ? 6 : 0) : max === g ? (b - r) / d + 2 : (r - g) / d + 4;
  return { h: h * 60, s, l };
}
const saturated = c => c.s >= 0.35 && c.l > 0.15 && c.l < 0.9;
const hueGap = (a, b) => { const d = Math.abs(a - b) % 360; return d > 180 ? 360 - d : d; };
const isPurpleBlue = c => saturated(c) && c.h >= 225 && c.h <= 320;

// เงาสีที่ offset 0 แต่มี blur (glow) ไม่นับวงแบบ 0 0 0 Npx ที่ใช้ทำ focus ring
function isGlow(ln) {
  const decl = ln.match(/(?:box-shadow|text-shadow)\s*:\s*([^;}]+)|drop-shadow\(([^)]*\))|shadow-\[([^\]]+)\]/i);
  if (!decl) return false;
  const val = (decl[1] || decl[2] || decl[3]).replace(/_/g, ' ');
  return val.split(/,(?![^(]*\))/).some(part => {
    const nums = [...part.replace(/(rgba?|hsla?)\([^)]*\)/gi, '').matchAll(/(-?[\d.]+)(px|rem|em)?/g)].map(m => parseFloat(m[1]) * (m[2] === 'rem' || m[2] === 'em' ? 16 : 1));
    return nums.length >= 3 && nums[0] === 0 && nums[1] === 0 && nums[2] >= 4 && parseColors(part).some(c => c.s >= 0.3);
  });
}

// ---------- บล็อก CSS (แบบหยาบ พอสำหรับตรวจ) ----------
function cssBlocks(text) {
  const blocks = [];
  for (const m of text.matchAll(/([^{}]*)\{([^{}]*)\}/g)) {
    blocks.push({ selector: m[1].trim().split('\n').pop().trim(), body: m[2], index: m.index + m[1].length });
  }
  for (const m of text.matchAll(/style\s*=\s*(?:"([^"]*)"|\{\{([^}]*)\}\})/g)) {
    blocks.push({ selector: '(inline style)', body: m[1] ?? m[2], index: m.index });
  }
  return blocks;
}

function scanFile(file) {
  const text = readFileSync(file, 'utf8');
  const lines = text.split('\n');
  const lineAt = idx => text.slice(0, idx).split('\n').length;
  const isCssOnly = /\.(s?css)$/i.test(file);
  const hits = [];
  const add = (level, rule, line, hint) => hits.push({ level, rule, line, hint });

  // ข้อที่ดูทีละบรรทัด
  lines.forEach((ln, i) => {
    const n = i + 1;
    if (/background-clip\s*:\s*text|\bbg-clip-text\b/i.test(ln)) add(BAN, 'gradient-text', n, 'gradient บนตัวอักษร ใช้น้ำหนักหรือขนาดแทน');
    if (/gradient|\bfrom-\w|\bvia-\w|\bto-\w/i.test(ln)) {
      const cs = parseColors(ln).filter(saturated);
      const tw = /\b(from|via|to)-(indigo|violet|purple|fuchsia)-\d/.test(ln);
      if (tw || cs.filter(isPurpleBlue).length >= 2 || (cs.some(isPurpleBlue) && cs.length >= 2)) add(BAN, 'purple-gradient', n, 'gradient น้ำเงิน-ม่วง/ม่วง-ชมพู คือลายเซ็น AI อันดับหนึ่ง');
      else if (cs.length >= 2 && cs.some((a, j) => cs.some((b, k) => k > j && hueGap(a.h, b.h) > 30))) add(WARN, 'cross-hue-gradient', n, 'gradient ข้ามเฉดสี ไล่ได้แค่ในสีกลางเดียว หรือใช้บล็อกสีทึบแทน');
    }
    if (isGlow(ln)) add(BAN, 'glow', n, 'เงาสีที่ offset 0 และเบลอ (glow/halo) คือของประดับ เงาต้องมี offset และนุ่ม (วง focus แบบ 0 0 0 3px ไม่นับ)');
    if (/backdrop-filter\s*:\s*blur|backdrop-blur/i.test(ln)) add(WARN, 'glass', n, 'glass/blur เป็นของประดับ ใช้เมื่อมีหน้าที่จริงเท่านั้น');
    if (/box-shadow\s*:\s*-?[1-9]\d*px\s+-?[1-9]\d*px\s+0(px)?\s+[#rbv(a-z]/i.test(ln) || /shadow-\[-?\d+px_-?\d+px_0/.test(ln))
      add(WARN, 'hard-offset-shadow', n, 'เงาแข็งแบบ offset ใช้ได้เฉพาะโลก neobrutalist ที่เลือกจริง');
    if (/\bborder-[lr]-(?:[2-9]|\[[2-9]px\])\b/.test(ln)) add(BAN, 'side-stripe', n, 'แถบสีข้างเดียวของกล่อง ใช้ขอบเต็ม พื้นอมสี หรือไอคอนนำหน้าแทน');
    if (/\buppercase\b/.test(ln) && /\btracking-(wide|wider|widest|\[)/.test(ln)) add(BAN, 'eyebrow', n, 'label ALL CAPS เว้นช่องไฟ (eyebrow) ลบทิ้ง');
    if (/\b100vh\b|\bh-screen\b|\bmin-h-screen\b/.test(ln)) add(WARN, 'vh', n, 'ใช้ 100dvh (h-dvh) แทน 100vh บนมือถือ');
    if (/lorem ipsum|feature (one|two|three)\b|john doe|jane doe/i.test(ln)) add(BAN, 'placeholder', n, 'ข้อความแทนที่ ใช้ของจริงของโปรดักต์');
    if (/\bhref\s*=\s*["']#["']/.test(ln)) add(WARN, 'dead-link', n, 'ลิงก์ href="#" ที่ไม่ไปไหน ทำให้ action ใช้ได้จริงหรือเอาออก');
    if (/transition\s*:\s*all\b|\btransition-all\b/.test(ln)) add(WARN, 'transition-all', n, 'ระบุ property ที่ animate (transform, opacity, color) แทน all');
    if (/grid-template-columns\s*:\s*repeat\(\s*3\s*,\s*(1fr|minmax)|\bgrid-cols-3\b/.test(ln)) add(WARN, 'three-up-grid', n, 'กริด 3 ช่องเท่ากัน ตรวจว่าไม่ใช่แถวการ์ดไอคอน+หัวข้อ+ข้อความ');
    if (/font-family|fontFamily|fonts\.googleapis|fonts\.bunny|family=|@fontsource/i.test(ln)) {
      const raw = ln.replace(/\+/g, ' ');
      const found = REFLEX_FONTS.filter(f => new RegExp(`(^|[^\\w])${f.replace(/ /g, '\\s')}(?=[^\\w]|$)`, 'i').test(raw));
      if (found.length) add(WARN, 'reflex-font', n, `${found.join(', ')} อยู่ในลิสต์ฟอนต์ติดปาก AI ต้องมีเหตุผลที่ฟอนต์อื่นตอบไม่ได้ (references/direction.md ขั้น 5)`);
    }
    if (!isCssOnly) {
      const noCode = ln.replace(/["'`][^"'`]*["'`]\s*:/g, '');
      if (/\p{Extended_Pictographic}/u.test(noCode.replace(/[©®™]/g, ''))) add(BAN, 'emoji', n, 'อีโมจิแทนไอคอนหรือของประดับ ใช้ไอคอน SVG ชุดเดียว');
    }
  });

  // ข้อที่ดูทั้งบล็อก CSS
  for (const b of cssBlocks(text)) {
    const body = b.body;
    const line = lineAt(b.index);
    if (/text-transform\s*:\s*uppercase/i.test(body)) {
      const ls = body.match(/letter-spacing\s*:\s*([\d.]+)(em|rem|px)/i);
      if (ls && ((ls[2] === 'px' && +ls[1] >= 1) || (ls[2] !== 'px' && +ls[1] >= 0.05))) add(BAN, 'eyebrow', line, `ALL CAPS + letter-spacing กว้างใน "${b.selector}" ลบ label ทิ้ง`);
    }
    const side = body.match(/border-(left|right|inline-start|inline-end)(?:-width)?\s*:\s*([2-9]|1\d)px/i);
    if (side && !/(^|[;\s])border\s*:\s*[1-9]/i.test(body)) add(BAN, 'side-stripe', line, `แถบสีข้างเดียวใน "${b.selector}" ใช้ขอบเต็ม พื้นอมสี หรือไอคอนนำหน้าแทน`);
  }

  // นับทั้งไฟล์
  const count = re => (text.match(re) || []).length;
  if (!isCssOnly && count(/→|&rarr;/g) >= 3) add(WARN, 'arrow-cta', 0, `ลูกศร → ${count(/→|&rarr;/g)} จุด ต่อท้ายลิงก์และปุ่มคือของประดับเทมเพลต`);
  if (!isCssOnly && count(/ · |&middot;/g) >= 3) add(WARN, 'middot-meta', 0, `meta คั่นจุดกลาง ${count(/ · |&middot;/g)} จุด`);
  if (count(/>\s*0[1-9]\s*(?:[<./—–-])/g) >= 3) add(WARN, 'section-numbers', 0, 'เลข section 01 / 02 / 03 ใช้เมื่อลำดับเป็นข้อมูลที่ต้องรู้เท่านั้น');
  if (count(/\b(?:text|bg|border)-slate-\d{2,3}\b/g) >= 10) add(WARN, 'raw-tailwind-palette', 0, 'ใช้ Tailwind palette ดิบ (slate) ทั้งชุด ย้อมสีกลางจากโลกของ direction');

  const radii = [...text.matchAll(/border-radius\s*:\s*([^;}"]+)/gi)].map(m => m[1].trim())
    .concat([...text.matchAll(/\brounded(-[a-z0-9[\]]+)?\b/g)].map(m => m[0]).filter(r => !/rounded-(none|full)/.test(r)));
  if (radii.length >= 8) {
    const freq = {}; radii.forEach(r => { freq[r] = (freq[r] || 0) + 1; });
    const top = Math.max(...Object.values(freq));
    if (top / radii.length >= 0.85) add(WARN, 'uniform-radius', 0, `radius เดียวกัน ${top}/${radii.length} ที่ ทั้งหน้าเป็นกล่องมนเท่ากัน`);
  }
  const shadows = [...text.matchAll(/box-shadow\s*:\s*([^;}"]+)/gi)].map(m => m[1].trim()).filter(s => s !== 'none');
  if (shadows.length >= 4) {
    const freq = {}; shadows.forEach(s => { freq[s] = (freq[s] || 0) + 1; });
    const [val, top] = Object.entries(freq).sort((a, b) => b[1] - a[1])[0];
    if (top >= 4) add(WARN, 'same-shadow', 0, `เงาเดียวกัน (${val}) ${top} ที่ ระดับชั้นต้องต่างตามความสำคัญ`);
  }

  // 4 หน้าตาที่อิ่มตัว (references/direction.md ขั้น 7)
  const colors = parseColors(text);
  const fontDecl = [...text.matchAll(/(?:font-family|fontFamily)\s*:\s*([^;}\n]+)/gi)].map(m => m[1]).join(' ') + ' ' + [...text.matchAll(/family=([^&"']+)/g)].map(m => decodeURIComponent(m[1]).replace(/\+/g, ' ')).join(' ');
  const hasSerif = SERIF_NAMES.test(fontDecl);
  const hasMono = /mono|courier|consolas|menlo/i.test(fontDecl);
  const cream = colors.some(c => c.l >= 0.88 && c.l < 0.985 && c.h >= 25 && c.h <= 60 && c.s >= 0.15);
  const terracotta = colors.some(c => c.h <= 25 && c.s >= 0.45 && c.l >= 0.35 && c.l <= 0.65);
  const nearBlack = colors.some(c => c.l <= 0.09);
  const neon = colors.some(c => c.s >= 0.7 && c.l >= 0.45 && c.l <= 0.75 && ((c.h >= 65 && c.h <= 200) || (c.h >= 285 && c.h <= 335)));
  const italic = /font-style\s*:\s*italic|<em\b|<i\b|\bitalic\b/.test(text);
  const hairline = count(/border(-top|-bottom)?\s*:\s*1px\s+solid/gi) >= 3;
  const hardShadow = hits.some(h => h.rule === 'hard-offset-shadow');
  const thickBlack = /border(-\w+)?\s*:\s*[2-9]px\s+solid\s+(#000\b|#000000|black|#111\b)/i.test(text);
  if (cream && hasSerif && terracotta) add(WARN, 'saturated-look-1', 0, 'พื้นครีม + serif + ส้มดินเผา/แดง = หน้าตา "หนี AI" ที่ AI ทำบ่อยที่สุด ถ้า brief ไม่ได้ขอ กลับไป direction.md ขั้น 3');
  if (nearBlack && neon) add(WARN, 'saturated-look-2', 0, 'พื้นเกือบดำ + accent นีออนสีเดียว เป็นหน้าตาที่อิ่มตัว ถ้า brief ไม่ได้ขอ กลับไป direction.md ขั้น 3');
  if (hasSerif && italic && hasMono && hairline) add(WARN, 'saturated-look-3', 0, 'serif ตัวเอียง + mono ตัวเล็ก + เส้นบาง = หน้าตาบรรณาธิการที่อิ่มตัว ถ้า brief ไม่ได้ขอ กลับไป direction.md ขั้น 3');
  if (hardShadow && thickBlack) add(WARN, 'saturated-look-4', 0, 'ขอบดำหนา + เงาแข็ง offset = neobrutalist ที่อิ่มตัว ถ้า brief ไม่ได้ขอ กลับไป direction.md ขั้น 3');

  return hits;
}

const files = [];
targets.forEach(t => walk(t, files));
const report = files.map(f => ({ file: relative(process.cwd(), f) || f, hits: scanFile(f) })).filter(r => r.hits.length);
const bans = report.reduce((n, r) => n + r.hits.filter(h => h.level === BAN).length, 0);
const warns = report.reduce((n, r) => n + r.hits.filter(h => h.level === WARN).length, 0);

if (asJson) {
  console.log(JSON.stringify({ files: files.length, bans, warns, report }, null, 2));
} else {
  for (const r of report) {
    console.log(`\n${r.file}`);
    for (const h of r.hits.sort((a, b) => (a.level === b.level ? a.line - b.line : a.level === BAN ? -1 : 1)))
      console.log(`  ${h.level.padEnd(5)} ${h.line ? `บรรทัด ${String(h.line).padEnd(5)}` : 'ทั้งไฟล์    '} ${h.rule.padEnd(20)} ${h.hint}`);
  }
  console.log(`\nสแกน ${files.length} ไฟล์: ห้าม ${bans} จุด, เตือน ${warns} จุด`);
  if (!bans && !warns) console.log('ไม่เจอลายเซ็นเชิงกลไก (ยังต้องตรวจด้วยตาตาม references/finish-review.md)');
}
process.exit(bans ? 1 : 0);
