# SPEC-06 · The Trail — eight L2 pages, anatomy + cut in one pass

**Goal:** L2 pages receive everything L1 received, plus the budget cut, in one pass per file. This is done by **additive and in-place edits only, gated by `tools/verify-l2.pl`** — never by whole-`<section>` relocation. Read **The L2 protocol** in CLAUDE.md before starting; this spec is its page-level checklist.
**Files touched:** the eight `t{1-8}-l2-*.html`. Plus `PROGRESS.md`.
**Two families (confirm with `grep 'class="lv"'`):**
- **Family A — minified (`t1`–`t6-l2`):** `.lv`/`.le`, `body[data-lang]`, Instructions in `<pre id="prompt-vi/-en">`. Anchored string edits, never line numbers.
- **Family B — pretty-printed (`t7`, `t8-l2`):** `.vi`/`.en`, `html[data-lang]`, Instructions in `<pre id="inst-vi/-en">` (+ `frame-vi/-en`). Edit like an L1 pilot page.
**Sequence (supersedes any naive A/B split):** pilot `t1-l2` alone → verifier `[PASS]` → Yên browser-gate → freeze → propagate to `t2`–`t6-l2`; then `t7`/`t8-l2` as L1-style edits. Stop at the pilot gate and after each 4–6 page batch.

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
3. **Budgets:** ≤ 400 visible / ≤ 900 total per language. Cut per SPEC-04's method: compress the page's own sentences, log deletions. Remember the 28.07 telemetry: **light cut, not deep** — keep whole sentences; collapse into accordions rather than delete.
4. **CSS + copy script:** append the `/* Phase-2 additions */` block; if selector conflicts exist in a minified `<style>`, suffix (`-p2`) and log.
5. **QA — the gate is mechanical, then human.** Run `perl tools/verify-l2.pl <file>`; it must print `[PASS]` (this byte-verifies the Instructions block, span balance, closed accordions, tag balance). Only then browser-check both languages at 375px for design + leakage.

### The section→accordion map for the pilot (`t1-l2`, verified in source)

Its sections in DOM order are: hero → *what this assistant does* → *why an assistant, not a prompt* → *two ways up the Trail* (build paths) → *the blueprint* (Instructions `<pre>`) → *anatomy* → *design notes* → *the rudder* → *build your own*. The Instructions block already sits high, so **prompt-first needs no relocation** — only wrap the trailing run in place:

- **Hiểu sâu hơn** ← wrap *anatomy* + *design notes* (adjacent).
- **Bánh lái** ← wrap *the rudder*.
- **Biến nó thành của bạn** ← wrap *build your own*.
- Leading *what / why* pair: keep as a short light-cut visible intro **or** wrap in its own closed accordion *in place* — the one design call for Yên at the pilot gate (recommend: wrap in place). Never relocate to sit beside anatomy.

Each wrap = insert `<details class="deep"><summary><span class="lv">…</span><span class="le">…</span></summary>` before the section's `<h2>` and `</details>` after its `</section>`. Freeze this map after the pilot; apply the analogous trailing-run wrap to `t2`–`t6-l2`.

## Time-pressure triage (locked priority inside this spec)

If the day runs short, per page the order of survival is: **anatomy + friction + footer + collapse first, budget cut second.** A structurally correct page over budget presents honestly ("the shape is done; the trim continues"); a half-cut page with broken structure presents as chaos. Log any page left over budget.

## Session close + hand back after Session B

Per session: `git diff --stat` clean · PROGRESS.md updated with the counts table and friction-line table. After Session B: all eight friction lines in one table, all TODO-YEN flags grouped, budget status per page, one question maximum.
