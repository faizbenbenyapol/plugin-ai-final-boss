# แม่แบบไฟล์รีไควร์เมนต์ (`docs/requirements/<ชื่องาน>.md`)

This file is the work's **single source of truth**. User and agents cite it, not the chat: chat is lost on `/clear`, but the file lives in the repo and the next session can read it immediately without re-explaining (saves quota).

Writing rules (the file is written in Thai, template below verbatim):
- Plain Thai; technical terms in parentheses on first use.
- Every testable item has an ID `REQ-<เลข>` and acceptance criteria verifiable by actually clicking or running. Never write "ทำงานได้ดี" "ใช้งานง่าย".
- No file paths or code in the requirements sections, since they change fast; allowed only in the "แผน" section.
- Never silently edit an item the user confirmed. Every change goes through "คำขอเปลี่ยน" and is logged in "ประวัติการเปลี่ยน".
- **ฉบับย่อ (medium level):** only sections 1, 4, 5, 10, 11, 13, 14, plus 8 if there are screens and 12 if assumptions were made. Delete the others. About half a page.
- **ฉบับเต็ม (large work, new project, full level):** all sections. Write "ไม่มี" in empty sections instead of deleting, to show they were considered.

```markdown
# รีไควร์เมนต์: <ชื่องาน>

สถานะ: ร่าง | ยืนยันแล้ว (<วันที่>) | กำลังทำ | ส่งมอบแล้ว
ระดับงาน: กลาง | เต็ม   ·   playbook: <feature / large-task / ...>

## 1. ปัญหาและเป้าหมาย
- ปัญหาจากมุมผู้ใช้:
- เสร็จแล้วใครได้อะไร:
- วัดความสำเร็จยังไง (ตัวเลขถ้ามี):

## 2. ผู้ใช้และสถานการณ์ใช้งาน
| ผู้ใช้ | ใช้ตอนไหน บนอุปกรณ์อะไร | สิ่งที่อยากทำให้สำเร็จ |
| --- | --- | --- |

## 3. User stories
1. ในฐานะ <ผู้ใช้> ฉันอยาก <ทำอะไร> เพื่อ <ได้อะไร>

## 4. รีไควร์เมนต์ที่ต้องทำ (functional)
| รหัส | ต้องทำอะไร | เกณฑ์ยอมรับ (ตรวจยังไง) | ความสำคัญ |
| --- | --- | --- | --- |
| REQ-1 | | ทำ X แล้วต้องเห็น Y | ต้องมี / ควรมี |

## 5. พฤติกรรมและกรณีขอบ
| รหัส | สถานการณ์ | ต้องเกิดอะไร |
| --- | --- | --- |
| EDGE-1 | ค่าว่าง / ผิดรูป / ซ้ำ / ทำพร้อมกัน / เน็ตหลุด | |

## 6. ข้อมูลและกฎธุรกิจ
ตัวเลข การปัดเศษ สกุลเงิน สิทธิ์ เวลาและเขตเวลา (ค่าเริ่มต้น Asia/Bangkok) ข้อมูลส่วนบุคคล

## 7. รีไควร์เมนต์ไม่ใช่ฟังก์ชัน (non-functional)
ความเร็ว ความปลอดภัย การเข้าถึง (accessibility) ภาษา อุปกรณ์/เบราว์เซอร์ที่ต้องรองรับ ความเข้ากันได้กับของเดิม

## 8. UX/UI (งานที่มีหน้าจอ)
- flow หลัก: <ขั้นที่ผู้ใช้เดิน>
- หน้าจอและสถานะที่ต้องมี: ดู `plugin-kill-generic-ui` references/ux-flow.md
- design plan: <สรุปสี ฟอนต์ layout หรือลิงก์ไฟล์ design>
- ภาพอ้างอิงที่ผู้ใช้อนุมัติ: <path screenshot/mock ถ้ามี>

## 9. ข้อจำกัด
library ที่ห้ามหรือต้องใช้ งบ เวลา โฮสต์ ระบบที่ต้องต่อ

## 10. ไม่ทำรอบนี้ (out of scope)
-

## 11. คำถามที่ยังเปิด
| รหัส | คำถาม | คำแนะนำของเรา | สถานะ |
| --- | --- | --- | --- |
| Q-1 | | | รอผู้ใช้ / ตอบแล้ว: ... |

## 12. สมมติฐานที่ใช้
- <เรื่อง> — ถ้าผิดจะกระทบ: <...>

## 13. แผน
| ขั้น | แตะอะไร | ครอบคลุม REQ | พิสูจน์ยังไง | โมเดลที่แนะนำ |
| --- | --- | --- | --- | --- |
| 1 | | REQ-1, EDGE-1 | | Sonnet |

ผมตัดสินเองได้: <เรื่องเทคนิคที่ย้อนได้และไม่เปลี่ยนสิ่งที่ผู้ใช้เห็น>
จะกลับมาถามเมื่อ: <...>

## 14. ประวัติการเปลี่ยน
| วันที่ | รหัส | เปลี่ยนอะไร | เพราะอะไร | ผู้ใช้อนุมัติ |
| --- | --- | --- | --- | --- |
```
