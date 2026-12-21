# สร้างสกิลตรวจของโปรเจกต์

"Prove it against the real thing" is impossible without a way to drive the real app. This playbook builds a per-project skill at `.claude/skills/verify-<app>/` that launches the app, uses features the way a user does, and collects evidence. Its reader is the next agent, who has never seen this app and reads it mid-task, not a human.

Use when: the project has no scripted way to prove UI/CLI/service behavior, or the user asks "ทำสกิลตรวจให้ repo นี้".

## ขั้น

1. **Interview the repo, not the user.** Answer from the codebase; ask the user only what cannot be observed:
   - **Surface:** what users touch: web, CLI/TUI, desktop, API, mobile, library. If several, pick the main one and note the others.
   - **Run:** how the app starts locally. Prefer the dev command the repo documents. Note port, env, seed data, auth.
   - **Drive:** how an agent controls it. Prefer an existing harness (Playwright/Cypress, expect script, curl-able endpoint); otherwise the generic recipe: browser/CDP for web, tmux/PTY for CLI, HTTP for services.
   - **Observe:** what evidence can be captured: screenshot, terminal transcript, response body, log, exit code, DB state.
   - **Isolate:** can two instances run side by side (port, data dir, profile)? If not, say so in the skill. Refusing to drive the instance the user is using beats breaking their session.
   If the checkout won't build or start, fix it or report it clearly first. A skill written on a broken base teaches wrong steps.
2. **Write `SKILL.md`** with frontmatter (`name: verify-<app>` and a `description` naming the app, the surface, and when to use it; without frontmatter the skill is not loaded) and these sections (keep the Thai section names). Everything comes from what was actually found; no placeholders left:
   - **เปิด:** the command that starts the app for verification, and how to tell it is ready. "Ready" means usable, not just a responding process (a DB health check can pass while an init script is still running). Must start from an empty data dir, including migration and seed, plus how to shut down.
   - **ตรวจสุขภาพ:** one read-only check answering "should this instance be driven?": process up, correct build, port is ours, auth works.
   - **ขับ:** recipes with real selectors or commands from this repo. Use stable handles (ARIA label, data attribute, prompt string, route), not coordinates or tab order.
   - **หลักฐาน:** what to capture and where. Standard: go through the real user path, not internal setters or test-only endpoints; capture both the action and the resulting state; check side effects (files written, rows added, messages sent) alongside what is visible; mock only where production already separates the external system. If using dry-run, observe what it actually skips; don't trust the name.
   - **เก็บกวาด:** shut down only the instances you started; never kill by process name. Cleanup removes instances and temp files, never evidence; evidence must remain where the skill specifies.
   - **ตัวช่วย:** any bundled script must run and have an example invocation in the skill.
3. **Build the feature map.** `features/README.md` is the index, plus one file per user-visible feature (start with the 3–5 most important, from routes, commands, menus, or docs). Each file answers from the user's view under the headings: ฟีเจอร์ย่อย, ไปถึงยังไง, ขับด้วย harness ยังไง, กับดัก. If seed data lacks a condition a journey needs, the journey reports ไม่ผ่าน and the reason goes in กับดัก. Never weaken a journey to make it pass.
4. **Prove the skill before delivering.** Follow the skill's own commands through one full run: เปิด → ตรวจสุขภาพ → drive one mapped feature → collect evidence → เก็บกวาด, then confirm the evidence still exists. Fix whatever breaks and run cleanup after every failure. A never-run skill is a draft, not a deliverable. If proved in a substitute environment (container instead of the real VM), list the steps the substitute performs that the real one doesn't; those steps are still unverified.
5. **Add a line to `CLAUDE.md`** saying real-app verification uses this skill, and propose maintenance: when the app changes, re-run every mapped feature and fix the skill to match reality. Can be a scheduled task if the user wants.

**Report:** chosen surface, skill path, mapped features, proof-run result (evidence path), and what remains unverified.
