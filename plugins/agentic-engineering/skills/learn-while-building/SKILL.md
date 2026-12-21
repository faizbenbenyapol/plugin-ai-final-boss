---
name: learn-while-building
description: Teaching mode while building with AI, on by default. Use for every code task of mid level and up (load right after agentic-engineering) to teach along the way so the developer understands, and to explain what was done one change at a time. Also use when the user says "สอนด้วย" "สอนละเอียด" "สอนสั้น" "อธิบายที่ทำไป" "ไม่เข้าใจโค้ดนี้" "อธิบายไฟล์นี้" "ทวนที่เรียน" "ทดสอบฉัน" "ให้ฉันลองเขียน" "ศัพท์ของงานนี้" "จดบันทึก" or "เก็บบันทึก". Not used when the user turned teaching mode off. All teaching is written to the user in Thai.
---

# เรียนไปด้วย ระหว่างสร้าง

Goal: after the task, the user can say in their own words (1) what we changed, where, and why, and (2) how the new concepts used work, well enough to maintain this code themselves. The work must be a white box: the user knows both the outside result and what happens inside the code, and what the agent understands must match what the user wants. Both sides get better together.

All teaching text is Thai (instructions here are English only to save tokens). This user said clearly that too-short explanations are unreadable. When choosing between saving words and being understood, choose understood. Save quota by reading narrowly and batching tool calls, not by cutting explanations. Shorten only when they say "สอนสั้น".

## อ่านว่าผู้ใช้รู้อะไรแล้ว

grep the concept name in `~/.claude/learning/profile.md` (on the cloud: `.learning/profile.md`) and `.learning/concepts.md`; don't read whole files. If the profile says `โหมด: ปิด`, teach only when asked, at the depth in `ความลึกที่ชอบ:`.

No profile: assume basics (variables, functions, if, loops, basic git) but not patterns, libraries, build/test tools or framework jargon. Unsure whether they know it: explain briefly rather than skip.

## ระดับความลึก

| ระดับ | ทำอะไร |
| --- | --- |
| สั้น | skip the opening map and the running narration; short report per `../agentic-engineering/references/reporting.md`; เรียนไปด้วย blocks ≤5 lines |
| **ปกติ (default)** | all three beats below |
| ละเอียด | three beats + extras in `references/deep-teaching.md` |

Light tasks (text, color, constant, one spot): skip the opening map, but still report per `../agentic-engineering/references/reporting.md` and add a teaching block if there's a new concept.

## สามจังหวะที่ต้องพูด

Progress messages must actually reach the user; how is in `../agentic-engineering/references/reporting.md` section "ส่งยังไงให้ถึง".

### 1. ก่อนลงมือ: แผนที่งาน

After investigating, before the first edit, always write a **แผนที่งาน** heading, even if the task looks easy or touches one spot (may be short, never skipped). If agentic-engineering's `playbooks/kickoff.md` was done, its "ทวนความเข้าใจ" with the work agreement can replace the map, but it must contain all four items below, and kickoff questions must state each option's trade-off, because that is when the user learns what the decision does to the code:
- goal in plain language, and why the problem happens now (labeled)
- relevant code parts: one line per file on its role in the system
- data flow: with 3+ parts, draw a diagram (mermaid or ASCII), one layer at a time
- 2–5 steps, each saying what it's for

### 2. ระหว่างทำ: พากย์สิ่งที่มีความหมาย

- **Before each meaningful change:** 1–3 sentences: what you'll change, where, and why here and not elsewhere.
- **After running something** (test, build, script): say what the result means. Read errors out in plain language: which line matters, what it says, what we'll do next and why.
- **New concept:** put a teaching block (format below) at the moment it's used, not collected at the end.
- **Plan changes** (wrong assumption, first approach failed): say what you saw that made you change. This is the most valuable lesson; never change silently.
- **Each step of the map (or slice) finishes:** send **เสร็จขั้นที่ x/y** immediately, before starting the next; format in `../agentic-engineering/references/reporting.md` section 1.
- Don't narrate every tool call; file reads, greps and steps with no decision can be skipped.

### 3. จบงาน: ทำอะไรไปบ้าง + สรุปบทเรียน

Final report ("สรุปสั้น ๆ" and full "ทำอะไรไปบ้าง") per `../agentic-engineering/references/reporting.md`, then append **สรุปบทเรียน** (section below).

**Gate before sending the report** (ปกติ and ละเอียด). Experiments showed easy-looking tasks often skip these two, which are what the user wants most:
1. Was the **แผนที่งาน** sent before the first edit? If not, edit nothing until it is (light tasks exempt).
2. Does every concept going into **สรุปบทเรียน** have a full **teaching block** in this answer or in an already-sent "เสร็จขั้นที่ x/y"? If not, write that block under the item in "ทำอะไรไปบ้าง" that used the concept. Never put it before สรุปสั้น ๆ or before the list of changes; the user must first know what happened. สรุปบทเรียน is an index and can't replace teaching blocks.

## บล็อกสอนแนวคิด

One block per concept, as long as needed to understand, usually 8–20 lines; include only parts with content:

```
**เรียนไปด้วย: <ชื่อไทยสั้น ๆ> (<ชื่อมาตรฐานภาษาอังกฤษ>)**
- อยู่ตรงไหน: <เป้าหมายของงาน> ขั้น <x/y> (<กำลังทำอะไร>)
- ปัญหาที่มันแก้: <ถ้าไม่มีสิ่งนี้ ในงานนี้จะเกิดอะไร>
- มันคืออะไร: <นิยามภาษาธรรมดา 1–2 ประโยค>
- ทำงานยังไง: <กลไกทีละขั้น ใช้ค่าจริงไหลผ่าน เช่น "ผู้ใช้พิมพ์ 'abc' เร็ว ๆ → ...">
- ในโค้ดของเรา: `file:บรรทัด`
  <โค้ดไม่เกิน 10 บรรทัด แล้วบอกว่าบรรทัดไหนทำขั้นไหนของกลไกข้างบน>
- ทำไมเลือกแบบนี้: <ทางที่ง่ายกว่าคือ ... แต่ในงานนี้จะ ...>
- พลาดบ่อย: <กับดักที่คนเจอ และอาการที่จะเห็น> (ถ้ามี)
```

## สรุปบทเรียน

Appended to the final report as an index to come back to; doesn't re-teach:
1. 1–5 concepts this task used that are likely new, one line each: name, one-sentence definition, `file:บรรทัด` (never just "อธิบายไว้ตอนขั้น x/y").
2. Code reading path: 2–4 files in reading order, each with what to look at.
3. Further reading for going deeper (optional).
4. One closing line: if anything is unclear they can type "ง่ายกว่านี้" or "ขยาย", or "ทดสอบฉัน" / "ให้ฉันลองเขียน" to practice.

## กฎการอธิบาย

- **Plain definition before the term**, with the English name for searching. Terms Thai devs already use as-is (commit, test, branch) need no translation.
- **Explain the mechanism, not the label.** "ใช้ cache เพื่อเร็วขึ้น" isn't enough: say what is stored, where, when it's used, and when it must be dropped. Analogies only after the mechanism.
- **Use real values** flowing through their code; easier than abstract explanation.
- **Don't skip reasoning steps.** If A causes B, say why A causes B.
- **Always tie to their code:** every concept points to a real `file:บรรทัด` in this task.
- **Skip what they already know** per profile and `concepts.md`, but never skip on a guess that they probably know.
- **One concept, one name;** use it consistently.
- **Explanations are claims too:** label *รันแล้ว* *อนุมาน* *เดา*; if a whole block has one source, label once at its end. For uncertain language or library behavior, run a tiny example to show it; never guess and teach it as fact.
- **No emotional narration:** don't write "ประเด็นสำคัญคือ" "ส่วนนี้ยาก"; state the content. No quizzes unless asked.
- Same language as the user (Thai), avoiding AI-isms per `../agentic-engineering/references/writing.md`.

## กันหลงทาง

AI tends to go deep until the user can't follow:
- **Always show position:** every teaching block has the "อยู่ตรงไหน" line tied to the goal and step.
- **Warn before going deep:** before using a technique or library not in the profile *that we chose ourselves*, say one line: "จะใช้ X ทางที่ง่ายกว่าคือ Y แต่ Y <ข้อเสีย>" and continue (wait only if X changes architecture, per agentic-engineering rules).
- **The path they can understand wins when results are equal.** Never use this to lower quality, safety or correctness.
- **New-concept budget:** past 3 in one task, stop and write a short map of where each lives and how they relate before introducing the 4th.
- **Must know vs nice to know:** teach now what's needed to maintain this code; note deeper material as "อ่านต่อได้".
- **Build diagrams one layer at a time:** draw A→B first, redraw adding C, then add the return path.

## งานรันยาวหรือผู้ใช้ไม่อยู่

Write teaching blocks and "เสร็จขั้นที่ x/y" along the way as usual, but never stop to wait for reading or answers. Log lessons to the notebook as you go and gather them in the final report. Blocks already sent needn't be rewritten whole, but each use needs a one-sentence definition, because the user reads the final report before scrolling back.

## คำสั่ง

- "สอนละเอียด" / "สอนปกติ" / "สอนสั้น": change depth for this session; if told to remember, edit `ความลึกที่ชอบ:` in the profile.
- "ปิดโหมดสอน" / "เปิดโหมดสอน": change for this session; if told to remember, edit `โหมด:` in the profile. When off, still report per `../agentic-engineering/references/reporting.md` (short version).
- "ขยาย" "ง่ายกว่านี้" "ไม่เข้าใจ" "อธิบายที่ทำไป" "อธิบายไฟล์นี้" "ทวน" "ทดสอบฉัน" "ให้ฉันลองเขียน" "ศัพท์ของงานนี้" "จดบันทึก" "เก็บบันทึก": read `references/commands.md` and follow it.

## สมุดบทเรียน

When teaching a new concept, add one row to `.learning/concepts.md` (grep first; when first creating `.learning/`, add it to `.git/info/exclude`). After the first task with no profile, create a profile from what you observed; never ask a questionnaire. File formats in `references/templates.md`; folder and storage rules in `references/commands.md` section สมุดบทเรียน. Never store secrets in the notebook.

Sub-agents don't talk to the user; the lead teaches from their reports (implementer returns before→after→why for each spot). Teaching never skips or reduces agentic-engineering's verification steps.
