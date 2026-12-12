# แหล่งงานวิจัยและแนวทางที่ใช้ในรุ่น 1.2.0

ไฟล์อ้างอิงสำหรับคนดูแลสกิล ไม่ต้องอ่านตอนทำงาน แต่ละบรรทัดคือ ข้อค้นพบ → สิ่งที่สกิลเปลี่ยน (ไฟล์)

## ทำไม UI ที่ AI สร้างหน้าตาเหมือนกัน และอะไรช่วย

- Anthropic, "Improving frontend design through Skills" — โมเดลลงค่าเฉลี่ยของหมวด ห้าม Inter แล้วไปลง Space Grotesk → ไม่ใช้ลิสต์ฟอนต์แนะนำ ใช้การสุ่ม (`direction.md`) https://claude.com/blog/improving-frontend-design-through-skills
- Zhang et al., Verbalized Sampling (arXiv 2510.01171) — mode collapse มาจาก typicality bias ให้เขียนหลายตัวเลือกพร้อมความน่าจะเป็น ความหลากหลายเพิ่ม 1.6–2.1 เท่า → 7 โลกพร้อมคะแนนความโหล แล้วสุ่มจากตัวที่ ≤ 40 (`direction.md`) https://arxiv.org/abs/2510.01171
- Design Creativity Bench (preprint, 2026) — โมเดลทำตาม brief ได้ >90% แต่ความต่างข้ามโจทย์ต่ำกว่าคนมาก → วัดผลด้วยความต่างข้ามโจทย์ ไม่ใช่ความกล้าในงานเดียว https://arxiv.org/pdf/2610.11539
- UI-Bench (arXiv 2508.20410) — เครื่องมือบนโมเดลเดียวกันได้ผลต่างกันมาก กระบวนการสำคัญกว่าโมเดล https://arxiv.org/pdf/2508.20410
- Vision-guided iterative refinement (arXiv 2604.05839), ReLook (arXiv 2510.11498) — วนดูภาพ-วิจารณ์-แก้ช่วยได้ถึง +17.8% แต่วนซ้ำแย่ลงได้ → ไม่เกิน 2 รอบ เก็บรุ่นที่ดีที่สุด (`finish-review.md`)
- DesignBench (arXiv 2506.06251), AUV-Bench (preprint) — โมเดลหาจุดผิดเองได้น้อย แต่แก้ได้ดีขึ้นมากเมื่อชี้จุดชัด → slop-scan ก่อน แล้วผู้ตรวจใช้รายการตรวจที่ระบุชื่อปัญหา
- ArtifactsBench (arXiv 2507.04952), UICrit (arXiv 2407.08850) — ผู้ตรวจที่มี checklist + หลายภาพ ตรงกับผู้เชี่ยวชาญ ~91% → ผู้ตรวจแยกพร้อมคำถามตายตัว
- IFScale (arXiv 2507.11538), Chroma "Context Rot" — กฎยิ่งมากยิ่งทำตามน้อยลง กฎต้น ๆ ถูกทำตามมากกว่า context ยาวทำให้แย่ลง → SKILL.md สั้นลง กฎสำคัญอยู่บนสุด ไฟล์อ่านเฉพาะส่วน
- Anthropic frontend-design skill และ skill authoring best practices — 5 กลุ่มหน้าตา AI, ตรวจแผนกับ brief ก่อนโค้ด, SKILL.md สั้น อ้างอิงชั้นเดียว https://github.com/anthropics/skills
- Impeccable 4.13.8 (Paul Bakaus) — mode-operate, mode-persuade, new-work, finish review https://github.com/pbakaus/impeccable

## หลักฐาน UX/UI ที่เปลี่ยนวิธีทำงาน

- Tuch et al. 2012 (Google Research) — หน้าเรียบ + โครงคุ้นเคย ได้คะแนนแรกเห็นสูงสุด → โครงคุ้น ผิวโดดเด่น (`SKILL.md`, `build.md`) https://research.google/pubs/pub38315/
- Lindgaard et al. 2006 — ตัดสินความสวยใน 50ms และคงที่ → ตรวจจอแรกก่อน
- NN/g Aesthetic-usability effect — ความสวยบังปัญหาการใช้งาน → ตรวจ flow จากพฤติกรรม ไม่ใช่หน้าตา https://www.nngroup.com/articles/aesthetic-usability-effect/
- Google Material 3 Expressive (46 การศึกษา 18,000+ คน; CHI '26) — องค์ประกอบสำคัญหาเจอเร็วขึ้นถึง 4 เท่า งานเสร็จเร็วขึ้น 20% แต่ตัด label ไอคอนแล้วแย่ลง → action หลักใหญ่และเด่น คง label https://design.google/library/expressive-material-design-google-research
- Romaniuk / Ehrenberg-Bass, distinctive assets — ทรัพย์สินแบรนด์ต้องไม่ซ้ำคู่แข่ง → signature move ที่เป็นของโปรดักต์
- NN/g Scrolling and attention (57% เหนือ fold, 74% ใน 2 จอแรก), layer-cake scanning, dashboards preattentive → จอแรก หัวข้อบรรยายตรง กราฟแท่ง/เส้น ไม่ใช้ pie (`build.md`)
- Baymard: inline validation, checkout fields, inline labels, line length → ฟอร์มและความยาวบรรทัด (`build.md`, `ux-flow.md`)
- W3C WCAG 2.2 (target size 24px, focus not obscured, dragging, accessible authentication); APCA ยังไม่อยู่ใน WCAG 3 → `craft-floor.md` https://www.w3.org/WAI/standards-guidelines/wcag/new-in-22/
- NN/g animation duration, skeleton screens; Vercel Web Interface Guidelines; Rauno Freiberg; Emil Kowalski; ibelick baseline-ui → ระยะเวลา easing การโหลด (`build.md` pass 9)
- Punsongserm et al. 2017; Punsongserm & Suvakunta 2025 — ไทยแบบมีหัวอ่านแยกตัวได้ดีกว่า แอปรัฐไทยตัวเล็กเกิน → ไม่ย่อไทยต่ำกว่าละติน (`thai-typography.md`)
- NN/g time on page, Unbounce 2024, Spiegel Research Center, EU DSA มาตรา 25, FTC 2022 dark patterns → copy เข้าใจใน 10 วินาที ความซื่อตรง (`build.md`)
