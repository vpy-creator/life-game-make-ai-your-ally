> ⚠ **REVISED 28.07.2026 — LIGHT CUT, not deep cut.** Source: PROGRESS.md `### 28.07.2026 · Beginner test` + DECISIONS.md change-requests (28.07).
> Yên tested a live L1 and judged the deep cut risky. This spec now runs as a **light cut**:
> - Keep **complete sentences** and **double-word adjectives** — the readability beginners rely on.
> - Trim only **unnecessary expression** (filler, restatement, throat-clearing) with **direct-framing** discipline.
> - Word budgets (`≤ 300 / ≤ 750`) are **soft targets**, no longer hard ceilings. Do not sacrifice a clear sentence to hit a number.
> - **Block 0 (friction line)** becomes a **1–2 sentence benefit hook**, budget-exempt — name the felt situation, then the concrete relief. See Step 0.
> Everything below stands, read through this lens.

# SPEC-04 · L1 Deep Cut — all eight L1 pages to budget

**Goal:** the anatomy is in place (SPEC-01/02); the words are still long. This spec cuts every L1 page to budget: **≤ 300 visible / ≤ 750 total per language.** This is the first *rewriting* spec — CLAUDE.md's rewrite register applies to every sentence.
**Files touched:** the eight `t{1-8}-l1-*.html`. Plus `PROGRESS.md`.
**Batching:** two sessions. Session A = t1, t2, t3, t4. Session B = t5, t6, t7, t8. Stop between.

---

## Step 0 — The propagated fix

Read PROGRESS.md → `### 28.07 · Beginner test`. Apply THE ONE PROPAGATED FIX to all pages touched so far (8 × L1 + index.html) before any cutting. If the entry is absent, stop and ask Yên.

## Per page, in order

1. **Count first.** Word-count the visible layer and total per language; log the numbers.
2. **Cut the visible layer to budget** (blocks 0–4):
   - Friction line, promise, three steps, tiny example, three bullets — trim each to its brief budget (12 / 30 / 60 / 80 / 45 words).
   - Cutting means compressing the page's *own* sentences: keep its images and phrases, remove scaffolding, merge duplicates. New sentences only where compression is impossible — flagged `TODO-YEN`.
   - The one light line per page survives the cut if it exists and passes the 30-HR-professionals test; otherwise it goes.
3. **Cut the collapsed layer:**
   - *Hiểu sâu hơn* ≤ 250 · *Biến nó thành của bạn* ≤ 180 · *Bánh lái* ≤ 60 (per language).
   - Halving strategy: keep the one insight per paragraph, drop restatements, examples beyond the first, and throat-clearing. The `TODO-YEN: homeless content` flags from SPEC-01/02: fold the content in if it earns its words, delete it if it repeats, and log what was deleted in PROGRESS.md (title + one line) so nothing vanishes silently.
4. **Prompt untouched.** Verify byte-identical after the cut (quote first + last line in the log).
5. **QA:** full CLAUDE.md checklist + both word counts within budget + 90-second read-aloud estimate.

## Session close (both sessions)

- `git diff --stat` — only the session's named files changed.
- PROGRESS.md: per-page table — words before → after (visible + total, per language) · deleted-content log · new TODO-YEN flags.

## Hand back after Session B

One table: eight pages × (visible VI / visible EN / total VI / total EN, all vs budget). All TODO-YEN flags grouped. The single page you judge weakest — candidate for a second pass if time allows. One question maximum.
