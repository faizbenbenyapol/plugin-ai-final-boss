# Changelog

## 1.1.1 — 2026-12-12

- **ย้ายบ้านมาอยู่ใน [plugin-ai-final-boss](https://github.com/faizbenbenyapol/plugin-ai-final-boss)** รวมกับปลั๊กอินตัวอื่นของผู้เขียน ติดตั้งด้วย `/plugin install plugin-kill-generic-ui@ai-final-boss`
- homepage และ repository ใน `plugin.json` ชี้มาที่ repo ใหม่ ตัวสกิลไม่เปลี่ยน
- tag และ release ใช้รูป `plugin-kill-generic-ui-vX.Y.Z`

## 1.1.0 — 2026-12-09

ผสาน [Impeccable](https://github.com/pbakaus/impeccable) ของ Paul Bakaus (Apache-2.0)

- เพิ่ม `references/modes.md`: 4 โหมดของหน้าจอ (Persuade / Operate / Read / Experience) กำหนดว่าจะกล้าหรือนิ่งแค่ไหน และให้ direction บรรทัดแรกระบุโหมด
- เพิ่ม `references/craft-floor.md`: พื้นขั้นต่ำที่ต้องอ่านก่อนแก้ UI ทุกครั้ง (contrast, เงา, ระยะ, ตัวอักษร, motion, สถานะ, พื้นผิวเบราว์เซอร์) และรายการที่ปฏิเสธ
- เพิ่ม `references/critique.md`: `critique` ให้คะแนนฮิวริสติก Nielsen 10 ข้อ /40 + ภาระทางความคิด + persona 5 แบบ และ `audit` เชิงเทคนิค 5 มิติ /20 ความรุนแรง P0–P3
- เพิ่ม `references/commands.md`: คำสั่งย่อย 18 ตัว (`init` → PRODUCT.md, `shape`, `polish`, `bolder`, `quieter`, `distill`, `harden`, `onboard`, `animate`, `colorize`, `typeset`, `layout`, `delight`, `overdrive`, `clarify`, `adapt`, `optimize`, `extract`)
- เพิ่ม `references/native.md`: แนวทาง iOS HIG และ Material 3 พร้อมวิธีตรวจบน Simulator/emulator
- SKILL.md: ตารางคำสั่งย่อย, กติกา "ขัดเงารักษาของเดิม ออกแบบใหม่แทนที่", อ่าน PRODUCT.md ก่อนเริ่ม, เช็กลิสต์ก่อนส่งเพิ่มเป็น 12 ข้อ, ลำดับเมื่อกฎขัดกันเพิ่มแนวทางแพลตฟอร์ม native
- ไม่รวม CLI engine, live mode, hooks ของ Impeccable; ตัว detector ใช้เมื่อติดตั้งอยู่แล้วเท่านั้น
- เพิ่ม `licenses/impeccable-Apache-2.0.txt` และ `licenses/NOTICE-impeccable.md`

## 1.0.0 — 2026-12-09

เวอร์ชันแรก รวม 4 แหล่งเป็นสกิลเดียว

- แกนหลักจาก anti-ai-ui: UX ก่อนหน้าตา ตารางสถานะ กฎตัวอักษรไทย เช็กลิสต์ก่อนส่ง
- เพิ่มจาก unslop: direction (โลก / moment / signature), 9 pass, ค่าเริ่มต้น (tokens), ระดับ slop หนัก/เบา/ไม่มี, แนวทางภาพ hero, `scripts/snapshot.mjs`
- เพิ่มจาก frontend-design: 5 กลุ่มหน้าตาที่ AI ชอบออกมาซ้ำ แนวทาง copy
- เพิ่มจาก ui-skills: เครื่องมือเฉพาะทาง 11 ตัวใน `tools/`
- แก้กฎที่ขัดกัน (ฟอนต์ค่าเริ่มต้น, mono กับ label, ชุดสีตั้งต้น) และตั้งลำดับเมื่อกฎขัดกัน
- ตัด baseline-ui, session-reels, วิดีโอ story ของ unslop, กฎ RTL และ CJK
