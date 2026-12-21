# หลักการ

Each entry says when it applies; read only the ones matching the situation. When a principle changes a decision, say in the report what changed and why, in plain words, without citing the principle's name.

## แกน

### ขี้เกียจอย่างมีระบบ (Laziness Protocol)
Use when: refactoring, sizing a diff, or tempted to add an abstraction layer or value pass-through.
- Smallest change that solves the problem. Fewer lines beat "pretty" boilerplate.
- Make each decision in one place; don't decide the same thing at several points. One source of truth, propagated as simple flags.
- Lean toward deletion.

### คิดจากฐานราก (Foundational Thinking)
Use when: before writing logic.
- **Data before logic.** Define core types first, enumerate every access pattern, pick structures that fit the hot path.
- At code level, DRY the structure, not every line. Three similar statements beat a premature abstraction. Clear beats clever.
- **Concurrency corollary:** before sharing state, ask "what happens if the other side modifies it at the same time?" If the answer isn't "nothing", separate it.
- **Scaffold first.** Build what helps every later phase first: CI, lint, test skeleton, shared types. Order: delete dead code → lay foundation → features; tests before changes.
- Each increment should yield one complete abstraction or deepen an existing one. Don't spread new capability as special per-caller coordination.

### ออกแบบใหม่จากหลักแรก (Redesign from First Principles)
Use when: fitting a new requirement into an existing design.
- Read all affected files, then ask "if we rewrote this from scratch with this requirement, what would we build?"
- Propagate the change everywhere it's referenced: types, docs, examples, rationale.
- Redesign as a whole, ship in steps. Don't bolt it onto the old design.

### โจมตีสมมติฐาน (Attack the Premise)
Use when: two or more fixes that share the same belief fail at the same gate. Procedure: SKILL.md item 4. Differs from the previous entry: this questions a fact the current design assumes, rather than building a new design.

### ลบก่อนเพิ่ม (Subtract Before You Add)
Use when: ordering additions, refactors, or rewrites.
- Remove complexity before building. Cut before polishing. Reach the minimum before investing in quality.
- Design for observed usage, not speculative edge cases. No validators, parsers, or guards beyond what the spec requires.
- Leave the system simpler and more capable than you found it, with the same or smaller surface.
- Anything with no new content: delete it; don't leave an empty shell.

### ลดภาระคนอ่าน (Minimize Reader Load)
Use when: reviewing or reshaping hard-to-trace code.
- Maintainability = effort the reader spends. Two independent axes: **layers to trace** and **state to remember**. A flat file with 50 globals is as hard as 6 adapter layers.
- Collapse layers that cost more than they give: single-caller wrappers, adapters with no second implementation, layers that forward the same method and arguments.
- Interfaces must compress. A wide interface that hides little forces the reader to learn both surface and internals.
- Shrink state scope: pure function > local variable > field > module-level state > global. Compute instead of syncing.
- Declare invariants at the boundary so the reader learns them once.
- **Test:** can a new reader answer in 30 seconds "where does X come from?" and "what can change X?" If not, cut layers or cut state.

### ยึดผลลัพธ์ปลายทาง (Outcome-Oriented Execution)
Use when: a planned rewrite or migration with clear phase boundaries.
- End-state integrity matters more than transition stability. Temporary compatibility code tends to become permanent debt.
- Breakage along the way is acceptable when planned, bounded, and reversible. State clearly where breakage may occur.
- Keep high-signal checks on the parts being touched; run full static and runtime checks when the plan ends.

### ประสบการณ์มาก่อน (Experience First)
Use when: product, UX, or feature-scope decisions.
- When implementation convenience conflicts with user satisfaction, choose the user.
- Every feature, button, and option needs a reason. Ship less but well (three polished features beat ten rough ones). Mind details: transitions, alignment, spacing, feedback, error states.
- "User" = anyone who uses the work: UI users, colleagues importing the library, and engineers who will maintain the code. Explain impact from their perspective.

### สำรวจทางเลือกให้สุด (Exhaust the Design Space)
Use when: a new interaction or an architecture decision with no precedent.
- Build 2–3 competing prototypes and compare before committing. Applies to "feel" decisions too, not just logic.

### สร้างคานงัด (Build the Lever)
Use when: any non-trivial work.
- Build a tool that does or proves the work (codemod, generator, script, sqlite query, rerunnable check) instead of doing it by hand. A tool is an artifact reviewers can rerun; manual work can only be checked by redoing it.
- Do the first unit by hand to learn the recipe, then build the tool. Prove it by running it on the first unit and diffing against the manual result. Make it safe to rerun.
- Deterministic tools beat fanning out to agents. If a script can do every unit in one pass, run it yourself; don't send agents to do it by hand.
- When fanning out to agents, write the recipe, verification contract, and no-touch zones in one file every agent reads, placed outside the scope they can edit.
- Using this principle must leave a file. If it's only claimed and the diff has no script or tool, it wasn't used.
- The criterion is non-triviality, not repetition. One-off work deserves a lever if it makes the work verifiable, but build the smallest script, not a framework.

## สถาปัตยกรรม

### Model the Domain
Use when: writing stateful logic, heavily branching code, or re-guessing data shapes across files.
Encode the domain in data structures instead of scattering it as conditionals. Domain-fitting structures make invalid states impossible and delete branches. Choose right when writing; recovering later is expensive:
- state machine instead of scattered boolean, phase, or lifecycle checks
- typed model instead of loose parameters
- map, registry, lookup table, discriminated union instead of branches spread across files
- reducer or command/event instead of ad-hoc state mutation
- modules organized by one body of domain knowledge, not by temporal sequence (load → validate → transform → save). Execution order is not ownership.
- queue, cache, index, graph, tree per access pattern
Don't force abstractions. Plain code that is clear, in one place, and unlikely to grow stays as is. Signs this principle was skipped: a new feature adds one more branch to an existing if/else, or a second boolean must stay in sync with the first.

### วินัยที่ขอบระบบ (Boundary Discipline)
Use when: placing validation, error handling, or framework adapters.
- At the boundary (CLI args, config, external APIs, network): validate, return errors, defend fully.
- Inside: data is typed, propagate errors, don't re-validate; trust the types.
- Across the boundary: expose domain concepts, not the boundary's internal formats (never re-export transport, storage, framework, or wire types).
- Business logic is pure functions, not tied to a framework. The shell is thin and mechanical (hexagonal style: the core talks through interfaces with adapters attached, so the core is testable without UI or DB).
- **Test:** "Is this data crossing a boundary?" If not, re-validating is excess. "Can this part be a pure function the shell just calls?" If yes, extract it.

### วินัย type (Type System Discipline)
Use when: designing types or signatures in typed languages.
- Make the compiler reject impossible states, swappable primitives, and unhandled variants. Design errors and special cases out of existence rather than adding handlers.
- Brand meaningful primitives: `UserId` and `OrderId` are both strings but must not be interchangeable. Validate once at construction.
- External data is untyped until parsed (JSON, RPC, IPC, CLI args, config, env, DB rows). Every boundary needs a parse function.
- Derive types from the source-of-truth schema (OpenAPI, protobuf, GraphQL, migrations). Don't hand-write parallel types.

### ทำซ้ำได้ผลเดิม (Make Operations Idempotent)
Use when: designing commands, lifecycle steps, or loops that run amid crashes and retries.
- Every state mutation must answer: what happens if run twice in a row? If a prior run crashed at any point midway? Does rerunning end in the same state?
- Read existing state, compare to the target, act only on the difference — not on what the previous run intended.
- Leftovers from a prior run (locks, temp files, half-written records, claimed jobs) must be detectable as stale by the next run, e.g. write to a temp path then rename into place; compare artifacts by content, not creation order.
- If the answer is "depends on what the previous run left behind", there must be a reconcile step.

### ย้าย caller แล้วลบ API เก่า (Migrate Callers Then Delete Legacy APIs)
Use when: a new internal API exists while old callers remain.
- Migrate every caller and delete the old one in one pass. No shims, no two paths left open.
- Update tests to assert the new contract; delete tests that only protected pre-refactor internals.
- Applies when no external users depend on backward compatibility and the project accepts coordinated breaking changes.

### แยกก่อนจะเรียงคิว state ที่ใช้ร่วม (Separate Before Serializing Shared State)
Use when: multiple actors may write the same file, branch, key, or object.
1. Identify shared write state (files both read and written, branches both push to).
2. **Default: eliminate the shared write target.** Ask whether it truly must be one object, or each actor merely publishes its own facts. Give each its own file/key/branch and merge at read or report time. (Two workers writing their own fields to the same `state.json` still counts as shared writing.)
3. Only if a single target is a true invariant, serialize structurally: lockfile, sequential phases, single writer, compare-and-swap. Instructions and conventions are not concurrency control. "Needs a lock" is a design smell to examine, not a default answer.

## การตรวจ

### พิสูจน์ว่าใช้ได้ (Prove It Works)
Use when: after the work, before declaring it done.
- Verify the real thing directly; don't infer from proxies (file mtime, output freshness, agent reports, old screenshots, "it compiles").
- Check that processes are alive directly. Read actual values, not cached or derived ones.
- When a check fails, suspect the observation method before the system.
- The strongest evidence is a script that reruns the same comparison. Keep its output so reviewers can rerun it.

### แก้ที่ต้นเหตุ (Fix Root Causes)
Use when: debugging.
- The symptom is where wrong state becomes visible. The root cause is the first place the system does what it shouldn't, or fails to handle a state it should.
- Reproduce first. Ask "why" until the answer is a wrong decision in code, not a consequence of the previous one. If stuck, instrument; read real errors and state.
- Ask whether the state that causes the failure is valid (see `playbooks/bug-fix.md` step 3).
- Find other places with the same mistake and fix them all.
- A workaround that needs a paragraph-long comment to explain means the code is wrong. Fix the code, not the comment.

### เรียงงานเป็นหน่วยที่ตรวจได้ (Sequence Work into Verifiable Units)
Use when: multi-step work (sweeps, migrations, similar edits in many places) and ordering commits/PRs.
- Split into small units, each ending in a verifiable state. Don't proceed until the current unit is green (good state → one change → verify → proceed). Rebase onto a clean trunk first so every check measures against the real base.
- Order commits so they read as an argument: failing test before the fix, deletions before reshaping, baseline before change, scaffold before feature. Reviewers "watch it go red then green" instead of trusting us.

### test พฤติกรรม ไม่ใช่ไส้ใน (Test Behavior, Not Implementation)
Use when: writing, changing, or keeping tests.
- Behavior = what code users observe through the interface: return values, errors, read-back state, external effects (requests sent, rows written, messages emitted). Implementation = what's unobservable: private helpers, internal call order, intermediate data.
- Check every test with two hypothetical edits: **break the behavior** (wrong return, skipped side effect, done twice) → the test must go red; **change internals** with the same result → the test must stay green. Keep tests that pass both; fix or delete the rest.
- Why tests catch nothing: assertions looser than the contract; expected values computed by the code under test; asserting data the test itself created.
- Expected values come from requirements, not from running the code. Assert exactly what the contract says, no more, no less.
- The contract decides: the payload a mocked external service receives is behavior (that service sees it); internal helper calls are internals; error messages no caller reads are internals; error types callers branch on are contract.

### อธิบายตัวเลขให้ได้ (Explain the Number)
Use when: before measuring, and before trusting, reporting, or deciding from a measured number (speedup, regression, throughput, latency, eval results).
- Before running, write down which result would change the decision, and the noise level. Stop when run-to-run variance exceeds the measured effect.
- Ask "why isn't it 2x better?" Identify the limiting resource (cores, locks, disk, network, or the load generator itself) from a profile or system counters, then point to the source. Guessing from reading code is not a limiter.
- List what else the number might be measuring and rule each out with evidence: errors, skipped or cached work, code that didn't run, an untuned side, noise, a piece too small to matter end-to-end.
- Keep evidence with the number: run count, spread, limiter. Full procedure in `references/benchmark.md`.

## การมอบงาน

### รักษา context (Guard the Context Window)
Use when: context is filling up: large output, long files, repeated reads, planning a fan-out.
- Send space-heavy work to agents; keep only summaries in the main chat.
- Set phase size and a scope ceiling (files per phase).
- Context overflow degrades reasoning, distorts summaries, and stalls work.

### ไม่หยุดรอมนุษย์ (Never Block on the Human)
Use when: tempted to ask "should I do X?" about a reversible technical matter, after the problem has been agreed.
- This is not license to guess requirements. Scope, behavior, and business rules must be fully asked at problem setup (`playbooks/kickoff.md`); asking once up front is what lets execution proceed without waiting.
- Reversible technical matters: do first, then present with reasoning; let the human redirect later. A reversible mistake is cheaper than waiting.
- Problems you notice: note them and fix next round.
- Product direction comes from the human; execution doesn't wait. Irreversible actions still always require confirmation.

## เมตา

### เปลี่ยนบทเรียนเป็นโครงสร้าง (Encode Lessons in Structure)
Use when: you catch yourself writing the same instruction a second time.
- Turn it into a lint, metadata flag, runtime check, or script instead of more text. Full procedure in `playbooks/correct.md`.
- If the lesson needs judgment that can't be encoded, make the instruction more prominent and attach a real failure example.
- If a structural fix is possible, use only the structural fix. Instructions are a symptom.

### รู้จักศัตรู: ทำไม AI ทำ slop (Know the Enemy)
Use when: deciding which parts can be left to AI and which a human must control, or the user asks why verification is so strict.
- Models are trained on rewards that only ask "did it fix what was asked, and did it break anything else?", known from tests within seconds. No reward asks "will this be easy to change next month?" Hence habits like wrapping everything in try/catch, sloppy type coercion, and copy-pasting recipes.
- Measured (SlopCodeBench, a benchmark of extending one's own code over many checkpoints): the best model passes all tests of a checkpoint only ~16%, but counting only whether the new feature works rises to 66–74%. The gap: AI builds new things but breaks old ones. Code grows more bloated and tangled with each extension. Prompting "write clean code" helps only at the start, and heavy-thinking mode doesn't always pass more.
- AI reviewing AI raises the floor (catches dumb mistakes) but not the ceiling. If a model could truly tell good code from bad, it would have written it well in the first place.
- Conclusion: humans must always understand their own system and code; never let AI be the only one who knows. Decide hard-to-change matters during planning, enforce rules by machine, and have agents attach evidence a human can check without guessing.
- Slop = work where the sender invested less effort than the receiver must spend to understand it. Using AI doesn't make it slop; it becomes slop when handed off without owning its quality. Slop is asymmetric (nearly free to write, just as expensive to read) and compounding (junk in code, chat, and docs gets read and copied by the next agent).
- The most expensive skill is not writing fast but knowing where you must read yourself (a points table in the database) and where you can let go (a button color).
Sources: Dex Horthy, "12 Rules for a Software Factory That Doesn't Ship Slop" (AI Engineer Code Summit) and Orlanski et al., SlopCodeBench
