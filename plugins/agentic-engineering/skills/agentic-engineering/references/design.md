# ร่างแบบก่อนเขียน

Sketch types, signatures, class shapes and module boundaries with empty bodies (`throw new Error("not implemented")`, `todo!()`, `raise NotImplementedError`) and pseudocode, then fill in code per the sketch.

Use when: the change crosses function or module boundaries, or jumping straight into code would lock in the wrong shape.

## A. ทำความเข้าใจระบบที่แตะ

Investigate every subsystem the new code touches (`playbooks/investigation.md`). Knowing file names isn't understanding. If the design changes ownership or layering, also dig up the "why" of the current shape (`git log`, PRs); old reasons become constraints, not guesses. Skip only for purely new work with no surrounding system.

## B. ร่าง

1. **Write the caller side first:** example code the caller will write, then derive types and signatures from it.
2. **Design it twice:** full level needs at least two sketches differing in overall shape, not small details within one shape, even if the first seems enough. The lead drafts both itself (agents drafting competing sketches only when the user orders it, per `references/parallel-and-review.md`).
3. **Screen every sketch against the red flags below.** Assume the next editor is an agent that sees only the open file, copies the nearest example, and takes the shortest path that compiles. Pick the sketch where a change that looks right from one file is right for the whole repo.
4. **Compare interface depth:** pick the sketch hiding more complexity behind a smaller, simpler surface. An interface that consolidates capability keeps call chains short instead of spreading across layers.
5. **Synthesize:** pick a base, then hand-integrate (not paste) good points from the other sketches so the result stays under one idea.

## C. ตกลง

Mid level: proceed with the synthesized sketch. Full level, or user asks ("ให้ดูก่อน"): show the sketch and wait for confirmation. The sketch may be committed first as a separate scaffold. If the user objects to the shape, treat it as input to step A and re-sketch before coding further. For pressure before building, send the sketch to an adversarial `reviewer`.

## D. เติมโค้ดตามร่าง

The sketch is a contract. Deviating from it is a signal to report, not friction to swallow silently. If a function needs a parameter the sketch didn't anticipate, ask whether the sketch is wrong, a requirement is missing, or the implementation overreaches.

## E. ทิ้งร่างเมื่อสถาปัตยกรรมผิด

If filling in code repeatedly creates friction the sketch can't absorb, discard the sketch; don't patch over a wrong design. The signal is a *pattern*, not a one-off:
- the same workaround shape appears in unrelated code
- several unrelated edge cases need special branches
- types need escape hatches (`any`, casts, optional fields that in practice always have values) to compile
- wanting to "add a lock" though the sketch says state isn't shared
- callers must know the abstraction's internal rules to use it
- the same kind of deviation from the sketch two or more times
Complexity in data isn't complexity in design; a few edge cases don't decide architecture. When discarding: investigate what was built → redesign as if the new constraints existed from day one → delete before adding; the new sketch must be smaller than the old before it grows → back to step B.

## ผลงาน

Caller-side example, new type/signature file (small work) or module map + types (large work), and a short rationale: sketches considered, base chosen and why, points taken from other sketches, what was dropped and why. Full level records it in `docs/decisions/`.

## Red flags

Known design smells: shallow module, information leakage (including re-exported transport or wire types), modules split by execution order, pass-through methods. These four hurt more when agents edit the code, since each sees only the open file:

- **Split ownership:** more than one module writes the same state or keeps its own copy, so rules diverge. One owner per piece of state.
- **Two ways to do one job:** agents copy whichever they see first. Keep one; migrate callers and delete the others in the same change.
- **Importable internals:** agents import them directly and they become the interface. Make that import break the build.
- **Hand-synced lists:** an agent seeing one copy edits one copy. Keep one and derive the rest, or fail the build when they disagree.
