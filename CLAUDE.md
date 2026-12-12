# plugin-ai-final-boss

repo นี้รวมปลั๊กอิน Claude Code หลายตัวของเจ้าของ repo ไว้ใน marketplace เดียวชื่อ `ai-final-boss` แต่ละตัวอยู่ใน `plugins/<ชื่อ>/` และมีเวอร์ชันกับ release ของตัวเอง คุยกับเจ้าของ repo เป็นภาษาไทย

## กฎหลัก

- **agentic-engineering คือตัวหลัก** อยู่อันดับแรกใน marketplace.json และในตาราง README เสมอ และห้ามเปลี่ยนชื่อ
- **ไม่มีอีโมจิ** ใน README, CONTRIBUTING และเอกสารของ repo ที่คนอ่าน
- **ทุกการแก้ไฟล์ปลั๊กอินต้องออกเวอร์ชันใหม่** ตามขั้นตอนใน `CONTRIBUTING.md` แล้วให้ workflow `release` สร้าง tag `<ปลั๊กอิน>-vX.Y.Z` และ release เอง ห้ามสร้างด้วยมือ
- **ชื่อสกิลข้างในเป็นสัญญาระหว่างปลั๊กอิน** agentic-engineering เรียกสกิล `obsidian-brain` (ในปลั๊กอิน no-goldfish-memory) และ `opencode-worker` (ในปลั๊กอิน quota-saver) ด้วยชื่อนี้ เปลี่ยนชื่อปลั๊กอินได้ แต่ชื่อสกิลต้องแก้ทั้งสองฝั่งพร้อมกัน
- เพิ่มปลั๊กอินใหม่ด้วย `scripts/new-plugin.sh` แล้วเพิ่มแถวในตาราง README

## คำสั่ง

- ตรวจกฎทั้งหมด: `scripts/check.sh origin/main`
- โน้ตของเวอร์ชัน: `scripts/release-notes.sh <ปลั๊กอิน> <เวอร์ชัน>`
- build ไฟล์ติดตั้ง: `scripts/build-plugin.sh <ปลั๊กอิน>` (ได้ `dist/<ปลั๊กอิน>-vX.Y.Z.plugin`)
- ตรวจโครง: `claude plugin validate .` และ `claude plugin validate plugins/<ปลั๊กอิน>`

กฎเฉพาะของแต่ละปลั๊กอินอยู่ใน `plugins/<ปลั๊กอิน>/CLAUDE.md` ถ้ามี
- เวอร์ชันที่ออกก่อนย้ายเข้า repo นี้อยู่ใน `.github/backfill.txt` workflow `backfill` สร้าง tag และ release ย้อนหลังให้ (ไม่ตั้งเป็น latest) ห้ามแก้ commit ในรายการนี้
