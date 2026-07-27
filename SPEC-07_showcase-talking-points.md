# SPEC-07 · Showcase + Talking Points — the presentation deliverables

**Goal:** two artifacts for the 29.07 Sanofi presentation: a standalone before/after showcase page and a one-page talking-points document.
**Files created (new files — permitted by explicit spec):** `phase2-showcase.html` in the repo root · `TALKING-POINTS.md` (repo root, never deployed-linked).
**Files touched otherwise:** none. `git diff` shows only additions of these two files + PROGRESS.md.
**Prerequisite — the before-copies exist.** RUN-ORDER-2 step 0 saved pre-Phase-2 copies of `index.html` and `t1-l1-two-minute-triage.html` into `_before/`. Confirm they exist; if absent, stop — the live site may already be redeployed, and Yên must decide the source.

---

## `phase2-showcase.html`

A single self-contained page, powder-amber capsule (palette, Playfair/Candara, symbols — from CLAUDE.md), bilingual with the same `data-lang` toggle pattern as L1 pages (`.vi`/`.en`). **Linked from nowhere** — it exists only as a URL Yên opens during the presentation.

Structure, top to bottom:

1. **Eyebrow + title:** `○ TRƯỚC · SAU / BEFORE · AFTER` — *Hành trình Quần đảo, Giai đoạn 2*.
2. **The one-sentence story** (frozen copy): VI *"Các bạn nói trang khó cho người mới — chúng tôi đã lắng nghe. Đây là điều đã thay đổi."* / EN *"You told us it was hard for beginners — we listened. Here is what changed."*
3. **The centerpiece — first viewport, side by side.** Two phone-frame panels (pure CSS, ~375px wide each, stacking on mobile): left = the old `t1-l1` first screen, right = the new one. Build each by extracting the actual first-viewport content from `_before/t1-l1…` and the current file — real content, statically embedded, non-interactive. Caption: *Điều người mới thấy trong 5 giây đầu / What a beginner sees in the first 5 seconds.*
4. **Three numbers, large type, amber:**
   - Words a beginner must read before the prompt: **before → after** (count from the two files).
   - Visible words per page: **~[baseline] → ≤ 300** (baselines in PROGRESS.md).
   - Steps to a working result: **3** (chép → dán → trả lời).
5. **The path for the rest** — one short line: 18 pages reshaped now; the deeper trails (L3–L4) follow on the same frozen template.
6. Standard attribution footer.

Budget: this page obeys Harbor rules — ≤ 200 visible words per language beyond the embedded panels. QA: toggle clean, phone-clean at 375px, zero external links except `./index.html` ("see it live").

## `TALKING-POINTS.md`

One page, in the tone Yên presents in — plain, honest, confident. English (the presentation language), VI key-phrases in parentheses where she may want to speak them. Structure:

1. **The honest opening** (3 sentences): you told us it was hard for beginners; here is what we changed; here is the path for the rest.
2. **The one principle** (2 sentences): action before reading — the first thing a beginner does is get a result, and the teaching becomes the reward. Rooted in gameful-design research; **no clinical-efficacy claims** (locked: evidence caution).
3. **The three changes**, one line each: prompt first + copy button · teaching folded behind toggles, pages cut to ≤ 300 visible words · a 60-second First Landing at the door.
4. **The numbers** — same three as the showcase.
5. **What stays** (1 line): no scores, no streaks, no accounts — the map trusts you.
6. **The path** (1 line): L3–L4 on the same template, feedback via the letter form, one iteration after two weeks.
7. **Three likely questions + one-line answers:** privacy/data (static site, marking stays on the reader's device) · which AI does it need (any — the prompts are tool-agnostic) · time cost per tool (under five minutes to first result).

## Hand back

Both files + the three computed numbers, stated in one line each so Yên can verify them against the panels before rehearsing.
