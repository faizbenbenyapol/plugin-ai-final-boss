# เครื่องมือเสริม (เปิดเมื่องานตรงเท่านั้น เลือกชุดเล็กที่สุด)

มาจาก ui-skills ของ Julien Thibeaut (ibelick) สัญญาอนุญาต MIT path ในแต่ละ GUIDE อ้างจากโฟลเดอร์ของมันเอง (`tools/<ชื่อ>/`) ถ้า GUIDE ขัดกับกฎของสกิลนี้ (เช่น บังคับ Tailwind default ดิบ) ให้สกิลนี้ชนะ

| งาน | เปิด |
| --- | --- |
| ตรวจ/แก้ ARIA คีย์บอร์ด focus contrast error ในฟอร์ม | `tools/fixing-accessibility/GUIDE.md` |
| title, meta description, canonical, Open Graph, favicon, JSON-LD | `tools/fixing-metadata/GUIDE.md` |
| animation กระตุก layout thrashing scroll-linked blur | `tools/fixing-motion-performance/GUIDE.md` |
| audit หน้าเดิมแบบอ่านอย่างเดียว เขียนแผนให้ agent อื่นทำ | `tools/improve-ui/GUIDE.md` |
| สร้าง/อัปเดต DESIGN.md จาก repo หรือเว็บ | `tools/create-design-md/GUIDE.md` |
| ดึงรสนิยมจากเว็บ ภาพ แอป เป็น canvas โค้ดจริง | `tools/extract-taste/GUIDE.md` |
| canvas ดู component และ variant แบบ pan/zoom | `tools/component-canvas/GUIDE.md` |
| canvas อิสระไว้เทียบและทำซ้ำ | `tools/create-canvas/GUIDE.md` |
| ใส่ภาพ/วิดีโอ/หน้าเว็บในกรอบมือถือ แท็บเล็ต แล็ปท็อป เบราว์เซอร์ | `tools/device-frames/GUIDE.md` |
| ภาพถ่ายโปรดักต์ซอฟต์แวร์บนอุปกรณ์จริง | `tools/photographing-software/GUIDE.md` |
| วิดีโอโปรดักต์แบบถ่ายจากจอจริง | `tools/filming-software/GUIDE.md` |

ชุดที่ใช้บ่อย: ก่อน launch = metadata + accessibility + motion-performance / ทำ "ตามสไตล์" = extract-taste → create-design-md / ภาพ launch = device-frames, photographing-software, filming-software

สคริปต์ในสกิล:
- `scripts/slop-scan.mjs <ไฟล์หรือโฟลเดอร์> [--json]` สแกนลายเซ็นงาน AI ที่จับได้ด้วยโค้ด ไม่มี dependency
- `scripts/snapshot.mjs <url> <ไฟล์.html> [--dark|--light]` บันทึกหน้าเว็บสดเป็น HTML + screenshot (ต้องมี Playwright)
