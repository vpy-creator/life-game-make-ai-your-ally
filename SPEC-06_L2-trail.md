# SPEC-06 · The Trail — eight L2 pages, anatomy + cut in one pass

**Goal:** L2 pages receive everything L1 received, plus the budget cut, in a single pass per file — because L2 files are minified single-liners edited by whole-`<section>` replacement, one pass is *cheaper* than two.
**Files touched:** the eight `t{1-8}-l2-*.html`. Plus `PROGRESS.md`.
**Batching:** two sessions. Session A = t1, t2, t3, t4. Session B = t5, t6, t7, t8 + final summary. Stop between.
**Class convention:** these files use `.lv`/`.le` — never `.vi`/`.en`. Minified: locate sections by anchor/id, never by line number. Both rules are in CLAUDE.md; they bite hardest here.

---

## Per page, in order

1. **Step 0:** read the file, map its sections by their anchors, confirm the `.lv`/`.le` toggle pattern, log a 5-line structural summary.
2. **Apply the L2 anatomy** (DESIGN-BRIEF §3):
   - Block 0 friction line (draft per the register rules; `TODO-YEN` flags).
   - Name + promise ≤ 30 words.
   - **Dựng trợ lý / Build the assistant** — two short paths (Custom GPT · Claude Project) ≤ 60 words, then the Instructions block with copy button. **Instructions block keeps full length, byte-identical.**
   - Tiny example ≤ 80 · When-to-use 3 bullets ≤ 45.
   - Collapsed: *Hiểu sâu hơn* (anatomy-of-an-assistant folds in) ≤ 250 · *Biến nó thành của bạn* ≤ 180 · *Bánh lái* ≤ 60.
   - Footer two-liner (map-back + letter).
   - The existing "improve this GPT" footers survive unchanged (DECISIONS default).
3. **Budgets:** ≤ 400 visible / ≤ 900 total per language. Cut per SPEC-04's method: compress the page's own sentences, log deletions.
4. **CSS + copy script:** append the `/* Phase-2 additions */` block; if selector conflicts exist in a minified `<style>`, suffix (`-p2`) and log.
5. **QA:** full CLAUDE.md checklist + Instructions block byte-verified + word counts.

## Time-pressure triage (locked priority inside this spec)

If the day runs short, per page the order of survival is: **anatomy + friction + footer + collapse first, budget cut second.** A structurally correct page over budget presents honestly ("the shape is done; the trim continues"); a half-cut page with broken structure presents as chaos. Log any page left over budget.

## Session close + hand back after Session B

Per session: `git diff --stat` clean · PROGRESS.md updated with the counts table and friction-line table. After Session B: all eight friction lines in one table, all TODO-YEN flags grouped, budget status per page, one question maximum.
