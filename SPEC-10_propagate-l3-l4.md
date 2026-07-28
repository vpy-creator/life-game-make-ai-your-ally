# SPEC-10 · Propagate — the fourteen remaining L3/L4 pages

**Model:** Sonnet 4.6 (escalate to Opus only if a page's mechanism diverges from both pilots — log the divergence first).
**Prerequisite:** SPEC-09 approved by Yên. `t1-l3-*` and `t1-l4-*` are now the reference implementations — open the matching-level pilot first for every page and mirror its patterns exactly.
**Files:** `t{2-8}-l3-*.html` and `t{2-8}-l4-*.html`, plus `PROGRESS.md` per session.

**Sessions (iron rule — four, level-pure, stop between each):**
- **Session A:** t2, t3, t4, t5 — L3
- **Session B:** t6, t7, t8 — L3
- **Session C:** t2, t3, t4, t5 — L4
- **Session D:** t6, t7, t8 — L4 + final sweep of this spec

Each session opens by reading PROGRESS.md and the matching pilot; closes by updating PROGRESS.md (Done / Next / Open questions + the session's hook table) and committing (`SPEC-10 Session X: [one line]`).

---

## Per page, in order

1. **Step 0 discipline (never skipped, even at page 14):** read the file; confirm its content locus, language mechanism, and section inventory against the pilot's recon. Session 4's lesson stands: mechanisms vary page to page — **at least four exist across the site**; island ids do not follow t-number order. Divergent mechanism → log it, adapt the transformation to *that page's* mechanism, never impose the pilot's markup verbatim over different machinery. Divergent beyond adaptation → skip the page, log why, continue the batch (a skipped page is a morning fix; a mangled page is a demo risk).
2. **Apply the frozen anatomy** exactly as the matching-level pilot: hook → name+promise → product block + steps → output-example slot → when-to-use → operational sections → accordions per the SPEC-09 §1 mapping → footer two-liner. Move and wrap; light-cut only per SPEC-09 §2.7. **Product/Instruction blocks byte-identical.** Missing example → `<!-- TODO-YEN: example needed -->`, empty slot.
3. **Benefit hook + three steps:** drafted natively in VI from the page's own content, per the register rules (felt situation, never a personal failing; concrete relief; durable-tool framing for L3, companion framing for L4; nautical-plain; no game jargon). Both languages `<!-- TODO-YEN: review -->`.
4. **CSS + copy handler:** append the pilot's `/* Phase-2 additions */` block; verify accordion CSS lands with accordion markup **in the same pass** (the Session-4/5 defect class — markup without CSS — must never recur). Colliding selectors get suffixed and logged.
5. **Footer landmark link:** island id read from **this page's own hero**, never assumed from t-number.
6. **QA:** full CLAUDE.md checklist + SPEC-09 Step-3 mechanism checks, per page, before the next file.

## Session close (all four)

- `git diff --stat` — only the session's named files + PROGRESS.md changed.
- PROGRESS.md: Done / Next / Open questions + the running hook table (page · VI · EN).

## Hand back after Session D

One summary for Yên: all 14 hooks in a single table (plus the 2 pilot hooks = the full 16-row L3/L4 review sheet), all TODO-YEN flags grouped by page, all skipped-or-adapted pages with reasons, and the three pages judged weakest against the anatomy. One question maximum.

---

## §Per-page algorithm as L2 fallback

If RUN-ORDER-TONIGHT session 1 finds that the existing SPEC-06 does **not** prescribe the coupled treatment for L2, apply steps 1–6 above to the eight `t{1-8}-l2-*.html` files in two sessions (t1–t4, t5–t8), with these substitutions: reference implementation = the completed **t2-l1** (nearest `.lv`/`.le` minified sibling); expected mechanism = `.lv`/`.le` spans, minified single-line files, edited by anchored whole-block replacement; three steps = the L1 chat-prompt variant; the 8 L2 "improve this GPT" footers survive unchanged (default from the open questions, now confirmed as the working rule). Everything else identical, including the hook table and TODO-YEN discipline.
