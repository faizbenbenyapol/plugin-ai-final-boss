# ตั้งโจทย์ร่วม และถามกลับระหว่างทาง

**User and agent must share the same understanding before work starts**, both outside (what the user will see) and inside (which code changes, how, why). The work is a white box, not a black box where the user can't tell what the agent did. Once agreed, the agent may work long without stopping to re-ask agreed points.

Use for: features, large work, long runs, refactors that change what the user sees, bugs where the "correct behavior" is unclear, and requests with multiple readings.

Skip for: light work, bugs whose correct behavior is already clear (a test or spec states it), read-only work, and when the user says "ตัดสินใจเองได้".

## คำขอกำกวม

If the user's description could mean more than one problem, before the first question round list 2–3 possible problems, each with **the industry term** for it (one term) and **the signal that distinguishes it from the others**, then say which one we think it is and why. The user gains a precise term for future requests, and the first round hits the point. (Adapted from pstack 0.15.47 `/reframe`.)

## ขั้น

1. **Explore before asking.** Read the relevant code narrowly so you ask only what code can't answer. Never ask what you can find yourself (language, framework, whether tests exist, who calls this function).

2. **Restate understanding.** Write "ผมเข้าใจว่า" in plain language: who it's for, what the user will see when done, and the parts of the system to be touched (one line per file stating its role). This can replace learn-while-building's "แผนที่งาน".

3. **Ask in rounds**, ordered by cost of guessing wrong: things expensive to fix later go first. Cover these categories as far as the work has open points:
   - **Goal and users:** who uses it, when, what the real problem is
   - **Scope:** what's in and out this round. Every sub-feature we think is needed but the user didn't mention must be asked as "อันนี้ทำด้วยไหม"
   - **Behavior and edge cases:** empty values, malformed values, duplicates, concurrency, what the user sees on error
   - **Data and business rules:** numbers, rounding, permissions, money, time and time zones
   - **Constraints:** forbidden/required libraries, speed, backward compatibility
   - **Done criteria:** how the user will verify it's done (steps to click or commands to run)
   - **Working style:** ask along the way, or run long and summarize once; where they want checkpoints

   Every question has 3 parts, so the user answers fast and learns:
   - **Why ask:** what happens if chosen wrong
   - **2–4 options** with short trade-offs
   - **Our recommendation** as the first option, with reason

   If a multiple-choice tool exists (e.g. AskUserQuestion), use it, max 4 questions per call; split into rounds if more. User answering "ตามที่แนะนำ" means accept the recommendation for every unanswered question.

   **Ask as a design tree.** The user wants requirements captured in maximum detail: one decision branches into dependent sub-decisions. Each round ask only the **frontier**: questions whose prerequisites are fully answered. Questions depending on one still open in the same round wait for a later round. Put the whole frontier in one message per round, because every round resends the full context. After answers, recompute the frontier. **Medium work: max 2 rounds**; record the rest under "คำถามที่ยังเปิด" with recommendations the user can edit in the file. **Large work or new project:** keep asking until the frontier is empty, i.e. every branch is decided or openly recorded as an assumption; nothing is silently guessed. **Facts** (what code does, whether a library supports X) are ours to find; **decisions** belong to the user. Without AskUserQuestion use this format, written so "ใช่" means accept the recommendation:

   ```
   **Q1 – <หัวข้อ>**: <คำถาม ทำไมต้องถาม ตัวเลือก>
   แนะนำ: <คำตอบที่แนะนำ + เหตุผลหนึ่งบรรทัด>
   ```

   **Depth follows "expected pain" = probability of needing a fix × pain of fixing**, not equal depth for everything. A wrong button color is a quick fix: choose it ourselves and record as an assumption. Anything that, if wrong, forces data migration or changing every caller (DB schema, persisted data shape, APIs others call, money or permission rules) must be clearly agreed before the first line is written, because what isn't decided at planning gets decided at review, where changing course costs most. Over-planning is also waste: one-shot, easily reversible work needs no multi-layer plan.

   **Show, don't describe.** For questions about what the user sees or the system's shape, show a visual instead of a wall of text: a rough screen mockup (inline visual or throwaway HTML), an option comparison table, or a data-flow diagram. Visuals aid the decision; the real agreement stays in the requirements file.

   **Stop asking** when the frontier holds only things that are easy to fix if guessed wrong and don't change what the user sees. Decide those ourselves and record as assumptions. Never ask just to offload technical decisions we should know better. For work with a UI, also ask the UX category per `plugin-kill-generic-ui` step 0 in the same round.

4. **Write the requirements file into the repo.** Every task through kickoff (except bugs where we only asked what the correct behavior is, and ambiguous requests settled by one question — those just state the agreement in chat) writes `docs/requirements/<ชื่องาน>.md` per `references/requirements-template.md` (medium: short version; large: full version), status "ร่าง", and sends it to the user to read. This file replaces the old `docs/specs/` (repos that already have `docs/specs/` keep using it). In chat, summarize as a short agreement:

   ```
   **ข้อตกลงงาน: <ชื่องาน>**
   - เป้าหมาย / ใครได้อะไร:
   - ทำ:
   - ไม่ทำรอบนี้:
   - พฤติกรรมและกรณีขอบ:
   - เกณฑ์เสร็จ (ตรวจยังไง):
   - แผน: ขั้น 1..n เป็นชิ้นแนวตั้ง (slice แรกทะลุทุกชั้นแบบบาง ๆ) แต่ละขั้นแตะอะไร (ไฟล์หรือโมดูล) และพิสูจน์ยังไง
   - ดีไซน์โค้ด (ระดับกลางขึ้นไป ชั้นที่คนข้ามบ่อยที่สุด): ฟังก์ชันหรือ endpoint ที่เพิ่ม/แก้ ชื่ออะไร รับอะไร คืนอะไร ไฟล์ไหนเพิ่ม ไฟล์ไหนแก้ และ schema ที่เปลี่ยน
   - ผมตัดสินเองได้: <เรื่องเทคนิคที่ย้อนได้ และไม่เปลี่ยนสิ่งที่ผู้ใช้เห็น>
   - จะกลับมาถามเมื่อ: <เรื่องที่ยังเปิด หรือสถานการณ์ที่ต้องให้ผู้ใช้ตัดสิน>
   - สมมติฐานที่ใช้: <...>
   ```

   The chat agreement is only a summary; the file is authoritative. If they conflict, the file wins.

5. **Plan models.** Fill the "โมเดลที่แนะนำ" column in the plan table per `references/model-routing.md`, then tell the user in one line which steps should switch `/model` and where `/clear` is fine.

6. **Wait for one confirmation, then work long.** User present: wait for the answer before editing the first file. Once confirmed, set the file status to "ยืนยันแล้ว (<วันที่>)" and commit this file as the task's first commit. User absent (scheduled task, or said they'll check back): use all recommendations, keep status "ร่าง", put a **รอยืนยัน** label at the top of the report, and continue only with reversible parts.

## ด่านตรวจรีไควร์เมนต์ (ระหว่างทำ)

The requirements file is the reference for the whole task, not write-once-and-forget. Be economical: grep only the `REQ-`/`EDGE-` rows this slice covers; don't re-read the whole file.

- **Before each slice:** read the rows the slice covers per the plan table.
- **After each slice:** check actual results against each acceptance criterion: ผ่าน / ไม่ผ่าน / สรุปไม่ได้, with evidence. Re-run tests of already-passed REQs this slice touches; a previously passing item that now breaks counts as "ไม่ผ่าน" for this slice.
- **Before the final report:** walk every REQ and EDGE; an item without evidence must not count as done.
- **If you find the file can't be followed, shouldn't be, or you're about to deviate from it** (technically infeasible, self-contradiction, a better approach found, or the user adds something mid-way): **always stop the affected part and ask first.** Never change then tell. Use the change-request format:

  ```
  **คำขอเปลี่ยน CR-<เลข>** กระทบ: REQ-3
  - ไฟล์บอกว่า: <...>
  - เจออะไร: <หลักฐาน file:บรรทัด หรือผลที่รัน>
  - ทางเลือก: ก) <...> ข) <...> (พร้อมผลกระทบต่อเวลาและสิ่งที่ผู้ใช้เห็น)
  แนะนำ: <...>
  ```

  Work independent of the answer may continue. After user approval: edit the file, add a row to "ประวัติการเปลี่ยน", and commit with the related code. User absent: follow the original file if still possible; otherwise pick the reversible option and record the CR as "รอยืนยัน".
- **Reversible technical matters that don't change what the user sees** (under "ผมตัดสินเองได้") need no CR, but if they change the plan table, update the table in the same commit.

## ระหว่างทำ: ถามกลับเมื่อไม่แน่ใจ

Classify the uncertainty into 3 kinds before deciding whether to ask:

| แบบ | ตัวอย่าง | ทำ |
| --- | --- | --- |
| Findable yourself | who calls this function; does the library really do this | Read or run it yourself; never ask |
| Reversible technical, user sees no difference | variable names, file split, Map vs object | Decide yourself, explain reasoning in the teaching block |
| User must decide | behavior the agreement doesn't cover, adding/cutting features, business rules, look and usability, architecture, or finding the agreement is wrong | Ask; never guess |

- **Ask the same way as step 3:** why ask, options, recommendation, plus what you found that prompted the question.
- **User present:** ask immediately; continue work independent of the answer; dependent work waits.
- **User absent:** choose the safest, most reversible path, record it as "สมมติฐานรอยืนยัน" in section 12 of the requirements file (add section 12 to ฉบับย่อ when there are assumptions; no requirements file: in your notes for the final report; a decision log only if the task already keeps one per `references/decision-log.md`), continue, and report it at the top at the end.
- **Found worthwhile work outside the agreement:** never do it silently. Ask "อันนี้ทำด้วยไหม" if the user is present; otherwise write it as a proposal at the end of the report.
- **Agreement changes** always go through a change request (section "ด่านตรวจรีไควร์เมนต์"). Never edit the requirements file before user approval.
- **Long work:** send short checkpoints at the agreed points: what's done, what you decided yourself, what's next.

## ระดับการถาม

| ผู้ใช้พูด | ผล |
| --- | --- |
| "ถามละเอียด" (default) | Follow this whole file |
| "ตัดสินใจเองได้" | Skip step 3; use recommendations and write the agreement for the user to read before starting. Along the way ask only before opening a PR or merging (SKILL.md item 5) and about things that make the agreement wrong; record the rest as assumptions |

If the user asks you to remember, save it in the learner profile (`ระดับการถาม:`).

## รายงานจบงาน

Add a **ใครตัดสินอะไร** section to the report:
- ผู้ใช้ตัดสิน: <ข้อที่ตอบในขั้น 3 หรือระหว่างทาง>
- ผมตัดสินเอง: <เรื่อง + เหตุผลหนึ่งบรรทัด>

Assumptions still awaiting confirmation go only in the "เรื่องที่รอคุณ" section of `references/reporting.md`.

Also summarize REQ/EDGE as a count (ผ่าน x/y) with a list of items that are ไม่ผ่าน or สรุปไม่ได้. The per-item table goes in section 2 of the handoff guide; don't repeat it in chat. Set the file status to "ส่งมอบแล้ว" when the handoff guide (`playbooks/handoff.md`) is done.
