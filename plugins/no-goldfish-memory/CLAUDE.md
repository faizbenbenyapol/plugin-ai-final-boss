# no-goldfish-memory

ปลั๊กอินสมองกลาง Obsidian ใน repo plugin-ai-final-boss กฎรวมของ repo (การออกเวอร์ชัน, tag, release, commit) อยู่ใน `CLAUDE.md` ที่รากของ repo อ่านไฟล์นั้นก่อน

## กฎเฉพาะของปลั๊กอินนี้

- แก้ไฟล์ของปลั๊กอิน (`.claude-plugin/`, `hooks/`, `skills/`) ต้องขยับ `version` และเขียนหัวข้อ `### X.Y.Z` บนสุดใต้ `## ประวัติการเปลี่ยน` ใน `README.md`
- `hooks/session-start.sh` ต้องจบด้วย exit 0 เสมอ ทั้งในและนอก git repo (`scripts/check.sh` ตรวจ)
- ชื่อสกิล `obsidian-brain` ห้ามเปลี่ยน agentic-engineering (`playbooks/board.md`) และ hook ของปลั๊กอินนี้เรียกสกิลด้วยชื่อนี้ ชื่อปลั๊กอิน (`no-goldfish-memory`) เปลี่ยนได้โดยไม่กระทบ แต่เครื่องที่ติดตั้งแล้วต้องติดตั้งใหม่

## ไฟล์ที่ไม่อยู่ในไฟล์ติดตั้ง

`scripts/` และ `CLAUDE.md` เป็นของคนดูแล ไม่ถูก zip เข้า `.plugin`
