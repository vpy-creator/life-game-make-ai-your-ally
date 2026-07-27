# SPEC-02 · Propagate — the remaining seven L1 pages

**Prerequisite:** SPEC-01 approved by Yên. The pilot page (`t1-l1-two-minute-triage.html`) is now the reference implementation — open it first and mirror its patterns exactly.
**Files touched:** the seven files matching `t{2-8}-l1-*.html`. Plus `PROGRESS.md`.
**Batching (iron rule):** two sessions. Session A = t2, t3, t4, t5. Session B = t6, t7, t8 + final sweep. Each session opens by reading PROGRESS.md and closes by updating it. Stop between sessions.

---

## Per page, in order

1. **Step 0 discipline from SPEC-01:** read the file, map its sections, confirm its language-toggle pattern matches the pilot's. Divergent pattern → log it, adapt to *that page's* pattern, never impose the pilot's markup verbatim over a different mechanism.
2. **Apply the frozen anatomy** (blocks 0–7 + footer) exactly as in SPEC-01: move, wrap, never rewrite. Prompt text byte-identical. Missing example or use-cases → `TODO-YEN` flag, empty slot.
3. **Friction line:** draft it yourself from the page's own content — the specific everyday problem this tool clears, ≤ 12 words per language, concrete and adult. Register rules:
   - Name a felt situation, never a personal failing. Pattern: *[the situation that blocks]*, e.g. *ba việc cùng khẩn, không việc nào rõ / three urgent things, none of them clear*.
   - Vietnamese first, drafted natively — never translated word-for-word from English. Keep the site's established nautical-plain register; no game jargon, no villain personification.
   - Every drafted line gets `<!-- TODO-YEN: review VI -->` and `<!-- TODO-YEN: review EN -->`.
4. **CSS + script:** append the same `/* Phase-2 additions */` block and copy script as the pilot. If a page's `<style>` already contains a conflicting selector name, suffix yours (`.prompt-box-p2`) and note it in PROGRESS.md.
5. **QA:** full CLAUDE.md checklist per page before moving to the next file.

## Session close (both sessions)

- `git diff --stat` — only the session's named files changed.
- PROGRESS.md: Done / Next / Open questions, plus the complete table of drafted friction lines (page · VI · EN) for Yên's review in one place.

## Hand back after Session B

A single summary for Yên: all eight friction lines in one table, all TODO-YEN flags grouped by page, and the three pages you judge weakest against the anatomy (candidates for the Day-2 deep cut). One question maximum.
