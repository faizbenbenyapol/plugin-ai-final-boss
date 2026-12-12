# plugin-obsidian-ai-memory

repo นี้คือปลั๊กอิน obsidian-brain สำหรับ Claude Code และแอป Claude คุยกับเจ้าของ repo เป็นภาษาไทย commit ใช้หัวข้ออังกฤษแบบ `type(scope): subject` และ body ภาษาไทย

## คำสั่ง

- ตรวจกฎการออกเวอร์ชัน: `scripts/check-release.sh origin/main`
- ดูโน้ตของเวอร์ชัน: `scripts/release-notes.sh 0.1.0`
- build ไฟล์ติดตั้ง: `scripts/build-plugin.sh` (ได้ `dist/obsidian-brain-vX.Y.Z.plugin`)
- ตรวจโครงสร้างปลั๊กอิน: `claude plugin validate .`

## กฎ: ทุกเวอร์ชันต้องมี release

แก้ไฟล์ของปลั๊กอิน (`.claude-plugin/`, `hooks/`, `skills/`) = ออกเวอร์ชันใหม่เสมอ ใน PR เดียวกันต้องทำครบ 2 อย่าง:

1. ขยับ `version` ใน `.claude-plugin/plugin.json` (แก้กติกาหรือเพิ่มของ = ขยับ minor, แก้คำผิดหรือบั๊กเล็ก = ขยับ patch)
2. เขียนหัวข้อ `### X.Y.Z` บนสุดใต้ `## ประวัติการเปลี่ยน` ใน `README.md` ข้อความนี้กลายเป็นโน้ตของ release ตรง ๆ จึงเขียนให้คนติดตั้งอ่านรู้เรื่อง

แล้ว merge เข้า `main` workflow `release` จะสร้าง tag `vX.Y.Z` ออก GitHub Release และแนบไฟล์ `.plugin` เอง ห้ามสร้าง tag หรือ release ของเวอร์ชันใหม่ด้วยมือ ให้ workflow ทำ จะได้มีแหล่งเดียว

## สิ่งที่บังคับใช้

| กฎ | บังคับด้วย |
| --- | --- |
| แก้ปลั๊กอินต้องขยับเลข และเลขต้องเพิ่มขึ้น | `scripts/check-release.sh` ใน workflow `check` ทุก PR |
| ทุกเวอร์ชันมีโน้ตใน README | `scripts/check-release.sh` (เรียก `release-notes.sh`) |
| เลขใหม่ต้องไม่ซ้ำ tag เดิม | `scripts/check-release.sh` และ workflow `release` ข้ามเลขที่มี tag แล้ว |
| hook ตอนเริ่มเซสชันต้องไม่ทำเซสชันสะดุด | `scripts/check-release.sh` รัน `hooks/session-start.sh` ทั้งในและนอก git repo |
| merge แล้วได้ release | workflow `release` บน push เข้า `main` |

## ไฟล์ที่ไม่อยู่ในไฟล์ติดตั้ง

`.github/`, `scripts/` และ `CLAUDE.md` เป็นของคนดูแล repo ไม่ถูก zip เข้า `.plugin` (ดู `scripts/build-plugin.sh`) ไฟล์ที่ปลั๊กอินต้องใช้ตอนทำงานต้องอยู่ใน `.claude-plugin/`, `hooks/` หรือ `skills/`

## เปลี่ยนชื่อไม่ได้

ชื่อปลั๊กอิน `obsidian-brain` และชื่อสกิล `obsidian-brain` ถูกอ้างจาก agentic-engineering (`playbooks/board.md`) และจากเครื่องที่ติดตั้งไปแล้ว ห้ามเปลี่ยน
