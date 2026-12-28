---
name: fixing-motion-performance
description: Audit and fix animation performance issues including layout thrashing, compositor properties, scroll-linked motion, and blur effects. Use when animations stutter, transitions jank, or reviewing CSS/JS animation performance.
---

# fixing-motion-performance

Rendering basics (composite, paint, layout) are assumed known. This file sets limits, thresholds and the spots that slip most.

**Never:**
- interleave layout reads and writes in one frame
- drive animation from `scrollTop`, `scrollY` or scroll events; use Scroll or View Timelines, or IntersectionObserver for visibility
- run a `requestAnimationFrame` loop with no stop condition, or keep animating off-screen
- animate layout continuously on a large surface
- mix two animation systems that both measure or mutate layout

**Slips most often:**
- animating inherited CSS variables, or variables that feed transform, opacity or position; scope them locally
- `will-change` applied broadly or left on at rest
- blur over 8px, continuous blur, or blur on a large surface; try opacity and translate first
- layout-like effects done with width or top instead of FLIP (measure once, then transform)
- view transitions on interaction-heavy UI or where the user may interrupt

**Limits:**
- Downgrade the technique before removing the motion.
- Stay in the existing stack. Don't migrate animation libraries or mix styles in one component unless asked.
- Paint or layout animation only on small, isolated elements. For any non-default choice, state the constraint that justifies it.

**Report per finding:** exact snippet, why it matters in one sentence, concrete fix. Measure before and after in the Performance panel when the claim is about speed.
