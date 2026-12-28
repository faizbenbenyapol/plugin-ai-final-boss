---
name: fixing-accessibility
description: Audit and fix HTML accessibility issues including ARIA labels, keyboard navigation, focus management, color contrast, and form errors. Use when adding interactive controls, forms, dialogs, or reviewing WCAG compliance.
---

# fixing-accessibility

Check against WCAG 2.2 AA. The standard itself is assumed known; this file sets order, limits and the spots that slip most.

**Order:** accessible names → keyboard access → focus and dialogs → semantics → form errors → announcements → contrast → media and motion.

**Slips most often:**
- icon-only buttons without `aria-label`, decorative icons without `aria-hidden`
- dialogs that don't trap focus, set initial focus, close on Escape, or return focus to the trigger
- errors shown but not linked with `aria-describedby` and `aria-invalid`
- a toast as the only carrier of critical information
- a disabled submit that doesn't say why
- `outline: none` with no visible replacement; hover-only interactions with no keyboard equivalent

**Limits:**
- Smallest targeted fix. Don't refactor unrelated code or migrate UI libraries unless asked.
- Native element first; don't add ARIA where native semantics already work. For menu, dialog and combobox, use an established accessible primitive.

**Report per finding:** exact line or snippet, why it matters in one sentence, concrete code fix. Verify by walking the main flow with the keyboard only, not by reading code.
