# สืบสวน

**We own the answer.** Read-only; no code edits. Output is a citable explanation, or a recommendation with a comparison table.

Use for: "X ทำงานยังไง" "ควรวางโค้ดนี้ไว้ไหน" "ทำไมถึงทำแบบนี้" "แน่ใจเหรอ" "ควรเลือก A หรือ B", and diagnosing runtime symptoms (hang, CPU burn, memory leak) where the output is a diagnosis, not a fix.

## ขั้น

1. Size it: narrow question (one function, one module) → lead reads once itself. Broad question (many files, many services) → send one `scout` with the combined question; add a second only when services are truly separate; lead synthesizes. Unsure → pick narrow.
2. Trace real code from entry to end. For "why", answer from the record, not the code: dig the commits and PR discussion that created that part and every later change (`git log -L`, `git blame`, commit messages, PRs, referenced issues). If the trail is thin, find more sources. Quote what authors actually wrote; clearly separate evidence from inference; state plainly what the record can't answer.
3. Runtime symptom: capture signals from what's actually running (CPU profile, heap snapshot, trace, log), condense to the "smoking gun" (function on the hot path, retention chain of the leaked object, loop running with no input). Prove the mechanism with added logging or instrumentation before believing it, then point back to file and line. Large artifacts → `scout` condenses.
4. **Read from existing artifacts** (cpuprofile, `.json.gz` trace, heap snapshot, spindump the user provided); never re-run. An artifact is a fixed dataset: identify its format and use the matching tool. Convert to a queryable form before reading (e.g. dump into sqlite, one row per sample/frame/node), then trace: heaviest frames down to the hot path, leaked objects along the retention chain to a GC root, stuck threads with their wait reason. Map frames back to file, symbol, line. A frame without source mapping is not yet a diagnosis: resolve the symbol or say plainly the artifact lacks it. With a before/after capture pair, diff to confirm; without one, call the result "สมมติฐานที่แข็งที่สุดที่ artifact รองรับ", not a confirmed root cause. Conversion and condensing go to `scout`.
5. Write the answer as: ภาพรวม → แนวคิดหลัก → flow การทำงาน → ไฟล์อยู่ไหน → จุดที่ต้องระวัง (drop irrelevant sections); for a choose-a-path question, a comparison table plus our own recommendation.
6. Every conclusion cites a `file:บรรทัด` actually read. A search that finds nothing is an answer. Never invent callers or APIs.

No PR, no design sketch. If the investigation leads to a code fix, report findings first, then switch to the bug-fix or feature playbook.

**รายงาน:** findings in the structure above. A "แน่ใจเหรอ" question needs our real opinion with reasons; if the question's premise is wrong, push back. Runtime diagnosis: state the signals captured, the condensed evidence, how the mechanism was proven, the code location, and the artifact path.
