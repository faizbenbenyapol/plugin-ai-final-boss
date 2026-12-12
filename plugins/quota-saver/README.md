# quota-saver

ประหยัดโควตา Claude: ให้ Claude เป็นหัวหน้า และ [opencode](https://opencode.ai) เป็นลูกน้องที่ทำงานโค้ดแทน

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

**Claude Code (plugin)** ติดตั้งจาก marketplace `ai-final-boss`

```
/plugin marketplace add faizbenbenyapol/plugin-ai-final-boss
/plugin install quota-saver@ai-final-boss
```

**claude.ai / แอป Claude (skill)** zip โฟลเดอร์ `skills/opencode-worker` แล้วอัปโหลดเป็นสกิล

## ใช้คู่กับ agentic-engineering

[agentic-engineering](https://github.com/faizbenbenyapol/plugin-ai-final-boss/tree/main/plugins/agentic-engineering) ตั้งแต่ v0.19.0 รู้จักสกิลนี้: งานที่จะส่ง `implementer` หรือ `scout` จะส่ง opencode ก่อนเมื่องานอยู่ในรายการ "ส่งได้" ส่วน `reviewer` ยังเป็น Claude

## ประวัติการเปลี่ยน

ดาวน์โหลดไฟล์ติดตั้งของแต่ละเวอร์ชันได้ที่ [Releases](https://github.com/faizbenbenyapol/plugin-ai-final-boss/releases?q=quota-saver&expanded=true)

### 1.1.0

- **ชื่อใหม่ `quota-saver`** (เดิม `opencode-worker`) บอกตรง ๆ ว่ามีไว้ประหยัดโควตา Claude
- **ย้ายบ้านมาอยู่ใน [plugin-ai-final-boss](https://github.com/faizbenbenyapol/plugin-ai-final-boss)** ติดตั้งด้วย `/plugin install quota-saver@ai-final-boss` เครื่องที่ติดตั้ง `opencode-worker` ไว้แล้วให้ถอนตัวเก่าแล้วติดตั้งตัวนี้แทน
- ชื่อสกิลข้างในยังเป็น `opencode-worker` เหมือนเดิม agentic-engineering จึงส่งงานให้ลูกน้องได้ตามปกติ
- tag และ release ใช้รูป `quota-saver-vX.Y.Z`

### 1.0.0

- เวอร์ชันแรก: สกิล `opencode-worker` และกติกาลูกน้อง `opencode/AGENTS.md`
- ลูกน้องรับงานอย่างเดียว: ไม่วางแผน ไม่ตัดสินใจ ไม่ถามระหว่างทาง ไม่เริ่มงานเองโดยไม่มี brief ผู้ใช้สั่งงานกับหัวหน้าเสมอ
- ลูกน้องรายงานเป็นภาษาไทย ถ้ายังเป็นอังกฤษ หัวหน้าเรียบเรียงเป็นไทยก่อนส่งถึงผู้ใช้
- สั่งแก้ต่อด้วย `-s` ได้ เพราะไม่กินโควตา Claude
