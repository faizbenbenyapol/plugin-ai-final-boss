# plugin-opencode-worker

ให้ Claude เป็นหัวหน้า และ [opencode](https://opencode.ai) เป็นลูกน้อง

- **Claude (หัวหน้า):** วางแผน ตัดสินใจ เขียน brief ตรวจ diff commit และรายงานผู้ใช้
- **opencode (ลูกน้อง):** รอรับงานอย่างเดียว ทำทีละ slice ตาม brief ไม่วางแผน ไม่ตัดสินใจ ไม่คุยกับผู้ใช้ รายงานกลับเป็นภาษาไทย

opencode ใช้ API key ของคุณเอง จึงไม่กินโควตา Claude ส่วนการเขียน brief และตรวจงานยังใช้โควตา Claude อยู่

## ส่งอะไรให้ลูกน้องได้

**ส่งได้:** เขียนเทสตามสเปก, ฟังก์ชันหรือคอมโพเนนต์ที่ input-output ชัด, แก้แบบเดียวกันหลายไฟล์, boilerplate/CRUD, สำรวจโค้ดหรือย่อ log ยาว

**ไม่ส่ง:** auth เงิน ข้อมูลผู้ใช้จริง migration, งานที่สเปกยังไม่ชัด, การตัดสินสถาปัตยกรรม, การรีวิว (reviewer เป็น Claude เสมอ), git push/merge/ลบไฟล์

## ติดตั้ง

1. ติดตั้ง opencode และตั้งโมเดลเริ่มต้นใน `~/.config/opencode/opencode.json`
2. คัดลอก `opencode/AGENTS.md` ไปไว้ที่ `~/.config/opencode/AGENTS.md` ไฟล์นี้คือกติกาลูกน้องที่ opencode โหลดทุกครั้ง (รับงานอย่างเดียว ห้ามถาม ห้าม commit รายงานเป็นไทย)
3. ติดตั้งสกิล

**Claude Code (plugin)**

```
/plugin marketplace add faizbenbenyapol/plugin-opencode-worker
/plugin install opencode-worker@opencode-worker
```

**claude.ai / แอป Claude (skill)** zip โฟลเดอร์ `skills/opencode-worker` แล้วอัปโหลดเป็นสกิล

## ใช้คู่กับ agentic-engineering

[plugin-agentic-engineering](https://github.com/faizbenbenyapol/plugin-agentic-engineering) ตั้งแต่ v0.19.0 รู้จักสกิลนี้: งานที่จะส่ง `implementer` หรือ `scout` จะส่ง opencode ก่อนเมื่องานอยู่ในรายการ "ส่งได้" ส่วน `reviewer` ยังเป็น Claude

## ประวัติการเปลี่ยน

### 1.0.0

- เวอร์ชันแรก: สกิล `opencode-worker` และกติกาลูกน้อง `opencode/AGENTS.md`
- ลูกน้องรับงานอย่างเดียว: ไม่วางแผน ไม่ตัดสินใจ ไม่ถามระหว่างทาง ไม่เริ่มงานเองโดยไม่มี brief ผู้ใช้สั่งงานกับหัวหน้าเสมอ
- ลูกน้องรายงานเป็นภาษาไทย ถ้ายังเป็นอังกฤษ หัวหน้าเรียบเรียงเป็นไทยก่อนส่งถึงผู้ใช้
- สั่งแก้ต่อด้วย `-s` ได้ เพราะไม่กินโควตา Claude
