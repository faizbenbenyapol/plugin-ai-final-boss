# คุณภาพโค้ด: สะอาด อ่านง่าย มีประสิทธิภาพ ดูแลต่อได้

Read the first time you write code in a session; apply to every line you write, including `implementer` diffs.

Exception: throwaway code from `playbooks/prototype.md` and run-once-then-delete scripts skip sections 1, 3, 4 (still avoid the slow spots in section 2 if speed is what the prototype measures). Prototype code that will be kept must be rewritten per this file.

Good code: the next person (including the user in 6 months) understands it fast, can change it without breaking elsewhere, and it is fast enough without waste. **Target: shortest that is still instantly readable.** Long is not good; too short to need decoding is not good either. On conflict: **correct > readable and maintainable > fast**, except where speed is a requirement (hot path, large data), decided by real measured numbers.

## 1. สะอาดและกระชับ

- **Do only what is needed.** No "just in case" code; no wrapper or abstraction with a single implementation. Prefer the standard library and existing project code.
- **Don't exceed the request.** Don't add unasked: features or options, extra files (README, Dockerfile, CI config, `.env.example`), UI buttons/screens/endpoints, self-invented defaults or magic numbers, refactoring or reformatting of unrelated parts. To propose extras, write at the end of the answer, e.g. "ถ้าต้องการ เพิ่ม retry ให้ได้". Not counted as excess: tests proving this work, validation at external-input points, error handling that prevents data corruption.
- **One function, one job.** If describing it needs "and", consider splitting. Over ~40 lines or nesting >3 levels is a signal.
- **Early return instead of nested ifs.** Check failure cases and exit first; main path stays leftmost.
- **Meaningful names.** No abbreviations that need guessing. Booleans start with `is` `has` `can`. Put units in names (`timeoutMs`, `priceBaht`). No floating numbers; name them as constants (`MAX_RETRY = 3`).
- **Not too clever.** Nested one-liners or nested ternaries → split into named variables. Intermediate variable names are explanations that never go stale.
- **Duplicate logic this work touches:** merge into one place when it is the same rule that must change together (price formula, permission condition). Similar-looking code that changes for different reasons may stay separate; three duplicated lines read better than an abstraction guessing the future.
- **Remove leftovers this work created:** imports, variables, functions made unused by this change, commented-out code, debug logs. Pre-existing leftovers outside the work: mention in the report, don't delete.
- **Follow repo style.** Use existing formatter and lint. Don't reformat unrelated code (bloats diff, hard to review).

## 2. ประสิทธิภาพ

**Always do, no measuring needed** (doesn't hurt readability):
- Frequent lookups: use `Set` `Map` `dict` instead of scanning a list in a loop · nested loops searching each other → build a map once.
- No DB query or API call inside a loop (N+1); batch, `IN (...)` or join.
- No repeated work in loops: hoist constants; don't re-read files, recompile regex, or recreate connections.
- Independent IO runs concurrently (`Promise.all`, `asyncio.gather`) when the target can handle it.
- Large data: stream or paginate. Columns used for search or join need an index.
- Close resources: files, connections, listeners, timers, subscriptions · UI must not compute heavily or fire requests on every render or click.

Applies to new code and lines this work changes. Slow spots in untouched existing code (especially bug fixes, where the diff must be minimal): propose in one report line with `file:บรรทัด`.

**Only after measuring:** cache, memoize, algorithm rewrite, micro-optimization, per `playbooks/performance.md` and `references/benchmark.md`. If it hurts readability, the report needs numbers and a comment must say why.

## 3. คอมเมนต์ภาษาไทย

**Team repo:** comment language and density follow the team (`playbooks/team-work.md` section 3). This section applies to personal repos or teams without rules.

Comments are in Thai; technical terms may be transliterated/kept in English. Goal: someone opening the file for the first time knows what each part does without reading every line.

**Required:**
1. **File header** (new files, or files lacking one), 1–3 lines: what it is responsible for, who calls it.
2. **Doc comment** (the language's format) for exported functions, methods and classes, or those with non-obvious logic. State only what name and type don't: what it does (result, not method) · inputs/outputs, units, nullable? · side effects (DB writes, requests, mutating inputs, thrown errors) · cautions for future editors. Not needed: getters/setters, one-line functions whose name says it all, inline callbacks. Short helpers whose name nearly says it all: one line.
3. **Logic-block headers** in multi-block functions, one line per block, e.g. `// รวมสินค้าซ้ำในตะกร้าก่อนคิดส่วนลด`. Many headers → consider splitting into functions by header.
4. **Why**, when code can't say it: odd conditions, constants from requirements, library workarounds, non-obvious choices. Include source (issue, doc) if any.
5. **Input → output example** for regex, formulas, bit operations, or unfamiliar algorithms.

**Forbidden:** translating the name into Thai (`// ฟังก์ชันคำนวณยอดรวม` above `calcTotal`) · restating code (`i++ // เพิ่ม i`) · work history or talking to the user in code (`// เพิ่มตามที่ขอ` `// แก้บั๊กแล้ว` `// NEW` `// เดิมใช้ X`) — that belongs in commits and reports · comments that don't match code (changing code means fixing related comments in the same commit) · paragraph-long workaround explanations — a signal to fix the code.

**Editing existing files:** comment only functions this work touches, not the whole file, unless the user asks. Touched functions with English comments: replace with Thai; don't leave both languages.

**Stays English:** function, variable, class, file names; log and error messages; strings read by other systems; JSON keys; columns; endpoints — unless the repo or user specifies otherwise.

**Format:** Python docstring under `def`/`class` · JS/TS JSDoc with `@param` `@returns` `@throws` · Java/C#/PHP standard doc comment · Go `//` starting with the function name · Rust `///` · SQL/Shell `--` or `#` above the block.

```ts
// คำนวณยอดชำระของตะกร้า ใช้ทั้งหน้า checkout และ API สร้างคำสั่งซื้อ

/**
 * คิดยอดรวมสุทธิของตะกร้าหลังหักส่วนลด
 * @param items สินค้าในตะกร้า ว่างได้ (คืน 0)
 * @param coupon คูปองที่ตรวจแล้ว หรือ null ถ้าไม่ใช้
 * @returns ยอดสุทธิเป็นสตางค์ ไม่ติดลบ
 * @throws CouponExpiredError ถ้าคูปองหมดอายุระหว่างคิดเงิน
 */
export function calcTotalSatang(items: CartItem[], coupon: Coupon | null): number {
  // รวมสินค้าซ้ำก่อน เพราะส่วนลดขั้นบันไดคิดจากจำนวนต่อรายการ
  const merged = mergeDuplicates(items);
  ...
  // ใช้สตางค์ (จำนวนเต็ม) แทนบาททศนิยม กันปัดเศษเพี้ยนเมื่อบวกหลายรายการ
  return Math.max(0, subtotal - discount);
}
```

## 4. ดูแลต่อได้

- **Separate business logic from IO and UI.** Computation is testable without a DB or screen. Pure functions when possible; required state has a single owner.
- **Validate at the boundary.** User input and external API data are checked on entry; inside, trust the types.
- **Meaningful errors.** Handle, or propagate saying what happened to which data. Never swallow silently (empty `catch {}`).
- **No hardcoding** config, per-environment URLs, secrets · use types when the repo already uses TypeScript or type hints.
- **New dependencies must be worth it.** If the standard library does it in ~10 lines, don't add a library.
- **Test changed behavior** per `references/verification.md`.

## 5. เช็กก่อนส่ง

Re-read your entire diff and answer every item:
- [ ] Can anything more be cut without changing behavior (just-in-case code, leftovers, unused imports, debug logs)?
- [ ] Any loop doing queries/API calls, or nested lookups?
- [ ] New or changed functions (that qualify) have Thai comments stating what the name doesn't — not name translation or work history — and related existing comments still match the code.
- [ ] Every name is understandable without context.
- [ ] Every error path is handled; no empty catch.
- [ ] No "just make the test pass" habits: broad try/catch instead of fixing the root cause, casts or `any`/`as` forcing types, copy-pasting an existing formula instead of calling it.
- [ ] If this rule changes next month, how many places need editing? More than one → consolidate before sending.
- [ ] Repo lint and formatter pass.

Any item answered "no": fix before sending. Any item deliberately done differently: give the reason in the report.
