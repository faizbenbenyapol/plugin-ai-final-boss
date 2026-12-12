# เพิ่มปลั๊กอินและออกเวอร์ชันใหม่

repo นี้เก็บปลั๊กอินหลายตัว แต่ละตัวมีเวอร์ชันและ release ของตัวเอง กฎทั้งหมดตรวจด้วย `scripts/check.sh` ทั้งในเครื่องและใน CI

## เพิ่มปลั๊กอินใหม่

```bash
scripts/new-plugin.sh my-plugin "อธิบายหนึ่งบรรทัดว่าปลั๊กอินนี้ทำอะไร"
```

สคริปต์สร้าง `plugins/my-plugin/` (เวอร์ชัน 0.1.0, สกิลเปล่า, README, CHANGELOG) และเพิ่มรายการใน `.claude-plugin/marketplace.json` ให้ จากนั้น

1. เขียนสกิลใน `plugins/my-plugin/skills/my-plugin/SKILL.md` และของอื่นที่ปลั๊กอินใช้ (`hooks/`, `agents/`, `commands/`)
2. เติม `displayName`, `category` และ `tags` ในรายการของ marketplace.json
3. เพิ่มแถวในตารางปลั๊กอินของ `README.md` ที่รากของ repo และแก้ตัวเลขใน badge `plugins`
4. รัน `scripts/check.sh` และ `claude plugin validate plugins/my-plugin`

ชื่อปลั๊กอินใช้ตัวพิมพ์เล็ก ตัวเลข และ `-` และต้องตรงกันสามที่: ชื่อโฟลเดอร์, `name` ใน `plugin.json` และ `name` ใน marketplace.json

## ออกเวอร์ชันใหม่ของปลั๊กอินเดิม

แก้ไฟล์ที่ปลั๊กอินใช้ตอนทำงาน (ทุกอย่างในโฟลเดอร์ปลั๊กอิน ยกเว้น README.md, CHANGELOG.md, CLAUDE.md, docs/ และ scripts/) ต้องออกเวอร์ชันใหม่เสมอ ใน PR เดียวกัน

1. ขยับ `version` ใน `plugins/<ปลั๊กอิน>/.claude-plugin/plugin.json`
   - **patch** (`1.2.3` เป็น `1.2.4`) แก้คำผิดหรือบั๊กเล็ก
   - **minor** (`1.2.3` เป็น `1.3.0`) แก้กติกาหรือเพิ่มความสามารถ
   - **major** (`1.2.3` เป็น `2.0.0`) เปลี่ยนจนคนที่ใช้อยู่ต้องปรับตัว
2. เขียนโน้ตของเวอร์ชันนั้นบนสุด ข้อความนี้กลายเป็นโน้ตของ release ตรง ๆ จึงเขียนให้คนติดตั้งอ่านรู้เรื่อง
   - ปลั๊กอินที่มี `CHANGELOG.md` เขียนหัวข้อ `## X.Y.Z`
   - ปลั๊กอินที่เก็บประวัติใน README เขียนหัวข้อ `### X.Y.Z` ใต้ `## ประวัติการเปลี่ยน`
3. รัน `scripts/check.sh origin/main` ให้ผ่าน
4. merge เข้า `main` workflow `release` สร้าง tag `<ปลั๊กอิน>-vX.Y.Z` ออก GitHub Release ใส่โน้ต และแนบไฟล์ `.plugin` เอง

ห้ามสร้าง tag หรือ release ของเวอร์ชันใหม่ด้วยมือ ให้ workflow ทำ จะได้มีแหล่งเดียว

## สิ่งที่ CI ตรวจ

| กฎ | ตรวจด้วย |
| --- | --- |
| ชื่อโฟลเดอร์ plugin.json และ marketplace.json ตรงกัน | `scripts/check.sh` |
| version เป็นรูป X.Y.Z และเพิ่มขึ้นเมื่อแก้ไฟล์ปลั๊กอิน | `scripts/check.sh` |
| ทุกเวอร์ชันมีโน้ต | `scripts/check.sh` (เรียก `scripts/release-notes.sh`) |
| เลขใหม่ไม่ซ้ำ tag เดิม | `scripts/check.sh` และ workflow `release` ข้ามเลขที่มี release แล้ว |
| กฎเฉพาะของปลั๊กอิน | `plugins/<ปลั๊กอิน>/scripts/check.sh` ถ้ามี |
| โครง marketplace และปลั๊กอินถูกต้อง | `claude plugin validate` ใน workflow `check` |
| build ไฟล์ `.plugin` ได้ | `scripts/build-plugin.sh` ใน workflow `check` |

## ไฟล์ที่ไม่อยู่ในไฟล์ติดตั้ง

`scripts/`, `docs/`, `CLAUDE.md` และ `.gitignore` ในโฟลเดอร์ปลั๊กอินเป็นของคนดูแล `scripts/build-plugin.sh` ไม่ zip เข้า `.plugin`

## Commit

หัวข้อภาษาอังกฤษแบบ `type(scope): subject` โดย scope คือชื่อปลั๊กอิน เช่น `feat(quota-saver): ...` และ body ภาษาไทย
