# SPEC-08 · Sweep & Ship — Gate C across all touched pages, then deploy

**Goal:** one systematic QA pass over every touched file, a fix-list executed in a single batch, then the deploy manifest.
**Files touched:** fixes only, on files already in scope (18 pages + showcase). Plus `PROGRESS.md`.
**Run last, after SPEC-04 → 07.**

---

## Step 1 — Automated sweep

For each of the 19 files (`index.html`, `t0-archipelago.html`, 8 × L1, 8 × L2, `phase2-showcase.html`), check and tabulate:

- Visible + total word count per language vs budget (script it: strip tags, split by language class, count).
- Prompt/Instructions block byte-identical to its pre-cut state (diff against git history).
- All `details` closed by default (`<details` without `open` attribute).
- Both footer lines present (tool pages) · First Landing intact (index).
- Friction line present and ≤ 12 words (tool pages).
- All `href`s relative; every `./…html` target exists in the folder.
- Language classes correct per file convention (`.vi/.en` on L1 + index + showcase, `.lv/.le` on L2) — flag any mixed usage.
- No stray `TODO-YEN` flags Yên has already cleared; list the ones still open.

## Step 2 — Manual spot-check (Claude Code, local server)

Serve locally. On three pages (index, one L1, one L2): toggle language twice · press Copy and verify clipboard + confirmation language · open/close every toggle · mark and unmark one landmark on t0.

## Step 3 — The fix batch

All findings become one fix-list in PROGRESS.md. Execute fixes in a single batch, one file touched once. Re-run the automated sweep on fixed files only.

## Step 4 — Deploy manifest

Write into PROGRESS.md the exact upload list for Yên's ritual (edit locally → upload same-name on GitHub web → Vercel auto-redeploys): every changed filename, alphabetized, with a checkbox. Include `phase2-showcase.html` as a *new* upload. `TALKING-POINTS.md`, `_before/`, and all SPEC/process files stay out of the upload list.

## Step 5 — Hand back

The sweep table (19 rows × checks) · the fix-list with each item marked done · the upload manifest · the still-open TODO-YEN list (should be zero; any survivor is Yên's final call before upload). Zero questions — this spec ends in a shippable state or a named blocker.

## After Yên uploads

Yên verifies live on her phone: index (First Landing + copy) · one L1 · one L2 · t0 marking · one test letter through the form. Then PROGRESS.md gets its final Session entry: **Shipped, 28.07, ready for 29.07.**
