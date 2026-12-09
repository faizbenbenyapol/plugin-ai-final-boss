# Changelog

## 1.0.0 — 2026-12-09

เวอร์ชันแรก รวม 4 แหล่งเป็นสกิลเดียว

- แกนหลักจาก anti-ai-ui: UX ก่อนหน้าตา ตารางสถานะ กฎตัวอักษรไทย เช็กลิสต์ก่อนส่ง
- เพิ่มจาก unslop: direction (โลก / moment / signature), 9 pass, ค่าเริ่มต้น (tokens), ระดับ slop หนัก/เบา/ไม่มี, แนวทางภาพ hero, `scripts/snapshot.mjs`
- เพิ่มจาก frontend-design: 5 กลุ่มหน้าตาที่ AI ชอบออกมาซ้ำ แนวทาง copy
- เพิ่มจาก ui-skills: เครื่องมือเฉพาะทาง 11 ตัวใน `tools/`
- แก้กฎที่ขัดกัน (ฟอนต์ค่าเริ่มต้น, mono กับ label, ชุดสีตั้งต้น) และตั้งลำดับเมื่อกฎขัดกัน
- ตัด baseline-ui, session-reels, วิดีโอ story ของ unslop, กฎ RTL และ CJK
