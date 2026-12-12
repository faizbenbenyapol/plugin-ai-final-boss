<div align="center">

# no-goldfish-memory

**สมองกลางใน Obsidian ระหว่างคุณกับ AI: AI ทำอะไรไป จดไว้ให้อ่าน กลับมาวันไหนก็ไม่ต้องถามซ้ำ**

[![Release](https://img.shields.io/github/v/release/faizbenbenyapol/plugin-ai-final-boss?filter=no-goldfish-memory-v*&label=release&color=7c3aed)](https://github.com/faizbenbenyapol/plugin-ai-final-boss/releases?q=no-goldfish-memory&expanded=true)
[![check](https://github.com/faizbenbenyapol/plugin-ai-final-boss/actions/workflows/check.yml/badge.svg)](https://github.com/faizbenbenyapol/plugin-ai-final-boss/actions/workflows/check.yml)
[![release](https://github.com/faizbenbenyapol/plugin-ai-final-boss/actions/workflows/release.yml/badge.svg)](https://github.com/faizbenbenyapol/plugin-ai-final-boss/actions/workflows/release.yml)
[![License: MIT](https://img.shields.io/badge/license-MIT-blue)](LICENSE)
[![Claude Code](https://img.shields.io/badge/Claude_Code-plugin-5a4fcf)](https://code.claude.com/docs/en/plugins)

[ติดตั้ง](#ติดตั้ง) · [มีโน้ตอะไรบ้าง](#มีโน้ตอะไรบ้าง) · [คำสั่ง](#คำสั่ง) · [งานบริษัท](#งานบริษัท) · [ประวัติการเปลี่ยน](#ประวัติการเปลี่ยน) · [ดาวน์โหลด](https://github.com/faizbenbenyapol/plugin-ai-final-boss/releases?q=no-goldfish-memory&expanded=true)

</div>

---

ทำงานกับ AI ไปหลายวัน พอกลับมาก็ลืมว่างานถึงไหน ระบบเป็นยังไง ฟีเจอร์ไหนทำงานยังไง อันไหนถูกอันไหนผิด แล้วต้องวนถาม AI ซ้ำ ปลั๊กอินนี้ให้ AI จดทุกอย่างลง vault ของ Obsidian ระหว่างทำงาน คุณเปิดอ่านเองได้ทันที

- **อ่านใน Obsidian คุยในแชท** คำถามและการตัดสินใจยังทำในแชท Claude Code เหมือนเดิม ตัดสินแล้วจึงจดผลลงโน้ต
- **ป้ายความมั่นใจทุกข้อความ:** รันแล้วเห็นจริง · อ่านจากโค้ด · เดา จะได้รู้ว่าเชื่อได้แค่ไหน
- **ไม่มีไฟล์ไหนอยู่ใน repo** โน้ตอยู่ใน vault นอก repo จึงไม่หลุดเข้า repo ของทีม
- **ใช้เดี่ยวได้** หรือใช้คู่กับ [agentic-engineering](https://github.com/faizbenbenyapol/plugin-ai-final-boss/tree/main/plugins/agentic-engineering) ซึ่งจะเรียกปลั๊กอินนี้ทุก slice ที่เสร็จ ตอนพักงาน และตอนส่งมอบ
- เปิดปิดได้ทั้งปลั๊กอิน หรือสั่ง "ปิดสมอง" / "เปิดสมอง" เฉพาะเซสชันนั้น

## ติดตั้ง

**แอป Claude (desktop):** ดาวน์โหลดไฟล์ `no-goldfish-memory-vX.Y.Z.plugin` จากหน้า [Releases ล่าสุด](https://github.com/faizbenbenyapol/plugin-ai-final-boss/releases?q=no-goldfish-memory&expanded=true) แล้วเปิดไฟล์ในแอปเพื่อติดตั้ง

**Claude Code:** ติดตั้งจาก marketplace `ai-final-boss` ซึ่งรวมปลั๊กอินทุกตัวไว้ที่ [plugin-ai-final-boss](https://github.com/faizbenbenyapol/plugin-ai-final-boss)

```bash
claude plugin marketplace add faizbenbenyapol/plugin-ai-final-boss
claude plugin install no-goldfish-memory@ai-final-boss
```

**ตั้งค่าครั้งเดียว**

1. ลง [Obsidian](https://obsidian.md)
2. ให้ Claude Code เขียนโฟลเดอร์ vault ได้ โดยเพิ่ม path เต็มใน `~/.claude/settings.json` (Windows เช่น `C:/Users/<ชื่อคุณ>/Obsidian/สมองกลาง`) อยากใช้ที่อื่นให้ตั้ง env `OBSIDIAN_VAULT`

   ```json
   { "permissions": { "additionalDirectories": ["/Users/<ชื่อคุณ>/Obsidian/สมองกลาง"] } }
   ```

3. เข้า repo แล้วสั่ง "สำรวจระบบ" จากนั้นเปิด Obsidian → Open folder as vault → เลือก `~/Obsidian/สมองกลาง`

## มีโน้ตอะไรบ้าง

| โน้ต | ตอบคำถามว่า |
| --- | --- |
| `00 เริ่มที่นี่` | ระบบนี้คืออะไร งานถึงไหน ขั้นต่อไปคืออะไร รันยังไง อยากรู้อะไรให้เปิดตรงไหน |
| `แผนที่ระบบ` | ระบบมีส่วนอะไร เชื่อมกันยังไง (Mermaid คลิกบล็อกเข้าโน้ตได้ สีส้มคือส่วนที่แตะล่าสุด) |
| `ส่วนของระบบ/` | โค้ดส่วนนี้ทำอะไร อยู่ไฟล์ไหน เชื่อมกับอะไร ต้องระวังอะไร ใครดูแล |
| `ฟีเจอร์ทั้งหมด` + `ฟีเจอร์/` | มีฟีเจอร์อะไร ใช้ยังไง ทำงานยังไงข้างใน มีกฎอะไร มี test ไหม |
| `งาน/` | งานนี้ทำไปทีละ slice ยังไง เปลี่ยนอะไร ทำไม ตรวจยังไง ควรอ่านเองตรงไหน |
| `การบ้าน` | พักงานไว้ตรงไหน กลับมาทำอะไรต่อ อะไรรอใคร อะไรต้องทำเอง |
| `ส่งมอบ/` | ฟีเจอร์ที่เสร็จทำอะไรได้ ผลเทสจริงเป็นยังไง อะไรยังไม่ได้ตรวจ ต้องทำอะไรต่อ ถอยกลับยังไง |
| `บันทึกประจำวัน/` | วันนั้นทำอะไรไป และร่าง standup |
| `การตัดสินใจ` | ทำไมถึงเลือกแบบนี้ ใครตัดสิน |
| `ถามตอบ` | เรื่องที่เคยถาม AI ไปแล้ว |
| `คำศัพท์` | คำย่อและศัพท์ของทีม |

```
~/Obsidian/สมองกลาง/
├── 00 หน้าแรก.md                  รวมทุกโปรเจกต์
└── <โปรเจกต์>/
    ├── 00 เริ่มที่นี่.md
    ├── แผนที่ระบบ.md · ฟีเจอร์ทั้งหมด.md · การบ้าน.md
    ├── การตัดสินใจ.md · ถามตอบ.md · คำศัพท์.md
    ├── ส่วนของระบบ/ · ฟีเจอร์/ · งาน/
    └── ส่งมอบ/ · บันทึกประจำวัน/
```

## คำสั่ง

| พิมพ์ในแชท | ได้อะไร |
| --- | --- |
| "สำรวจระบบ" | อ่าน repo อย่างเดียว แล้วสร้างภาพรวม แผนที่ระบบ ฟีเจอร์หลัก และคำศัพท์ |
| "อธิบาย <ส่วน/ฟีเจอร์> ลงสมอง" | โน้ตละเอียดของส่วนนั้นจากโค้ดจริง |
| "พักงาน" / "เซฟงาน" | จดการบ้าน: ทำถึงไหน สถานะโค้ด ขั้นต่อไป กับดัก เรื่องที่รอ |
| "ทำต่อ" | อ่านการบ้าน เช็กว่าโค้ดตรงกับที่จดไว้ แล้วเริ่มต่อจากขั้นแรก |
| "สรุปส่งมอบ" | โน้ตส่งมอบพร้อมผลเทสจริง สิ่งที่ยังไม่ได้ตรวจ และสิ่งที่ต้องทำต่อ |
| "ซิงก์สมอง" | ตามดูว่าตัวเองหรือคนในทีมเปลี่ยนอะไรตั้งแต่ครั้งล่าสุด แล้วอัปเดตโน้ต |
| "สรุป standup" | ร่างจากบันทึกประจำวัน |
| "ปิดสมอง" / "เปิดสมอง" | หยุดหรือกลับมาจดในเซสชันนี้ |

## งานบริษัท

ก่อนเขียนโน้ตครั้งแรกของ repo บริษัท AI จะถามก่อนว่าบริษัทอนุญาตให้จดโน้ตเรื่องระบบไว้ในเครื่องไหม
- **ไม่อนุญาต:** จะไม่เขียนอะไรเกี่ยวกับ repo นั้นเลย
- **อนุญาต:** vault นั้นห้าม sync ขึ้นคลาวด์ส่วนตัว (Obsidian Sync, iCloud, Google Drive, GitHub ส่วนตัว) ถ้าบริษัทไม่ได้อนุญาต
- โน้ตไม่มีความลับเสมอ: ค่าใน `.env`, token, connection string และข้อมูลลูกค้า

## มีอะไรในปลั๊กอิน

```
.claude-plugin/
  plugin.json            ข้อมูลปลั๊กอินและเลขเวอร์ชัน (ต้นทางเดียวของเวอร์ชัน)
hooks/
  hooks.json             hook ตอนเริ่ม session
  session-start.sh       บอก Claude ว่าเปิดสมองกลางอยู่ และชี้ไปที่การบ้านถ้า repo นี้มีโน้ตแล้ว
skills/obsidian-brain/
  SKILL.md               ว่าเกิดอะไรต้องเขียนโน้ตไหน และกติกาการเขียน
  references/templates.md  แม่แบบโน้ตทุกแบบ

ของคนดูแล repo (ไม่อยู่ในไฟล์ .plugin)
scripts/check.sh         กฎเฉพาะของปลั๊กอินนี้ (hook ต้องไม่ทำให้เซสชันสะดุด)
CLAUDE.md                กฎของ repo สำหรับคนและ AI
```

## ออกเวอร์ชันใหม่

ขั้นตอนออกเวอร์ชันของทุกปลั๊กอินใน repo นี้เหมือนกัน ดู [CONTRIBUTING.md](../../CONTRIBUTING.md) ที่รากของ repo: ขยับ `version` ใน `.claude-plugin/plugin.json` เขียนโน้ตของเวอร์ชันนั้น แล้ว merge เข้า `main` workflow `release` จะออก tag `no-goldfish-memory-vX.Y.Z` และ GitHub Release พร้อมไฟล์ `.plugin` ให้เอง

## ประวัติการเปลี่ยน

ดาวน์โหลดไฟล์ติดตั้งของแต่ละเวอร์ชันได้ที่ [Releases](https://github.com/faizbenbenyapol/plugin-ai-final-boss/releases?q=no-goldfish-memory&expanded=true) ข้อความใต้หัวข้อแต่ละเวอร์ชันคือโน้ตของ release นั้น

### 0.2.0

- **ชื่อใหม่ `no-goldfish-memory`** (เดิม `obsidian-brain`) เลิกมีความจำปลาทอง ทั้งคนและ AI กลับมาวันไหนก็ไม่ต้องถามซ้ำ
- **ย้ายบ้านมาอยู่ใน [plugin-ai-final-boss](https://github.com/faizbenbenyapol/plugin-ai-final-boss)** ติดตั้งด้วย `claude plugin install no-goldfish-memory@ai-final-boss` เครื่องที่ติดตั้ง `obsidian-brain` ไว้แล้วให้ถอนตัวเก่าแล้วติดตั้งตัวนี้แทน
- ชื่อสกิลข้างในยังเป็น `obsidian-brain` เหมือนเดิม คำสั่งในแชทและการเรียกจาก agentic-engineering ใช้ได้ตามปกติ vault เดิมใช้ต่อได้ทันที
- tag และ release ใช้รูป `no-goldfish-memory-vX.Y.Z`

### 0.1.0

- **เวอร์ชันแรก** แยกออกมาจากบอร์ดกลางของ agentic-engineering 0.16 เป็นปลั๊กอินของตัวเอง เปิดปิดได้อิสระ ใช้เดี่ยวหรือคู่กับ agentic-engineering ก็ได้
- **โน้ตตอบทุกคำถามที่มักถามซ้ำ:**
  - งานถึงไหน: `00 เริ่มที่นี่` หัวข้อ "สถานะตอนนี้" และตาราง "อยากรู้อะไร เปิดตรงไหน"
  - ระบบหน้าตายังไง: แผนที่ระบบ (Mermaid คลิกเข้าโน้ตได้)
  - มีฟีเจอร์อะไร ทำงานยังไง: โน้ตฟีเจอร์ (มุมผู้ใช้ ลำดับข้างใน กฎ test)
  - ค้างอะไร: การบ้าน (พักงาน → "เริ่มต่อตรงนี้")
  - ผลเทสเป็นยังไง: ส่งมอบ (ผลทดสอบจริง สิ่งที่ยังไม่ได้ตรวจ ต้องทำต่อ วิธีถอย)
  - เมื่อวานทำอะไร: บันทึกประจำวัน
  - อื่น ๆ: การตัดสินใจ ถามตอบ และคำศัพท์
- **ป้ายความมั่นใจ** (รันแล้ว / อ่านจากโค้ด / เดา) ทุกข้อความที่บอกว่าระบบทำงานยังไง
- **ถามซ้ำแล้วโน้ตต้องดีขึ้น:** คำถามที่เคยถามแล้วจะตอบพร้อมชี้โน้ต ถามเรื่องเดิมครั้งที่ 2 AI ต้องปรับโน้ตต้นทางให้ชัดขึ้น
- **hook ตอนเริ่มเซสชัน** ชี้ไปที่สถานะงานและการบ้านของ repo นั้น และเตือนเมื่อโน้ตตามหลัง commit ล่าสุด
- **งานบริษัท:** ถามนโยบายก่อนเขียนโน้ตครั้งแรก ไม่อนุญาตก็ไม่เขียน ห้าม sync vault ขึ้นคลาวด์ส่วนตัว และไม่ใส่ความลับ

## License

[MIT](LICENSE)
