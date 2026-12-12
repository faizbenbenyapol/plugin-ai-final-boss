# plugin-kill-generic-ui

สกิลสำหรับ Claude ที่ออกแบบหรือเก็บงาน UX/UI ให้มีตัวตน ไม่ดูเหมือนงาน AI หรือเทมเพลต

กติกาข้อเดียว: ถ้าเอาดีไซน์ไปวางบนโปรดักต์อื่นคนละธุรกิจได้โดยแทบไม่ต้องแก้ = ยังไม่ผ่าน

## ทำอะไรได้

- **สร้างใหม่:** เริ่มจาก flow และสถานะ แล้วหา direction จากโลกจริงของโปรดักต์ก่อนเขียนโค้ด
- **เก็บงานหน้าเดิม (unslop):** audit หาลายเซ็นงาน AI แล้วแก้ 9 รอบตามลำดับ: ระยะห่าง → สี → ไอคอน → copy → ตัวอักษร → layout → รายละเอียด → ภาพ → motion
- **ตรวจอย่างเดียว:** `critique` ให้คะแนน UX /40 พร้อม persona, `audit` คุณภาพโค้ด /20 หรือเขียนแผนให้คนอื่นทำ
- **คำสั่งย่อย:** ปรับทีละแกน: `bolder` `quieter` `distill` `polish` `harden` `onboard` `animate` `colorize` `typeset` `layout` `delight` `overdrive` `clarify` `adapt` `optimize` และ `init` (PRODUCT.md) `shape` (brief ก่อนโค้ด)
- **ความกล้าตามโหมดของหน้า:** Persuade / Operate / Read / Experience
- **แอป native:** iOS HIG และ Material 3
- **เครื่องมือเฉพาะทาง:** accessibility, SEO metadata, motion กระตุก, DESIGN.md, ดึงสไตล์จากเว็บอื่น, canvas, device frame, ภาพและวิดีโอโปรดักต์
- รองรับงานภาษาไทยโดยเฉพาะ (line-height, letter-spacing, ฟอนต์ไทย, ฟอร์มข้อมูลไทย)

## ติดตั้ง

**Claude Code (plugin)** ติดตั้งจาก marketplace `ai-final-boss` ซึ่งรวมปลั๊กอินทุกตัวไว้ที่ [plugin-ai-final-boss](https://github.com/faizbenbenyapol/plugin-ai-final-boss)

```
/plugin marketplace add faizbenbenyapol/plugin-ai-final-boss
/plugin install plugin-kill-generic-ui@ai-final-boss
```

**claude.ai / แอป Claude (skill)** — zip โฟลเดอร์ `skills/plugin-kill-generic-ui` แล้วอัปโหลดเป็นสกิล หรือดาวน์โหลดไฟล์ `plugin-kill-generic-ui-vX.Y.Z.plugin` จากหน้า [Releases](https://github.com/faizbenbenyapol/plugin-ai-final-boss/releases?q=plugin-kill-generic-ui&expanded=true) แล้วเปิดในแอป Claude

## โครงสร้าง

```
skills/plugin-kill-generic-ui/
├── SKILL.md              workflow หลัก (กฎสำคัญอยู่บนสุด ชี้ไปไฟล์ที่ต้องอ่าน)
├── references/           direction, modes, ux-flow, craft-floor, build, thai-typography, finish-review,
│                         visuals, effects, variants, native, critique, commands, tells, tools, research
├── tools/                เครื่องมือเฉพาะทาง 11 ตัว
├── scripts/              slop-scan.mjs สแกนลายเซ็นงาน AI, snapshot.mjs บันทึกหน้าเว็บสด
└── licenses/             สัญญาอนุญาตของต้นทาง
```

## เครดิต

- ส่วนที่มาจาก [unslop](https://github.com/heydamir/unslop) สร้างโดย Damir Sokolovsky ([@heydamir](https://x.com/heydamir)) สัญญาอนุญาต CC BY 4.0 ดัดแปลงโดยแปลเป็นไทย ย่อ และแก้กฎที่ขัดกับส่วนอื่น
- เครื่องมือใน `tools/` มาจาก ui-skills ของ Julien Thibeaut ([ibelick](https://github.com/ibelick)) สัญญาอนุญาต MIT
- โหมดของหน้าจอ, craft floor, critique/audit, คำสั่งย่อย และแนวทาง native ดัดแปลงจาก [Impeccable](https://github.com/pbakaus/impeccable) ของ Paul Bakaus สัญญาอนุญาต Apache 2.0 ดัดแปลงโดยแปลเป็นไทย ย่อ และตัดส่วนที่ต้องใช้ CLI ออก รายละเอียดใน `licenses/NOTICE-impeccable.md` (แนวทาง native มีต้นทางจาก platform-design-skills ของ ehmo, MIT)

สำเนาสัญญาอนุญาตอยู่ใน `skills/plugin-kill-generic-ui/licenses/`
