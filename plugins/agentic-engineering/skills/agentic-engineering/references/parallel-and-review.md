# งานขนานและการรีวิวแบบโจมตี

Every agent costs. **Arena (ประลอง) and swarm (แตกงาน) only when the user orders them.** Adversarial review uses one `reviewer` at full level. Blast radius: the lead does it itself.

## ประลอง (arena): หลายคนทำงานเดียวกัน แล้วรวมส่วนที่ดีที่สุด

Use when: a single attempt would lock in the wrong shape, e.g. a design sketch or an implementation with several valid shapes. Unlike swarm (below), which splits different parts.

1. **Frame:** all contestants get the same prompt, so the prompt is the contract; state the required deliverable. The lead writes 3–6 scoring criteria specific to this task (contestants see only the task, not the criteria).
2. **Pick contestants:** at least two; different models for judgment-heavy work (e.g. `implementer` on Sonnet and another on Opus). Several of the same model is fine when the work is about producing volume.
3. **Separate write areas:** each gets its own worktree (`isolation: worktree`) or scratch folder.
4. **Launch together:** each gets the task, paths to background data, its own write area, and an instruction to return the deliverable with a short rationale: approaches considered and what was dropped. If one returns nothing, continue with N−1 and note it.
5. **Score:** the lead reads every deliverable fully and scores criterion by criterion, not overall feel. Time permitting, have a `reviewer` (different model from the lead if possible) score independently. Agreement = confirmed; disagreement = someone is biased or criteria are ambiguous; read both rationales before deciding.
6. **Pick a base:** the one a maintainer can extend most easily without breaking invariants. If close, pick the cleaner edges or smaller API.
7. **Graft:** walk the losers again for things worth taking, usually one or two each, not most. Integrate by hand under one idea. If all converge, that's strong consensus; ship that shape. If wildly divergent, the problem is unclear: reframe and rerun. Never average differences.
8. **Verify** the merged result like any other work. If verification finds a problem the arena missed, either the frame was wrong (reframe) or a contestant caught it and we didn't graft it (back to step 7).

Deliverable: the synthesized result + short note: base chosen and why, the second scorer's view, what was grafted from each, what was dropped, and verification results.

## แตกงาน (swarm): หลายคนทำคนละส่วน แล้วรวมรายงาน

Use when: you need coverage (audit several subsystems, check several scenarios, try several paths), not comparison. Using arena for coverage or swarm for comparison is a common mistake.

1. State the "done" condition and the required report shape. Choose the form: split pieces, or race on one brief. If racing, announce the selection rule before launch (first to pass / rank all / best).
2. Each brief is self-contained: goal, scope, deliverable, how to verify, what to report. If checking or measuring a commit, specify the SHA and the measurement method (number of runs, what one sample is, order) and have it record both in the result.
3. Reports use the same verdicts as SKILL.md: `ผ่าน`, `ไม่ผ่าน` or `สรุปไม่ได้` (including blocked/can't continue, with reason), with evidence. An agent that can prove defects must report every provable one, not just the first.
4. Merge: discard results missing the SHA and method the brief required, and relaunch once. If it fails again, record a gap. A gap is not a pass; coverage work needs results for every piece.
5. One report in chat: results table, one issue per line, gaps or dropouts. Don't paste raw output.

## รีวิวแบบโจมตี (interrogate)

The attacker tries to break the change or design. Findings survive only if a run proves them. Report findings; don't fix.

1. **Scope:** as the user specifies; otherwise the branch diff from merge base plus working tree. **Intent:** restate from the user's messages, commits and spec.
2. **Launch the attacker:** one `reviewer` (two on different models when the user orders it), given scope, intent and this brief:
   > Break this change. Prove every finding by running against the real code, e.g. a failing test, a repro script, or command output showing wrong behavior. For a design or plan, build a prototype or try it against the current tree. Keep repros in your own area. Report each finding with: title, command run, output obtained, and the output the intent requires. Cut everything not run, including style, naming, structure, and risks that only matter after a future change. Finding nothing is a valid result.
3. **Check every finding:** the lead reruns each finding's command itself. Keep those whose output shows a failure that contradicts the intent; discard the rest. Merge findings with the same root cause. Each attacker finds different things, so the result keeps every confirmed finding, not one attacker's list.

Deliverable: intent (restated), confirmed findings (command, output, how it contradicts intent, who found it) or "ไม่มีข้อค้นพบที่ยืนยันได้", and per attacker the number discarded with reasons.

## Blast radius: การเปลี่ยนนี้จะไปพังอะไรที่อื่น

Use when: "will this break anything?" or a small diff you don't trust yet. Always do the full-level version before shipping.

Just listing callers isn't this job; grep does that in seconds. The job is finding breakage grep can't see. **Don't trust your own writeup**: a plausible writeup always reads convincing, true or not. Find the one or two facts the whole story rests on and prove them by running.

1. **Read the change:** diff, symbols added/changed/removed, and what behaves differently, including what the diff doesn't show.
2. **Find the single fact that makes it safe.** Most risky-looking changes are safe because of one fact, e.g. "this call only deletes dead cache entries and nothing else". If true, most risk cases close at once. Spend time here, not on a long list of "maybes".
3. **Look where grep stops:** read the source of called libraries (check the pinned version and local patches), trace execution timing (microtasks, unmount/teardown), follow what symbol search can't find: JSON returned by APIs, DB columns, wire formats, other languages reading the same bytes, feature flags, code three hops away.
4. **Be honest about every risk:** give real likelihood and cost. Separate confirmed from checked-safe. Cite real `file:บรรทัด`. "Searched, not found" is an answer. Never invent callers or APIs.
5. **Prove that fact:** write a script or test that calls the real code (often just import the same library the app uses and call the worrying function), run it, paste the result. Climb to rung 4–5 of the บันไดความมั่นใจ.
6. If the user orders it, ask two models the same question and merge answers; different models catch different real bugs.

Deliverable: what the change does (including non-obvious parts), the single safety fact with ladder rung and evidence (if unprovable, write "ยังไม่พิสูจน์"), confirmed risks (how it breaks, file:บรรทัด, likelihood, severity, how to check), what was checked safe, and the cheapest test or repro to run before merge.
