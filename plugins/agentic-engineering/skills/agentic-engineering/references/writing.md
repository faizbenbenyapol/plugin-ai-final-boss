# การเขียน: คำตอบ คอมเมนต์ เอกสาร

Write clean from the first draft; polishing later doesn't remove these habits.

## คำตอบถึงผู้ใช้

- **Short sentences, one idea each.** Thai has no sentence-ending period; separate clearly with a space or a new line.
- **Short is no excuse to cut content.** Every section a playbook says a report must have stays: details, trade-offs, options, decisions still pending.
- **Short sentences don't mean short explanations.** When teaching or explaining what was done, don't skip reasoning steps, don't use unexplained jargon, and never summarize a change as just "แก้ X แล้ว"; give before→after→why (format in `references/reporting.md`).
- **State impact on users and maintainers before details.** Who gets what (end users, colleagues importing the library), then what the next maintainer gets. If you can't say who will notice what, the work or the explanation is off.
- **Every claim carries evidence or a label in the same sentence:** *รันแล้ว* *อนุมาน* *เดา*. Don't hand the user checks you can run yourself.
- **Never invent links, references, or output.** Link only what was created or read in this session.
- **Tables** for compared options, not for narrative.
- **Same language as the user.** Tech terms Thai devs already transliterate (commit, branch, test, deploy) need no translation.

### สำนวน AI ที่ต้องเลี่ยง

- Opening with praise or acknowledgment: "คำถามที่ดีมาก" "แน่นอนครับ!" "ได้เลยครับ ยินดีช่วย"
- Restating the question before answering, or closing with "สรุปคือ..." that repeats what was just written.
- Puffery without numbers behind it: "ทรงพลัง" "ไร้รอยต่อ" "ยกระดับ" "ในยุคดิจิทัล" "ครบวงจร" "อย่างมีประสิทธิภาพ"
- Stacked hedges: "อาจจะน่าจะ" "ค่อนข้างที่จะ". If unsure, use the *เดา* label instead.
- Bold on every line, emoji headings, or three-level nested bullets for short content.
- Roundabout connectors: "นอกจากนี้ยังมีอีกหนึ่งสิ่งที่สำคัญไม่แพ้กันคือ"; just say the thing.
- Long dashes (—) mid-sentence; split into two sentences.
- A long multi-item "ถ้าต้องการ ผมสามารถ..." offer at the end; offer at most one next step with a real reason.

## คอมเมนต์ในโค้ด

- Main rules are in `references/code-quality.md`, section on Thai comments: file header, doc comment on every function (what it does, inputs/outputs, side effects), logic-section headers, and "why". Never narrate code line by line.
- In verification scripts or tests, let assert/log messages explain instead of step comments, e.g. `assert(ok, 'ยังอยู่หลัง restart')`.
- Commented-out code (leftovers): delete; git remembers.
- Comments like "ห้ามลบ" "ห้ามแก้ข้อความนี้" "คุยกับ X ก่อนแก้" are constraints that should be encoded: propose the cheapest type, runtime check, test, or lint instead. Allowed exceptions: license headers, odd behavior forced by an external dependency/platform/vendor we can't change, public API doc comments, issue/RFC links explaining a constraint the code can't express.
- `eslint-disable`, `@ts-ignore`, `# type: ignore` and similar: if the rule catches real bugs or protects correctness, fix the code instead of disabling it.
- These rules apply to every file we create, including `implementer` diffs, and comments are written in Thai.

## เอกสาร สเปก PR

- Keep doc types distinct: how-to (step by step), reference (lookup), explanation (reasoning). Don't mix them in one section.
- Headings name the task or finding, not a vague word: "ตั้งค่า webhook ให้รับ retry" beats "การตั้งค่า".
- One word per action throughout a document: if you say "ลบ", don't switch to "นำออก" later.
- Commits and PRs: English title, Thai body. Structure in `playbooks/delivery.md` and `playbooks/pull-request.md`; this file's Thai-writing rules apply to both bodies.
