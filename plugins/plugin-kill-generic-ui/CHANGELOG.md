# Changelog

## 1.2.1 — 2026-12-12

- `references/critique.md`: หัวรายงานตรวจงานใช้คำว่า "หมายเหตุ:" แทนป้ายอีโมจิ ⚠️ ให้ตรงกฎไม่ใช้อีโมจิเป็นป้ายของ repo และ agentic-engineering 0.21.1 ผลทดสอบ: ตรวจหน้าเดียวกันในบริบทเดียวเทียบรุ่น 1.2.0 หัวรายงานไม่มีอีโมจิแล้ว โทเค็นลดลง 1.8% คุณภาพรายงานใกล้เคียงเดิม

## 1.2.0 — 2026-12-12

ยกเครื่องตามแนวทาง Impeccable 4.13.8 และงานวิจัย UX/UI ปัจจุบัน ผลทดสอบ: 3 โจทย์ (landing ร้านหนังสือ, dashboard คิวคลินิก, landing API ที่อยู่ไทย) กรรมการ 3 คนให้คะแนนแบบไม่รู้ที่มา เทียบรุ่น 1.1.1 ที่สร้างด้วยคำสั่งเดียวกัน คะแนนรวมสูงขึ้นเล็กน้อย (40.1 เทียบ 39.5 จาก 50) **ความมีตัวตนสูงขึ้น 26%** (7.8 เทียบ 6.2 จาก 10) ได้ที่ 1 หรือเสมอที่ 1 ใน 6 จาก 9 การตัดสิน ใช้โทเค็นเท่าเดิม (เพิ่ม 0.5%) เทียบกับไม่ใช้สกิลคะแนนรวมสูงขึ้น 30%

- **เลือกทิศทางด้วยการสุ่มจริง** (`references/direction.md` ใหม่): เขียนร่องที่ห้ามเดิน → 7 โลกพร้อมคะแนนความโหล → สุ่มด้วยเครื่องจากตัวที่ ≤ 40 → เสนอ 3 ทาง → direction contract 6 ช่อง → ทดสอบการเดา อิงงานวิจัย Verbalized Sampling เพราะการห้ามทีละข้อแค่ย้ายค่าเฉลี่ย เพิ่มคำถามตามโหมดและการสุ่มโครงสำหรับหน้าใหม่ในโลกเดิม
- **ตรวจปิดงาน** (`references/finish-review.md` ใหม่): slop-scan, ตรวจจอแรกด้วยมือ, ผู้ตรวจแยกที่ไม่เห็นประวัติตัดสิน ship/fix/rebuild/recapture วนไม่เกิน 2 รอบและเก็บรุ่นที่ดีที่สุด
- **`scripts/slop-scan.mjs` ใหม่**: สแกนลายเซ็นงาน AI ด้วยโค้ด ไม่มี dependency (gradient ม่วง, glow, glass, eyebrow, แถบสีข้างเดียว, อีโมจิ, ฟอนต์ติดปาก, `href="#"`, `transition: all`, 4 หน้าตาที่อิ่มตัว ฯลฯ)
- **รวม `passes.md` + `tokens.md` เป็น `references/build.md`** แบบแยกตามโหมด และแก้กฎเก่า 5 ข้อที่ขัดกับ Impeccable: จอเทา + accent เดียวสำหรับแอป, สูตร split hero, fade-and-rise เป็น motion เริ่มต้น, เนื้อความ 14–15px, น้ำหนักฟอนต์ 400/500 เท่านั้น
- เพิ่มกฎจากงานวิจัย: โครงคุ้น ผิวโดดเด่น (Tuch 2012), action หลักใหญ่และเด่น คง label ไอคอน (Material 3 Expressive), ข้อความหลักในจอแรก (NN/g), WCAG 2.2 (เป้ากด 24px, focus ไม่ถูกบัง), เนื้อความและ input 16px, ระยะเวลาและ easing ของ motion, การแสดงการโหลด, ฟอร์ม, กราฟใน dashboard, ความซื่อตรงตาม EU DSA/FTC, ขนาดตัวอักษรไทย แหล่งทั้งหมดใน `references/research.md`
- `modes.md`: Operate โลกให้แค่ตัวอักษร palette ความหนาแน่น และ signature move หนึ่งอย่าง, เขียน shell ก่อน, ข้อมูลจริงพร้อมสถานะที่น่าดู / Persuade วัสดุของโลกต้องครองพื้นผิว แต่มีท่าเด่นท่าเดียว
- เอาลิสต์ "ฟอนต์ที่ไม่โหล" ออก เพราะกลายเป็นฟอนต์ติดปาก AI เอง (Space Grotesk, Fraunces, Instrument Serif, IBM Plex) ใช้การคัด 4–5 ตัวแล้วสุ่มแทน
- SKILL.md สั้นลงครึ่งหนึ่ง (42KB → 20KB) กฎสำคัญอยู่บนสุด ตารางเครื่องมือย้ายไป `references/tools.md` `tells.md` ใช้เฉพาะ audit สิ่งที่ต้องอ่านต่อการสร้างหนึ่งหน้าลดจากราว 150KB เหลือราว 105KB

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
