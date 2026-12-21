# UI ต้องเหมือนเดิมเป๊ะ (visual parity)

**We own pixel-level sameness. The baseline is the spec; never touch it.** Sameness is checked by image diff, not by eye.

Use for: migrating a UI library or design system, large CSS refactors, rewriting a component that must look the same, making two implementations match. If the look is meant to change, use the feature playbook with `plugin-kill-generic-ui` instead.

## ขั้น

1. **Make the baseline before touching anything:** a harness screenshotting current components in every state (normal, hover, focus, disabled, error, empty, long data, mobile). To match two implementations, capture the target too. Use the project's visual regression tool; if none, Playwright `toHaveScreenshot`. No baseline = can't claim sameness. This is the first gate, not follow-up work.
2. **Declare the prohibitions and hold them throughout:** don't edit the harness, don't edit the baseline, don't restructure a component to make the diff pass (including raising the threshold). If the baseline looks wrong, stop and ask the user; never fix it yourself.
3. **Migrate one component at a time.** Shared primitives (buttons, typography, tokens) go first as a phase that must finish first. Parallel work only when the user says so: one agent per component, separate worktrees.
4. **Check each component by image diff** on the real surface. Non-zero diff = fail. Trace why pixels differ (font antialiasing, line-height, spacing, color). Iterate until diff is zero, under SKILL.md's 2-failed-fixes rule.
5. Do `playbooks/delivery.md` per component or per safe batch.

**รายงาน:** components migrated, each one's diff result, harness and baseline locations, and what remains.

---

Adapted from pstack's "Visual parity" playbook (cursor/plugins).
