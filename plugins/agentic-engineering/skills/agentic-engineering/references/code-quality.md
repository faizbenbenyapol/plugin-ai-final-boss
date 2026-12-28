# คุณภาพโค้ด: สะอาด อ่านง่าย มีประสิทธิภาพ ดูแลต่อได้

Read the first time you write code in a session; apply to every line you write, including `implementer` diffs.

Exception: throwaway code from `playbooks/prototype.md` and run-once-then-delete scripts skip sections 1, 3, 4 (still avoid the slow spots in section 2 if speed is what the prototype measures). Prototype code that will be kept must be rewritten per this file.

Ordinary clean-code knowledge is assumed. This file lists only what this user decided, or where AI habitually slips. **Target: shortest that is still instantly readable.** On conflict: **correct > readable and maintainable > fast**, except where speed is a requirement, decided by measured numbers.

## 1. สะอาดและกระชับ

- **Do only what is needed.** No "just in case" code; no wrapper or abstraction with a single implementation. Prefer the standard library and existing project code.
- **Don't exceed the request.** Don't add unasked: features or options, extra files (README, Dockerfile, CI config, `.env.example`), UI buttons/screens/endpoints, self-invented defaults or magic numbers, refactoring or reformatting of unrelated parts. To propose extras, write at the end of the answer, e.g. "ถ้าต้องการ เพิ่ม retry ให้ได้". Not counted as excess: tests proving this work, validation at external-input points, error handling that prevents data corruption.
- **Size signals:** a function over ~40 lines or nesting >3 levels. Units go in names (`timeoutMs`, `priceBaht`).
- **Duplicate logic this work touches:** merge when it is the same rule that must change together (price formula, permission condition). Similar-looking code that changes for different reasons stays separate.
- **Leftovers:** remove those this work created. Pre-existing ones outside the work: mention in the report, don't delete.

## 2. ประสิทธิภาพ

- **Fix without measuring** in lines this work writes or changes: queries or API calls inside a loop (N+1), nested lookups that a map solves, independent IO run one by one when the target can take it concurrently, unbounded reads of large data, missing index on a new search or join column.
- **Slow spots in untouched code:** propose in one report line with `file:บรรทัด`; don't fix.
- **Only after measuring:** cache, memoize, algorithm rewrite, micro-optimization, per `playbooks/performance.md` and `references/benchmark.md`. If it hurts readability, the report needs numbers and a comment must say why.

## 3. คอมเมนต์ภาษาไทย

**Team repo:** comment language and density follow the team (`playbooks/team-work.md` section 3). This section applies to personal repos or teams without rules.

Comments are in Thai; technical terms may be transliterated/kept in English. Goal: someone opening the file for the first time knows what each part does without reading every line.

**Required:**
1. **File header** (new files, or files lacking one), 1–3 lines: what it is responsible for, who calls it.
2. **Doc comment** (the language's format) for exported functions, methods and classes, or those with non-obvious logic. State only what name and type don't: what it does (result, not method) · inputs/outputs, units, nullable? · side effects (DB writes, requests, mutating inputs, every error thrown) · cautions for future editors. Not needed: getters/setters, one-line functions whose name says it all, inline callbacks. Short helpers whose name nearly says it all: one line.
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

- **Separate business logic from IO and UI** so it is testable without a DB or screen; each piece of state has a single owner.
- **Validate at the boundary** (user input, external API data); inside, trust the types.
- **Never swallow errors silently.** No hardcoded config, per-environment URLs or secrets.
- **New dependencies must be worth it.** If the standard library does it in ~10 lines, don't add a library.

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
