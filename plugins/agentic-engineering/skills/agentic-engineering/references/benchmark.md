# Checklist ก่อนเชื่อตัวเลข performance

Use when you have self-measured performance numbers: PR before/after, a regression claim, a hillclimb harness, choosing a library or config. Answer every item with evidence from running, not guesses from code.

If the user wants only a rough number: one run is enough, but still check items 4 and 7 and say it was one run. Choosing between options is not a rough number.

## ก่อนรัน

- Write the sentence you'll report first, e.g. "export เร็วขึ้น 30% ที่ p50 บนข้อมูล 60k แถว". The questions below test that sentence.
- Read the measuring script; note what it times, counts, and ignores.
- Check machine load (`uptime`) and core count (`nproc`). If busy, find what's running; if it can't be stopped, interleave both sides so they see equal noise, and say so in the report.

## 7 คำถาม

1. **Why isn't it 2x better?** Identify the limiter. Profile in runs you don't report (profilers slow things down). Use per-process CPU, runtime profilers (`node --cpu-prof`, `py-spy`, `perf`), I/O wait, syscall counts, then point to source. Check the load generator too; if it saturates first, you're measuring the load generator. If a change doesn't move the number, the limiter is the explanation; find it before claiming the change is useless.
2. **Is it tuned?** Run every side as production does: release build, production flags and env, batching and transactions, connection pool, warm/cold cache as in production, same version and data. If one side uses defaults, you're comparing configs, not implementations. A configuration limiter (row-at-a-time commit, debug build, missing index) means that side is untuned; tune and re-measure before judging.
3. **Does it exceed a hard limit?** Do the math: bytes/sec vs disk/network bandwidth, ops/sec × cost per op vs core count, time saved vs time the changed part takes. Removing a part that takes 10% of time gives at most ~11% speedup. A result beyond the limit is measuring something else, e.g. cache, no-op, bug.
4. **Any errors?** Count failures and unsuccessful responses. Check output is correct, not merely present. Rejections tend to be fast; timeouts and retries slow. If the script doesn't count errors, add it.
5. **Reproducible?** At least 5 runs per side, interleaved (A B A B ...) so warmup, lazy init, cache, and drift favor neither side. Report median and range. A difference smaller than run-to-run variation is "ไม่ต่างอย่างวัดได้".
6. **Does it matter?** Measure the end-to-end path the user waits on, with real data size and concurrency, alongside micro results, then report the micro result as a fraction of the total. A helper taking 1% of a request can speed the request by at most 1%.
7. **Did the work actually happen?** Confirm the work ran during the timed window: request reached the server, rows were written, bytes were read, code used the result. Lazy code (un-iterated generators, un-awaited promises, results the JIT can discard) and timeouts produce numbers for work that never happened.

## รายงาน

- Lead with the verdict: เร็วขึ้น / ช้าลง / ไม่ต่างอย่างวัดได้ / สรุปไม่ได้
- Numbers with units, run count, range, and limiter, e.g. "p50 41 ms → 33 ms, median ของ 7 รอบต่อฝั่ง, ช่วงหลังแก้ 32–35 ms, ถูกจำกัดด้วย JSON parsing บน core เดียว"
- Verdict is "สรุปไม่ได้" when a difference is claimed but the limiter can't be identified, one side is untuned, or items 4 and 7 can't be checked; state the gap.
- PR gets one headline number; other details go in an artifact.
