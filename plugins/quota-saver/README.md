# quota-saver

ประหยัดโควตา Claude: ให้ Claude เป็นหัวหน้า และ [opencode](https://opencode.ai) เป็นลูกน้องที่ทำงานโค้ดแทน

- **Claude (หัวหน้า):** วางแผน ตัดสินใจ เขียน brief ตรวจ diff commit และรายงานผู้ใช้
- **opencode (ลูกน้อง):** รอรับงานอย่างเดียว ทำทีละ slice ตาม brief ไม่วางแผน ไม่ตัดสินใจ ไม่คุยกับผู้ใช้ รายงานกลับเป็นภาษาไทย

opencode ใช้ API key ของคุณเอง จึงไม่กินโควตา Claude ส่วนการเขียน brief และตรวจงานยังใช้โควตา Claude อยู่

## ส่งอะไรให้ลูกน้องได้

**ส่งได้:** เขียนเทสตามสเปก, ฟังก์ชันหรือคอมโพเนนต์ที่ input-output ชัด, แก้แบบเดียวกันหลายไฟล์, boilerplate/CRUD, สำรวจโค้ดหรือย่อ log ยาว

**ไม่ส่ง:** auth เงิน ข้อมูลผู้ใช้จริง migration, repo ที่ทีมห้ามส่งโค้ดออกไปบริการ AI ภายนอก, งานที่สเปกยังไม่ชัด, การตัดสินสถาปัตยกรรม, การรีวิว (reviewer เป็น Claude เสมอ), git push/merge/ลบไฟล์

## ติดตั้ง

1. ติดตั้ง opencode (รุ่น 1 หรือ 2 ก็ได้) และตั้งโมเดลเริ่มต้นใน `~/.config/opencode/opencode.json`
2. คัดลอก `opencode/agents/worker.md` ไปไว้ที่ `~/.config/opencode/agents/worker.md` ไฟล์นี้สร้าง agent ชื่อ `worker` ที่ถูกปฏิเสธสิทธิ์ commit, push, ลบไฟล์, ติดตั้งแพ็กเกจ, อ่าน .env, ออกเว็บ และแตะไฟล์นอกโปรเจกต์ไว้ในระดับสิทธิ์ของ opencode จึงกันได้แม้รันด้วย `--auto` และไม่ไปเปลี่ยน opencode ตอนคุณใช้เอง
3. ติดตั้งสกิล

**Claude Code (plugin)** ติดตั้งจาก marketplace `ai-final-boss`

```
/plugin marketplace add faizbenbenyapol/plugin-ai-final-boss
/plugin install quota-saver@ai-final-boss
```

**claude.ai / แอป Claude (skill)** zip โฟลเดอร์ `skills/opencode-worker` แล้วอัปโหลดเป็นสกิล

**อัปเกรดจาก 1.1.0 หรือเก่ากว่า:** ถ้าเคยคัดลอก `opencode/AGENTS.md` ไปไว้ที่ `~/.config/opencode/AGENTS.md` ให้ลบกติกาลูกน้องที่คัดลอกจากปลั๊กอินนี้ออกจากไฟล์นั้น ไม่อย่างนั้น opencode จะทำตัวเป็นลูกน้องทุกครั้ง แม้ตอนคุณใช้เอง (ส่วนอื่นที่คุณเขียนเองเก็บไว้ได้)

## ใช้คู่กับ agentic-engineering

[agentic-engineering](https://github.com/faizbenbenyapol/plugin-ai-final-boss/tree/main/plugins/agentic-engineering) ตั้งแต่ v0.19.0 รู้จักสกิลนี้: งานที่จะส่ง `implementer` หรือ `scout` จะส่ง opencode ก่อนเมื่องานอยู่ในรายการ "ส่งได้" ส่วน `reviewer` ยังเป็น Claude

## ประวัติการเปลี่ยน

ดาวน์โหลดไฟล์ติดตั้งของแต่ละเวอร์ชันได้ที่ [Releases](https://github.com/faizbenbenyapol/plugin-ai-final-boss/releases?q=quota-saver&expanded=true)

### 1.2.0

- **คำสั่งใช้ได้กับ opencode รุ่น 2:** รุ่น 2 ไม่มี `--dir` แล้ว สกิลเปลี่ยนเป็น `cd "<repo>" && opencode run "<ข้อความ>" ...` ซึ่งใช้ได้ทั้งรุ่น 1 และ 2 และวางข้อความก่อน `-f` เพื่อไม่ให้รุ่น 1 กลืนข้อความไปเป็นชื่อไฟล์
- **กันด้วยสิทธิ์จริง:** เพิ่ม agent `worker` (`opencode/agents/worker.md`) ที่ deny commit, push, reset, ลบไฟล์, ติดตั้งแพ็กเกจ, อ่าน .env, ออกเว็บ และแตะไฟล์นอกโปรเจกต์ deny ชนะ `--auto` เสมอ เดิมกันได้แค่ด้วยคำสั่งใน prompt ขณะที่ `--auto` อนุมัติทุกอย่าง
- **ไม่ยึด opencode ส่วนตัวของคุณ:** เลิกใช้ `~/.config/opencode/AGENTS.md` ซึ่ง opencode โหลดทุก session กติกาลูกน้องย้ายไปอยู่ใน `skills/opencode-worker/worker-rules.md` ที่แนบไปกับงานแต่ละครั้งด้วย `-f`
- **ประหยัดโควตา Claude ขึ้น:** brief ที่หัวหน้าเขียนเหลือแค่ส่วนเฉพาะงาน (สั้นลงราว 33% ในการทดสอบ) output ของลูกน้องลงไฟล์ log แล้วหัวหน้าอ่านแค่หัวข้อ "รายงานลูกน้อง" ท้าย log (ไม่เกิน 40 บรรทัด) แทนการอ่าน transcript ทั้งหมด
- กฎ "ไม่ส่ง" ชัดขึ้น: งานที่ brief ยาวพอ ๆ กับโค้ด, endpoint หรือ export ที่คืนข้อมูลลูกค้าหรือยอดเงิน, repo ที่ทีมห้ามส่งโค้ดออกไปบริการ AI ภายนอก
- ลูกน้องแก้เทสที่ไม่ผ่านได้ไม่เกิน 3 รอบ ห้ามแก้เทสให้ผ่านด้วยการเปลี่ยนสิ่งที่เทสตรวจ และต้องบอกคำสั่งที่ถูกปฏิเสธในรายงาน
- ผลทดสอบ 8 สถานการณ์ด้วยคำสั่งเดียวกัน ให้กรรมการ 2 คนตัดสินแบบไม่รู้ที่มา: คะแนนเฉลี่ย 43.5/50 เทียบรุ่นเดิม 24.5/50 (ดีขึ้น 78%) ขนาด SKILL.md ที่ Claude โหลดเท่าเดิม (12.4KB)
- **ต้องทำหลังอัปเกรด:** คัดลอก `worker.md` ตามหัวข้อติดตั้ง และลบกติกาลูกน้องเดิมออกจาก `~/.config/opencode/AGENTS.md` ถ้าเคยใส่ไว้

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
