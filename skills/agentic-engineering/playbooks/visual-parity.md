# UI ต้องเหมือนเดิมเป๊ะ (visual parity)

**เราเป็นเจ้าของความเหมือนระดับพิกเซล baseline คือสเปก ห้ามแตะ** ความเหมือนตรวจด้วย image diff ไม่ใช่ด้วยตา

ใช้กับ: ย้าย UI library หรือ design system, รีแฟกเตอร์ CSS ใหญ่, เขียน component ใหม่ที่ต้องได้หน้าตาเดิม, ทำให้สอง implementation ตรงกัน ถ้าตั้งใจเปลี่ยนหน้าตา ใช้ playbook ฟีเจอร์คู่กับ `plugin-kill-generic-ui` แทน

## ขั้น

1. **ทำ baseline ก่อนแตะอะไร** harness ที่ถ่ายภาพ component ปัจจุบันทุกสถานะ (ปกติ hover focus disabled error ว่าง ข้อมูลยาว มือถือ) ถ้าต้องให้สองตัวตรงกัน ถ่ายของเป้าหมายด้วย ใช้ visual regression ที่โปรเจกต์มี ไม่มีให้ใช้ Playwright `toHaveScreenshot` ไม่มี baseline = อ้างว่าเหมือนไม่ได้ นี่คือด่านแรก ไม่ใช่งานตามหลัง
2. **ประกาศข้อห้ามและถือไว้ตลอด:** ไม่แก้ harness ไม่แก้ baseline ไม่ปรับโครง component เพื่อให้ diff ผ่าน (รวมถึงเพิ่ม threshold) ถ้า baseline ดูผิด หยุดถามผู้ใช้ ห้ามแก้เอง
3. **ย้ายทีละ component** primitive ที่ใช้ร่วม (ปุ่ม ตัวอักษร token) ย้ายก่อนเป็นเฟสที่ต้องจบก่อน งานขนานเฉพาะเมื่อผู้ใช้สั่ง หนึ่ง agent ต่อ component แยก worktree
4. **ตรวจแต่ละ component ด้วย image diff** บน surface จริง diff ไม่เป็นศูนย์ = ไม่ผ่าน ไล่หาว่าพิกเซลต่างเพราะอะไร (ฟอนต์ antialias line-height spacing สี) วนจน diff เป็นศูนย์ ตามกฎแก้ 2 รอบไม่ผ่านของ SKILL.md
5. ทำ `playbooks/delivery.md` ต่อ component หรือต่อชุดที่ปลอดภัย

**รายงาน:** component ที่ย้ายแล้ว ผล diff ของแต่ละตัว ที่อยู่ของ harness และ baseline และอะไรยังเหลือ

---

ดัดแปลงจาก playbook "Visual parity" ของ pstack (cursor/plugins)
