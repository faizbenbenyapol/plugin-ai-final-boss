# thai-comment-police

ตำรวจคอมเมนต์ไทย: ทุกครั้งที่ Claude เขียน แก้ หรือรีแฟกเตอร์โค้ดให้คุณ จะโดนตรวจ 2 ข้อ

- **คอมเมนต์ภาษาไทยเฉพาะที่ช่วยให้เข้าใจ:** คลาส ฟังก์ชันที่เป็น public API และฟังก์ชันที่อ่านชื่อแล้วยังไม่รู้ว่าทำอะไร ต้องมีคอมเมนต์ไทยบอกหน้าที่ เหตุผล พารามิเตอร์ ค่าที่คืน และข้อควรระวัง ส่วนคอมเมนต์ที่แค่แปลชื่อฟังก์ชันเป็นไทยถือว่าผิด
- **ห้ามทำเกินโจทย์:** ไม่แถมฟีเจอร์ "เผื่อไว้" ไฟล์เสริม dependency ใหม่ หรือรีแฟกเตอร์ส่วนที่ไม่เกี่ยว อยากเสนอของเพิ่มให้เขียนเป็นข้อเสนอท้ายคำตอบ ไม่ใส่ลงโค้ด

ชื่อฟังก์ชัน ตัวแปร log และ error message ยังเป็นภาษาอังกฤษเหมือนเดิม รูปแบบคอมเมนต์ตามภาษาโปรแกรม (docstring ของ Python, JSDoc ของ JS/TS, `///` ของ Rust และอื่น ๆ) อยู่ในสกิล

## ติดตั้ง

**Claude Code (plugin)** ติดตั้งจาก marketplace `ai-final-boss`

```
/plugin marketplace add faizbenbenyapol/plugin-ai-final-boss
/plugin install thai-comment-police@ai-final-boss
```

**claude.ai / แอป Claude (skill)** zip โฟลเดอร์ `skills/thai-function-comments` แล้วอัปโหลดเป็นสกิล

## ใช้คู่กับ agentic-engineering

test หรือ check ที่ใช้พิสูจน์ว่างานทำงานจริงตาม [agentic-engineering](https://github.com/faizbenbenyapol/plugin-ai-final-boss/tree/main/plugins/agentic-engineering) ไม่นับว่าทำเกินโจทย์ ติดตั้งคู่กันแล้วใช้ได้เลย

## ประวัติการเปลี่ยน

ดาวน์โหลดไฟล์ติดตั้งของแต่ละเวอร์ชันได้ที่ [Releases](https://github.com/faizbenbenyapol/plugin-ai-final-boss/releases?q=thai-comment-police&expanded=true)

### 1.0.0

- เวอร์ชันแรกใน plugin-ai-final-boss ในชื่อ `thai-comment-police`
- ชื่อสกิลข้างในเป็น `thai-function-comments` เหมือนตอนใช้เป็นสกิลเดี่ยว
- กฎ 2 ข้อ: คอมเมนต์ภาษาไทยเฉพาะที่ช่วยให้เข้าใจ และห้ามทำเกินโจทย์ พร้อมเช็กลิสต์ก่อนส่ง
