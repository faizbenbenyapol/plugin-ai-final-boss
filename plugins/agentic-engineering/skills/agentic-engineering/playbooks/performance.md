# Performance

**We own the story of the numbers.** Every fix is tied to a measurement. Never read source in place of measuring.

Two kinds:
- **One-off fix:** a measurable slowness to find and fix against a baseline.
- **Hillclimb:** push one metric steadily to a target, one hypothesis at a time.

## แก้ครั้งเดียว

1. **Capture a baseline on the real surface** (trace, profile, timing of the flow the user waits on). Check the baseline and every later number with `references/benchmark.md`.
2. **Investigate to form a hypothesis.** Never claim a performance ceiling without running first. Try in order, cheapest first; stop once an early item hits the target:
   1. Don't do it (stopping work nobody uses beats making it cheaper)
   2. Do it, but not repeatedly (cache, memo)
   3. Do less
   4. Do it later (lazy, defer)
   5. Do it when the user isn't waiting (background, prefetch)
   6. Do it concurrently
   7. Make it cheaper (algorithm, data structure)
3. **Plan the fix from the trace.** If it crosses function boundaries, sketch the design first. Fix, review the diff, capture a post-fix trace. One thing at a time; verify before trying the next.
4. **Compare artifacts with tools** (load JSON into sqlite and query, diff), not by eye. "สรุปไม่ได้" or wrong surface is not a pass.
5. Put the numbers in the PR, then do `playbooks/delivery.md`.

**รายงาน:** baseline, post-fix number, delta, limiter (why not 2x better), artifact path.

## ไต่ตัวเลข (hillclimb)

Before starting, warn the user hillclimb uses a lot of quota and agree on a round cap. Core discipline: change one thing, measure once, keep or revert. Never stack untested changes. Never claim a win from reading code.

1. **Understand the workload before choosing the metric.** Investigate the goal, identify workload dimensions that move results (data size, state history, concurrency), and pick a case that reproduces the user's complaint. If nothing reproduces, fix reproduction first. Then define one metric, which direction is better, and a checkable stop condition with both a target and a minimum round count, e.g. "at least 50% better than baseline and at least 10 rounds tried" (guards against early lucky wins). When a hard limit can be computed (`references/benchmark.md` question 3), estimate the practical ceiling below it and set the target as a gap to that ceiling, e.g. "within 3% of practical".
2. **Build the measurement harness, prove it is sensitive enough, then freeze it.** Run differing workloads to show the target case exhibits the symptom and easy cases separate as expected. Check the harness with `references/benchmark.md`; make it print error count and actual work done. Once frozen, one command must yield the number (median of N runs). Record the baseline and the must-stay-green test set before changing anything.
3. **Open a decision log** (`references/decision-log.md`), one row per attempt, using the normal 6 columns: `phase` = attempt id (e.g. `h3`), `decision` = the change, `why` = hypothesis and mechanism, `evidence` = `ก่อน → หลัง (ส่วนต่าง), test เขียว/แดง, commit`, `result` = `เก็บ` or `ถอย`. Read the log before every attempt. Don't commit it to the repo.
4. **Every hypothesis names a mechanism**, e.g. "move X out of the boot path because it blocks first paint", not "try memoizing something". Profile first and attack the largest share of time, then re-profile inside it; within one spot, order by the 7-item list above. Unsure a gain is possible at all: try a throwaway hack to prove it, then discard the hack and write the clean version as its own attempt.
5. **Loop one hypothesis at a time.** Narrow-scope fix; measure before and after with the frozen harness; run the must-stay-green tests. Keep only if the number moves beyond noise and tests are green; otherwise revert fully. One commit per kept fix; stage only edited files (`git add <files>`, never `-A`). Log every attempt, kept or reverted. Parallel attempts only when the user says so, each in its own worktree.
6. **Push past the first plateau.** After several consecutive reverts, switch category, combine near-misses, reread source, or try something bolder. Correctness and simplicity outrank the number: revert wins that break behavior; keep simplifications with equal numbers.
7. **Stop when the condition is met** or remaining ideas aren't worth it. Never lower the condition to reach it. Never quit while cheap untried hypotheses remain. If truly stuck, say so; don't spin.
8. Do `playbooks/delivery.md`, ordering commits by win order.

**รายงาน:** metric and target, baseline → final with %, round count (kept/reverted), kept fixes one per line, decision-log path, and the best next idea if continuing.
