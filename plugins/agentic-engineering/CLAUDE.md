# agentic-engineering

ปลั๊กอินตัวหลักของ repo plugin-ai-final-boss กฎรวมของ repo (การออกเวอร์ชัน, tag, release, commit) อยู่ใน `CLAUDE.md` ที่รากของ repo อ่านไฟล์นั้นก่อน

## กฎเฉพาะของปลั๊กอินนี้

- แก้ไฟล์ของปลั๊กอิน (`.claude-plugin/`, `agents/`, `hooks/`, `skills/`) ต้องขยับ `version` และเขียนหัวข้อ `### X.Y.Z` บนสุดใต้ `## ประวัติการเปลี่ยน` ใน `README.md` ข้อความนั้นคือโน้ตของ release
- หัว `skills/agentic-engineering/SKILL.md` ต้องเป็น `(vX.Y ...)` ตรงกับเลข
- แก้ `agents/*.md` แล้วรัน `scripts/sync-agents.sh` เพื่อสร้าง `skills/agentic-engineering/references/agents.md` ใหม่
- `scripts/check.sh` ตรวจสองข้อบน และถูกเรียกจาก `scripts/check.sh` ที่รากของ repo
- ชื่อสกิล `obsidian-brain` และ `opencode-worker` ที่อ้างในสกิลนี้คือชื่อสกิลข้างในปลั๊กอิน `no-goldfish-memory` และ `quota-saver` ห้ามเปลี่ยนชื่อสกิลฝั่งใดฝั่งหนึ่งโดยไม่แก้อีกฝั่ง

## ไฟล์ที่ไม่อยู่ในไฟล์ติดตั้ง

`docs/`, `scripts/` และ `CLAUDE.md` เป็นของคนดูแล ไม่ถูก zip เข้า `.plugin`

## ภาษาของไฟล์สกิล

ไฟล์ที่ AI อ่าน (hook, `SKILL.md`, playbook, reference) เขียนเนื้อความเป็นอังกฤษเพื่อประหยัดโทเค็น (ไทยราว 1 โทเค็นต่อตัวอักษร อังกฤษราว 3 ตัวอักษรต่อโทเค็น) แต่หัวข้อ `#` ทุกบรรทัดคงเป็นไทย เพราะไฟล์อื่นอ้างชื่อหัวข้อ และทุกอย่างที่ผู้ใช้เห็น (แม่แบบ ป้ายรายงาน คำสั่งที่ผู้ใช้พิมพ์ ตัวอย่างข้อความ) ต้องเป็นไทยตรงตัว
