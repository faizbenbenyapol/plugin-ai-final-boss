# แอป native: iOS และ Android

ดัดแปลงจาก Impeccable (Paul Bakaus, Apache-2.0) ซึ่งกลั่นมาจาก platform-design-skills ของ ehmo (MIT) ดู `licenses/NOTICE-impeccable.md`

ใช้เมื่อเป็นแอป native หรือ cross-platform ที่ส่งขึ้นเครื่องจริง (SwiftUI, UIKit, Jetpack Compose, React Native, Expo, Flutter) บน native แนวทางของแพลตฟอร์มคุมโครงสร้าง การนำทาง และ interaction ในทุกโหมด แบรนด์แสดงออกผ่านชั้นที่แพลตฟอร์มเปิดให้: สี tint, ตัวอักษร, motion, เนื้อหา `tells.md` และ `tokens.md` ใช้กับ native ได้เฉพาะส่วนที่ไม่ขัดไฟล์นี้

**บททดสอบ slop ของ native:** คนใช้เครื่องนั้นคล่อง ๆ ไว้ใจแอปได้ไหม หรือต้องสะดุดกับคอนโทรลที่ผิดสเปก? ลายเซ็นที่พบบ่อยที่สุดของ iOS คือ "port มาจากเว็บ" (nav bar ทำเอง, gesture ย้อนกลับทำเอง, ปุ่มหน้าตาเว็บ, affordance ที่ต้อง hover) ของ Android คือ "แอป iOS ใส่ชุด Android" (bottom nav ลอกจาก iPhone, ลูกศรย้อนที่ไม่สนปุ่ม Back ของระบบ, switch ทรง Cupertino)

| | iOS (HIG) | Android (Material 3) |
| --- | --- | --- |
| **ขอบจอ** | วางใน safe area ไม่มีคอนโทรลใต้ notch, Dynamic Island, home indicator | edge-to-edge + window insets (status bar, nav bar, cutout, คีย์บอร์ด) |
| **การนำทาง** | tab bar 2–5 ส่วน (เป็นส่วน ไม่ใช่ action), navigation stack, sheet สำหรับงานย่อย | navigation bar 3–5 ปลายทางบนจอแคบ, rail หรือ drawer บนจอกว้าง ห้ามใช้ bottom bar ของมือถือบนแท็บเล็ตตรง ๆ |
| **ย้อนกลับ** | ปัดขอบซ้ายต้องใช้ได้เสมอ ห้ามปิดหรือทับ | ปุ่ม Back และ predictive back gesture ต้องทำงานเสมอ ห้ามดัก |
| **หัวจอ** | large title บนจอบนสุด หดเป็น inline ตอน scroll | top app bar + FAB เมื่อจอมี action หลักเดียว |
| **เป้ากด** | ≥ 44×44 pt มีระยะห่าง | ≥ 48×48 dp ห่างกัน ≥ 8 dp |
| **ตัวอักษร** | Dynamic Type ผ่าน text style ของระบบ ห้ามขนาดตายตัว, SF ทำงาน UI ฟอนต์แบรนด์ใช้ที่ display, ขั้นต่ำ 11pt เนื้อหา 17pt | type scale ของ Material (Display Headline Title Body Label), Roboto ทำงาน UI ฟอนต์แบรนด์เข้าทาง type scale, หน่วย sp เสมอ |
| **สี** | semantic color ของระบบ (label, systemBackground, separator, tint) hex ดิบพังใน Dark Mode, tint สีเดียวสำหรับสิ่งที่กดได้ | color role (primary, on-primary, surface, outline, error), Dynamic Color บน Android 12+ พร้อม fallback, ระดับชั้นด้วย tonal surface ไม่ใช่เงาสุ่ม |
| **ธีมมืด** | Dark Mode คือรูปโฉมระดับหนึ่ง ออกแบบและทดสอบทั้งสอง | dark theme คือ scheme ระดับหนึ่ง ไม่ใช่กลับสีลวก ๆ |
| **วัสดุ** | system material สำหรับ blur หลัง bar และ sheet ห้าม glassmorphism ทำเอง | — |
| **คอนโทรล** | Switch, segmented control, stepper, picker, action sheet, alert, context menu, swipe action ของระบบ, ไอคอน SF Symbols ไม่ผสมชุดไอคอนเว็บ, ลิสต์แบบ grouped/inset สำหรับ settings | ปุ่ม filled/tonal/outlined/text, FAB อันเดียวต่อจอ, chip, snackbar สำหรับ feedback ชั่วคราว, dialog เฉพาะการตัดสินใจที่ต้องขัดจังหวะ ห้าม port คอนโทรล iOS |
| **Modal** | sheet สำหรับงานย่อยที่ปิดได้, full-screen cover สำหรับงานจมดิ่ง, Cancel/Done ชัด, ปัดลงปิดได้ เว้นแต่จะเสียข้อมูล | bottom sheet, Material dialog |
| **Motion** | transition ของระบบ (push เลื่อน, sheet ขึ้น, ปิดย้อนทาง), เคารพ Reduce Motion (crossfade แทน parallax) | container transform, shared-axis, fade-through, เคารพ Remove animations |

## ตรวจ (แทนการ screenshot เบราว์เซอร์)

- **iOS** — build แล้วรันบน Simulator: `xcrun simctl io booted screenshot <path>` (หลายเครื่องให้ใช้ UDID จาก `xcrun simctl list devices booted`), สลับธีม `xcrun simctl ui booted appearance dark`, ตรวจที่ Dynamic Type ขนาดใหญ่เพื่อจับข้อความถูกตัด
- **Android** — `adb exec-out screencap -p > <path>` (หลายเครื่องใช้ `adb -s <serial>`), ธีมมืด `adb shell cmd uimode night yes`, ฟอนต์ใหญ่ `adb shell settings put system font_scale 1.3` อ่านค่าเดิมก่อนและคืนค่าหลังตรวจ, จับทุกคลาสอุปกรณ์ที่แอปรองรับ
- Simulator/emulator ให้ความกว้าง ส่วนท่าจับ gesture refresh rate performance ต้องใช้เครื่องจริง **บอกเสมอว่าหลักฐานมาจากอะไร**
- ขั้น 4 ของ SKILL.md ยังใช้ครบ: empty, loading, error, ข้อมูลผิดปกติ, accessibility (VoiceOver/TalkBack อ่านป้ายและประกาศสถานะ)
