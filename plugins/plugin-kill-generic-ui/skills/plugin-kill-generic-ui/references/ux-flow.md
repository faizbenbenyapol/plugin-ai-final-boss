# UX before looks: flow, states and on-screen copy

A beautiful page that's hard to use has failed. Real designers start from "what task will the user complete" before picking colors. Do this step in plain text or ASCII, no code (far cheaper than fixing built screens), then store the result in section 8 of the requirements file.

## 1. Main tasks and flow

1. **Max 3 main tasks** users come to this screen for, ordered by frequency. Task #1 must be the fastest.
2. **Write the flow of task #1** from entry point (link, notification, home) to success, step by step: what the user sees → does → how the system responds. Count steps and typing instances, then ask which steps can be cut or merged.
3. **Find branches** where the flow breaks: not logged in, no permission, incomplete data, cancel midway, network drop, back button.
4. **One screen, one primary action.** One primary button; the rest secondary. If you can't choose, the screen does too many tasks.

```
Example flow: book a haircut (mobile)
[LINE link] → choose branch (remember last branch) → choose barber/anyone → choose free time
→ enter name+phone (remembered from last time) → confirm → success page + add to calendar
Steps: 5 · Typing: 0 if booked before · Branch: slot taken before confirm → offer nearest time
```

## 2. State matrix

For every screen or component that loads data, specify what each state shows. Cells you can't answer are questions for the user, not guesses.

| Screen | Normal | Empty (first time / no results) | Loading | error | Partial | No permission | Long/many data |
| --- | --- | --- | --- | --- | --- | --- | --- |

"Empty first time" and "no results" differ: first time invites getting started; no results explains how to adjust the search.

## 3. Usability checklist (condensed from Nielsen's heuristics)

Use both when planning and when viewing the real screen. Report only failing items, with where you saw them.

1. **System status visible.** A press is acknowledged immediately. Work over 1 second shows progress.
2. **User's language.** Name things with the user's words, not system terms ("การแจ้งเตือน" not "webhook").
3. **Undo and cancel.** For destructive actions, "เลิกทำ" beats a confirm dialog. If confirming, name the item to be deleted.
4. **Consistent.** Same thing, same name, same look, same place on every page.
5. **Prevent errors before fixing them.** Disable unusable options with a reason. Use the right input type.
6. **Recognition over recall.** Don't force users to remember values from a previous page; show options.
7. **Fast for frequent users.** Remember last values, smart defaults, keyboard shortcuts on large-screen work.
8. **Minimal.** Every element must serve the main task, or cut it.
9. **Errors help fix.** Say what happened, which field, and how to fix. Keep what the user entered.
10. **Help in place.** A short hint next to a confusing field beats a separate manual page.

## 4. Forms and Thai data formats

- Label above the field; never placeholder as label. Mark optional fields "(ไม่บังคับ)" instead of asterisks on every field.
- Validate on field exit, not every keystroke. Show the error under that field. Never clear entered values on failed submit.
- Set `inputmode`/`type` correctly: phone `tel`, numbers `numeric`, email `email`, so mobile shows the right keypad.
- **Thai mobile numbers** 10 digits. Accept with or without dashes, store without, display `081-234-5678`
- **National ID number** 13 digits, validate checksum, display `1-2345-67890-12-3`
- **Address** in Thai order: บ้านเลขที่ ถนน ตำบล/แขวง อำเภอ/เขต จังหวัด รหัสไปรษณีย์. After postcode entry, offer ตำบล/อำเภอ to pick; saves much typing.
- **Dates** agree in requirements whether to display พ.ศ. or ค.ศ. Always store as ค.ศ./ISO. Time zone Asia/Bangkok.
- **Baht** `฿1,250.00` or `1,250 บาท`; pick one format for the whole app. Table numbers right-aligned with equal-width digits (`font-variant-numeric: tabular-nums`)
- **Names** if a title prefix is needed, make it a choice, not required. Name fields long enough for long Thai names.

## 5. On-screen copy (microcopy)

- Words make use easier, not decoration. Each message does one job.
- **Buttons say what will happen.** "บันทึกการแก้ไข" not "ตกลง" or "Submit"; "ส่งใบเสนอราคา" not "ดำเนินการต่อ"
- **Same action name through the flow.** Button "เผยแพร่" → notice "เผยแพร่แล้ว" → filter "ที่เผยแพร่"
- **error** no apologies, no vagueness: "เบอร์โทรต้องมี 10 หลัก" not "ขออภัย เกิดข้อผิดพลาด"
- **empty state** is an invitation to act with a button to do it now, not a description of emptiness.
- Polite neutral tone. No "ค่ะ/ครับ" in system messages unless the brand wants it. Don't mix in English when a Thai word people actually use exists.

## 6. Check on the real screen

- Walk task #1's flow on the real screen from entry to success (Playwright or browser). Count steps against the plan.
- If the user approved a mock or reference image: screenshot the real page against it every fix round, until only intended differences remain.
- Walk the section 3 checklist and report only failing items.
