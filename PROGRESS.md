# PROGRESS — Archipelago Phase 2

**Open every session by reading this file. Close every session by updating it.**

---

## Session log

### 28.07.2026 · Session 8 — git repo connected, first commit + tag (push deferred)

**Done**

- Repo had no local `.git`. Connected it to the existing GitHub repo (`github.com/vpy-creator/life-game-make-ai-your-ally`) as `origin`; local `main` now tracks `origin/main` (2 prior commits: "First voyage" + "Add files via upload").
- Confirmed the 9 touched HTML files (`index.html` + `t1`–`t8-l1`) are already byte-identical to `origin/main` — they were pushed to GitHub previously, outside this local working copy.
- Committed the project's paper trail, which had never been in the repo: `CLAUDE.md`, `DECISIONS.md`, `DESIGN-BRIEF.md`, `PROGRESS.md`, `SPEC-01` through `SPEC-08`. Commit `f1714fa`, message "Phase 2 structural layer complete (SPEC-01/02/03)". Tagged `phase2-structural`.
- Found `SPEC-04`–`SPEC-08` already present in the working directory (not yet executed — L1 word-budget cut, harbor/map cut, L2 trail, showcase deliverable, sweep-and-ship). Read only their headers so far, not their full content.
- Excluded a stray 0-byte `_writetest.tmp` from the commit.
- Set git identity locally (repo-only, not global) to match the existing GitHub author: `vpy-creator <vuphiyen2013@gmail.com>`.
- Created `_before/` (live-fetched snapshot, turned out identical to local — not a true pre-Phase-2 baseline) and `_snapshots/2026-07-28_structural/` (9 files, post-SPEC-01/02/03 state). Both added to `.gitignore`.
- **`main` and tag `phase2-structural` are local only — not pushed.** Yên: push later, once more files are improved (i.e., batch the push with more SPEC work rather than pushing this small paper-trail commit alone).

**Next**

- Whenever the push happens: `git push origin main --tags` (or push the tag separately: `git push origin phase2-structural`).
- Continue the coupled accordion+reorder rollout (8 L2 pages, then 16 L3/L4 pages) — see Session 6/7 Next.
- Two pending confirmations still open from Session 6 (the "Understand it" mapping for pages with no Anatomy section; review of drafted friction/step VI across t2–t8).
- SPEC-04 through SPEC-08 exist but are unread in full and unexecuted — read each before running.

**Open questions**

- None new.

---

### 2026-07-27 · Session 1 — Gate A

**Done**

- Read the Phase 1 retrospective; audited the live folder (38 files, powder-amber skeleton, `data-lang` toggle).
- Measured baseline word counts for all 18 in-scope pages.
- Locked four sprint decisions with Yên: scope 18 pages · tone warm + light touch + length discipline · beginner test on 28.07 morning · deliverable = live site + before/after page.
- Wrote `DESIGN-BRIEF.md`, `DECISIONS.md`, `PROGRESS.md`.
- Found: L1 pages use `.vi`/`.en` classes, L2 pages use `.lv`/`.le`. Resolved — keep per-file convention.
- Found: L2 files are minified to single lines. Rewrites must target `<section>` blocks by anchor, never by line number.

**Next**

1. Gate A sign-off from Yên.
2. Build 2 pilot pages: `index.html` (Harbor) + `t1-l1-two-minute-triage.html`.
3. Yên reviews pilots → template freezes.
4. Batch 1: 7 remaining L1 pages + `t0-archipelago.html` intro.
5. Batch 2: 8 L2 pages.
6. Automated Gate C QA across all 18.
7. Before/after showcase page + talking points.

**Open questions**

- ~~Harbor "first visit — start here" 3-step ribbon?~~ → Resolved 27.07, Session 2: the First Landing block replaces the ribbon — one element, both jobs.
- Micro-feedback: reuse the letter form as-is, or add a one-tap reaction? (Default: reuse as-is.)
- Sanofi-specific framing to neutralise before the Level-up launch? (Audit during the L3–L4 pass.)
- Do the 8 L2 "improve this GPT" footers survive unchanged? (Default: yes.)

### 2026-07-27 · Session 2 — Gameful layer merged

**Done**

- Merged the SuperBetter-derived mechanics (approved by Yên) into DESIGN-BRIEF and DECISIONS: block 0 friction line on all L1/L2 pages · First Landing block on Harbor (copy frozen in brief §3) · footer two-liner (map-back + letter) · VI vocabulary rule (nautical register only, no game jargon) · re-locked no-scores/no-streaks.
- Resolved the ribbon question: First Landing is the ribbon.
- Recorded the deferred list: small-tailwinds page, sailor name, share button, wake-line — all past 29.07, each only if one-sitting + zero-maintenance.

**Next**

- Unchanged from Session 1, with two additions to the pilot scope: `index.html` pilot now includes the First Landing block; `t1-l1` pilot now includes friction line + footer two-liner. Friction lines for the remaining 16 pages are drafted during batches and collected into one review table here for Yên.

**Open questions**

- None new. The friction-line register check (does it sound like the site, or like a translation?) is Yên's gate at every batch review.

### 27.07.2026 · Session 3 — SPEC-01 pilot reorder (`t1-l1-two-minute-triage.html`)

**Step 0 · Structural summary (before cutting)**

1. Language toggle = paired `.vi`/`.en` spans, driven by `html[data-lang]` CSS (`html[data-lang="vi"] .en{display:none}` etc.); switched by `setLang()` + persisted in localStorage. Unambiguous — no stop needed.
2. Copy prompts use the page's own `.promptbox` + `copyText(id,btn)` mechanism (bilingual `<pre id="{name}-vi/-en">`); it already confirms "✓ Đã sao chép / ✓ Copied" per current language.
3. Eight content sections in source order: HERO (title + one-line promise) → 1 When-to-use → 2 The prompt → 3 Anatomy → 4 Design notes → 5 Repair/rudder → 6 Variations → 7 Build-your-own.
4. The copy-paste prompt sits in section 2 (`#prompt-vi/#prompt-en`), 30 lines, monospace box. No example of the tool's *output* exists (the "Inbox Triage" block is an example *prompt*, not output).
5. Footer region = `.arch-mapback` + `.arch-letter-invite` (links `./t0-letter-from-the-archipelago.html`) + `.credit`. Back-to-map link target = `./t0-archipelago.html`.

**Done**

- Reordered `t1-l1-two-minute-triage.html` into the locked beginner-first anatomy (block 0 friction line → 1 name+promise → 2 try-it prompt → 3 output-example slot → 4 when-to-use → 5/6/7 collapsed `details.deep`). Surgical block moves only; no sentence rewritten.
- Added the approved friction line (VI 13 words / EN 10) into the hero above the tool name.
- Added the three "try it now" steps above the prompt (spec-supplied copy).
- Wrapped anatomy+design-notes (block 5), variations+build-your-own (block 6), and the rudder/repair (block 7, moved to the end) in closed-by-default `details.deep`.
- Added the Step-2 footer two-liner (map-back + letter) above the existing footer; letter → `./t0-letter-from-the-archipelago.html`, map → `./t0-archipelago.html`.
- Appended the canonical `/* Phase-2 additions */` CSS + the shared `.prompt-copy` handler (wired to `data-lang`), plus 2 page-local rules (`.try-steps`, `.used-note`).
- QA (headless, 375×812): no English in VI / no Vietnamese in EN (0 leaks each); all 3 `details.deep` closed by default; no horizontal overflow; copy button confirms per language ("✓ Đã sao chép" / "✓ Copied"); prompt text byte-identical.

**Next**

1. Yên inspects this page and approves the template (then SPEC-02).
2. Resolve the two open questions below before batching the remaining L1 pages.

**Open questions**

- **First-screenful QA is not met on this page.** The existing hero (long one-line promise + `4rem` top padding) ends at ~561px; the prompt section starts at 606px and the prompt *text* at ~834px — below an 812px fold, worse with real browser chrome. The locked block order forbids moving the prompt above the hero, and rules 1/4 forbid me rewriting the promise or hero CSS. Decide: (a) accept prompt one short scroll down, or (b) approve a hero compaction (shorter promise / reduced hero padding) as a separate change. **Did not silently fix.**
- **Prompt-box component.** Block 2 / Step 3 name the new `.prompt-box` + `.prompt-copy`. The page already has a working bilingual `.promptbox` + `copyText()` that confirms per language and stays mobile-safe. I kept the existing mechanism for the main prompt (rule 1/3/4) and left the shared `.prompt-copy` CSS+handler present but dormant. Confirm: keep as-is, or migrate the main prompt to `.prompt-box` (it would then render in Candara, not the current monospace, and differ from the 3 deep-section boxes)?
- **Block 3 (output example)** is an empty slot with `<!-- TODO-YEN: example needed -->` — no example of the tool's *output* exists on the page (the "Inbox Triage" block is an example *prompt*). A 3–4 line sample NOW/LATER/DROP result is needed.

### 28.07.2026 · Session 4 — friction-line rewording + landmark link (SPEC-02, batch 1)

**Done**

- Changed the friction-line VI prefix site-wide (VI only; EN stays "The friction here:"): `Ma sát này:` → `Bài tập này giúp xử lý hay giảm nhẹ điều gì:`. Updated in `DESIGN-BRIEF.md`, `DECISIONS.md`, `SPEC-01_pilot-reorder.md`, and `t1-l1-two-minute-triage.html` (the only page that had the line live). Confirmed zero remaining occurrences of the old string anywhere in the folder.
- Yên approved the t1-l1 pilot and authorized rolling the footer two-liner (with a working landmark link) out to other pages — informal SPEC-02, no separate written spec file.
- On `t1-l1-two-minute-triage.html`: fixed the existing footer two-liner so "đánh dấu cột mốc này / mark this landmark" is now a real link to `./t0-archipelago.html#island-tu-quang` (previously text-only).
- Added the same footer two-liner block (used-it + letter-invite line, both bilingual) to 4 more L1 pages, each verified individually for its own language mechanism (`.lv`/`.le` + `body[data-lang]`, distinct from t1-l1's `.vi`/`.en` + `html[data-lang]`) and its own island id (read from each page's own hero, not assumed from t-number order):
  - `t2-l1-warm-rewrite.html` → `#island-tuong-than`
  - `t3-l1-which-emotion-is-this.html` → `#island-cam-trieu`
  - `t4-l1-my-tarot-friend.html` → `#island-thuong-xuan`
  - `t5-l1-mirror-questions.html` → `#island-tu-chieu`
  CSS added as `/* Phase-2 additions */` at the end of each page's main `<style>` block (not the small component-local style tags near the footer).
- **Found: island IDs do NOT map sequentially to theme numbers.** Confirmed per-file from each page's own hero: t1→tu-quang, t2→tuong-than, t3→cam-trieu, t4→thuong-xuan, t5→tu-chieu, t6→can-nguyen, t7→hoc-uyen, t8→bien-thong. Do not assume order in future batches — always read the hero.
- **Found: at least 3 distinct language-toggle mechanisms exist across the 32 tool pages** — t1-l1: `.vi`/`.en` spans + `html[data-lang]`; t2–t5-l1 (and likely other `.lv`/`.le` pages): `.lv`/`.le` spans + `body[data-lang]`; t6-l1: block-level `[data-lang]` divs + `body.vi`/`body.en` classes; L3/L4 pages (checked t1-l3): JS content-object + `data-s` attributes, not span pairs at all. Confirm the mechanism per file before editing — never assume from level or theme.
- Stopped at 5 files touched (t1-l1 + 4 new) to respect the CLAUDE.md batch cap of 4–6 pages per session.

**Next**

1. Continue the landmark-link rollout: remaining L1 pages `t6-l1-walk-prompter.html` (different `[data-lang]` div mechanism — read fully before editing), `t7-l1-feynman-mirror.html` (→ `#island-hoc-uyen`), `t8-l1-constraint-shift-scanner.html` (→ `#island-bien-thong`).
2. Then the 8 L2 pages, then L3/L4 (16 pages, different mechanism — needs its own template pass, not a copy of the L1 pattern).
3. Confirm with Yên whether the L3/L4 pages get the same footer two-liner treatment, since their structure differs enough that "the same" may need a different implementation, not just a mechanical copy.

**Open questions**

- Word-budget question from Session 3 is still open (new VI friction-line prefix alone is 11 words, breaking the ≤12-word rule) — not addressed this session.
- Does the `#island-{id}` fragment link actually feel like "marking a landmark" to a reader, or should `t0-archipelago.html` eventually read the fragment on load and call its own `focusIsland(id)` JS for a real pan/zoom instead of a plain browser anchor-jump? Flagging as a possible future enhancement, not attempted here (would require touching `t0-archipelago.html`'s script, out of scope for a link-only ask).

### 28.07.2026 · Session 4 continued — accordion-collapse rule elevated + applied

**Done**

- Yên confirmed (from the live `t1-l1` pilot) that collapsing deep content into 3 closed accordions makes a page read shorter and less intimidating — exactly the intent behind the Gate-A-locked anatomy in `DESIGN-BRIEF.md` §3, blocks 5–7. Elevated this from "a component a spec can call for" to an always-apply default: added a new **"Page anatomy rule"** section to `CLAUDE.md`, right before the shared-components block. Logged the reaffirmation in `DECISIONS.md`.
- Applied the accordion restructuring — **not** the full SPEC-01 reorder (no new friction line, no try-it-now steps, no output-example slot) — to the same 4 pages already open this session, since I had fresh structural context on them and it kept the total distinct-files-touched-today at 5, not 9:
  - `t2-l1-warm-rewrite.html`, `t3-l1-which-emotion-is-this.html`, `t4-l1-my-tarot-friend.html`, `t5-l1-mirror-questions.html`
  - Each got exactly 3 closed-by-default `<details class="deep">`: **Hiểu sâu hơn** (Anatomy + Design notes, already adjacent, wrapped in place), **Biến nó thành của bạn** (Variations + divider + Build-your-own, already adjacent, wrapped in place), **Bánh lái** (the Rudder/repair section, which originally sat *between* Design notes and Variations — relocated by cut/paste, byte-identical, to the very end so it doesn't break up the Variations+Build-your-own pairing).
  - `t1-l1-two-minute-triage.html` already has this structure from SPEC-01 — not touched again.
  - Verified all 4 in-browser: 3 accordions each, correct summary labels, all closed on load, zero `.lv`/`.le` leakage in either language direction, landmark link from the earlier footer edit still intact.
- **Found:** all of these pages (t2–t5-l1) are minified to a handful of very long lines (not just L2 files, as `DESIGN-BRIEF.md` §7 warned — at least some L1 files too). Edits here were done as exact-substring surgical replacements, anchored on unique nearby text (e.g. a specific `onclick="copyActive(...)"` attribute), never by line number.
- Did **not** touch `t6-l1` (different `[data-lang]`-div mechanism), `t7-l1`, `t8-l1`, or any L2/L3/L4 page — stayed inside the same 5-file set opened earlier this session.

**Next**

1. Apply the same accordion-only pass (plus the landmark-link footer, if not already present) to `t6-l1-walk-prompter.html`, `t7-l1-feynman-mirror.html` (→ `#island-hoc-uyen`), `t8-l1-constraint-shift-scanner.html` (→ `#island-bien-thong`) — new batch, new session.
2. Then the 8 L2 pages (`.lv`/`.le`, likely similarly minified — check each before editing).
3. Then L3/L4 (16 pages) — different mechanism entirely (JS content-object + `data-s` attributes), needs its own template pass, not a copy of the L1/L2 pattern.
4. Re-confirm with Yên whether L3/L4 gets the identical 3-accordion labels/order, since "anatomy + design notes" may not map cleanly onto those pages' content types.

**Open questions** — RESOLVED 28.07 (see Session 5).

### 28.07.2026 · Session 5 — coupling locked + t2–t5-l1 finished to full standard

**Done**

- Yên's answer to the open question: **the accordion pass and the block 0–4 friction-line/reorder content always travel together, per page, going forward.** Locked in `CLAUDE.md` "Page anatomy rule" and `DECISIONS.md`.
- **Fixed a defect** from Session 4: the accordions added to t2–t5-l1 had NO `details.deep` CSS — they were rendering as unstyled native `<details>` (default triangle, no border), not the pilot's styled card. Root cause: the first accordion pass shipped markup without appending the CSS. Now every page carries the `details.deep` + `.friction-line` + `.try-steps` rules in its main `<style>`.
- Completed **t2-l1, t3-l1, t4-l1, t5-l1** to the full coupled standard (they previously had accordions only):
  - Added `details.deep`/`.friction-line`/`.try-steps` CSS.
  - Added block 0 friction line (drafted VI, `TODO-YEN`), using each page's `.lv`/`.le` mechanism.
  - Added block 2 three try-it-now steps (drafted VI from each page's existing intro, `TODO-YEN`).
  - Added block 3 empty output-example slot (`<!-- TODO-YEN: example needed -->`).
  - Moved block 4 when-to-use below the prompt (surgical cut + reinsert, byte-identical, verified).
  - Verified each in-browser: main order = Prompt → When-to-use → 3 styled accordions (amber `→` marker, bordered card, all closed by default); friction line + steps present; zero `.lv`/`.le` leakage either direction.
- These 4 pages now match the t1-l1 pilot's full anatomy (minus per-page copy polish, which is Yên's review — see TODO-YEN list below).

**TODO-YEN review list (new drafted VI this session — all flagged inline)**

Per page, a friction line + a three-step line, drafted by me VI-first, need Yên's register check:
- t2-l1: friction "…một tin nhắn cần gửi nhưng sợ đến tay người kia sai cách." · steps "chép → dán vào AI của bạn → điền ba ô rồi gửi"
- t3-l1: friction "…một cảm xúc mù mờ chưa chịu gọi thành tên." · steps "…tả cảm giác rồi gửi"
- t4-l1: friction "…một câu hỏi cứ xoay tròn mà chưa thấy bước kế tiếp." · steps "…viết câu hỏi rồi gửi"
- t5-l1: friction "…khoảng cách giữa nơi bạn nghĩ và nơi sự chú ý thật sự đổ về." · steps "…tả cách bạn nghĩ rồi gửi"
- All 4 also carry `<!-- TODO-YEN: example needed -->` (block 3) — a 3–4 line sample of the tool's real output, none existed.

**Next**

1. `t6-l1-walk-prompter.html` (different `[data-lang]`-div mechanism + `body.vi`/`body.en` — read fully, do NOT assume the `.lv`/`.le` recipe), `t7-l1-feynman-mirror.html` (→ `#island-hoc-uyen`), `t8-l1-constraint-shift-scanner.html` (→ `#island-bien-thong`) — each gets the FULL coupled treatment now (accordions + CSS + friction + reorder + landmark footer), not accordions-only.
2. 8 L2 pages (`.lv`/`.le`, minified — check each).
3. 16 L3/L4 pages (JS content-object + `data-s` — different mechanism, needs its own template pass; confirm with Yên whether the 3-accordion labels/order map onto their content).

**Open questions** — RESOLVED (see Session 6).

### 28.07.2026 · Session 6 — L1 tier complete (8/8)

**Done**

- Yên: "the accordion pass and friction-line/reorder always travel together" — applied as the default for this whole session, no more split passes.
- **t7-l1-feynman-mirror.html** — same template family as the t1-l1 pilot (`.vi`/`.en` + `html[data-lang]`). Full coupled treatment: friction line, try-it-now steps, output-example TODO, when-to-use moved below prompt, 3 styled accordions (Anatomy+DesignNotes / Variations+BuildYourOwn / Repair moved to end), footer landmark link → `#island-hoc-uyen`. Verified in-browser: correct order, styled, closed by default, zero leaks.
- **t6-l1-walk-prompter.html** and **t8-l1-constraint-shift-scanner.html** — a THIRD template family, distinct from both prior ones: whole-block-per-language (`<div data-lang="vi">…</div>` / `<div data-lang="en">…</div>`, each holding a full independent copy of the page content) rather than paired inline spans. Also structurally shorter — **neither page has an Anatomy, Design-notes, or Build-your-own section**, unlike every other L1 page so far.
  - **Judgment call (flagged for Yên, not silently decided):** since there's no Anatomy/Design-notes content to fill "Understand it," I mapped the existing "what good output looks like" checklist there instead (plus, for t8 only, the "four parts of the map" preview grid, since it's explanatory/orienting content rather than something to adapt). "Make it yours" = Variations (unchanged mapping). "The rudder" = the existing repair blockquote (unchanged mapping, moved to the end). This is a reasonable fit but not a literal application of DESIGN-BRIEF §3 blocks 5–7, which assume Anatomy+Design-notes exist. **Please confirm this mapping is acceptable, or tell me what should go in "Understand it" instead.**
  - Added the full coupled treatment to both (friction line, try-steps, output-example TODO, reorder, 3 accordions, footer landmark link: t6 → `#island-can-nguyen`, t8 → `#island-bien-thong`).
  - **Found and fixed a pre-existing bug, unrelated to my new content:** both pages' eyebrow line (`Life Game · Chủ đề N · …`) had only a VI span with an inline `style="display:inline;"` that overrode the language-toggle CSS entirely — so the Vietnamese eyebrow was permanently visible even in EN mode, on every visit, before I ever touched these files. Added the missing EN span and removed the inline style override on both pages so the normal `[data-lang]` mechanism applies. Verified: zero leaks in either direction now.
- All 3 pages verified in-browser: correct visible order (friction → name → prompt+steps → output-example TODO → when-to-use → 3 styled accordions, closed by default), zero language leakage, landmark links resolve to the correct island each page's own hero/eyebrow names.
- **L1 tier is now 8/8 complete** to the full coupled standard: t1–t8-l1 all done.

**TODO-YEN review list (new drafted VI this session)**

- t7-l1: friction `"…cảm giác "chắc mình hiểu rồi" chưa từng được kiểm chứng thật."` · steps `"…trả lời câu hỏi đầu tiên"`
- t6-l1: friction `"…một lần đi bộ trôi qua mà đầu óc chẳng hề ở đó."` · steps `"…làm theo gợi ý"`
- t8-l1: friction `"…cảm giác lo mơ hồ rằng lĩnh vực của mình đang dịch chuyển, mà chưa gọi tên được ở đâu."` · steps `"…mô tả lĩnh vực rồi gửi"`
- All 3 also carry `<!-- TODO-YEN: example needed -->`.

**Next**

1. 8 L2 pages — `.lv`/`.le` family confirmed for at least some; check each individually, expect minification.
2. 16 L3/L4 pages — JS content-object + `data-s` attributes, a fourth mechanism entirely. Needs a fresh read of one full example page before any recipe is decided.
3. Yên's answer on the t6/t8 "Understand it" mapping question feeds back into how L2/L3/L4 pages without an Anatomy section get handled too — likely to recur.

**Open questions**

- The "Understand it" mapping for structurally-shorter pages (see judgment call above) — needs Yên's confirmation before treating it as the default for similar future pages.
- L3/L4 mechanism unknown in detail — first page read will determine the approach.

### 28.07.2026 · Session 7 — SPEC-03 First Landing on the Harbor (`index.html`)

**Context:** Yên hand-edited `t1-l1-two-minute-triage.html` — the three triage bins are now **LÀM NGAY · ĐỂ SAU · BỎ LUÔN** (was NGAY · SAU · BỎ), with warmer VI phrasing across the prompt, sub-line, and when-to-use. She asked me to reconcile SPEC-03 to that artifact, then execute it.

**Done**

- **Reconciled the frozen First Landing prompt to the hand-edited t1-l1** (the First Landing is the trimmed twin of the two-minute-triage tool, so its labels must match what a visitor sees on landing at t1-l1):
  - VI three-group labels: spec's `Làm hôm nay · Hẹn ngày · Buông` → **`Làm ngay · Để sau · Bỏ luôn`** (t1-l1's labels).
  - EN three-group labels: spec's `Do today · Schedule · Let go` → **`Now · Later · Drop`** (t1-l1's EN labels).
  - Everything else in the frozen prompt (the one-question-at-a-time framing, "Chỉ hỏi thôi, đừng khuyên / Just ask — no advice") kept verbatim. This is a deliberate, Yên-directed deviation from the Gate-A-frozen copy.
- **Executed SPEC-03** on `index.html` (only file touched, plus this log):
  - Inserted the First Landing block as the **first child of `<main class="wrap">`**, immediately after the hero, before the `○ Vì sao có hành trình này` essay. Wrapped in the page's existing `.highlight` container (amber-pale card). Structure: kicker label → two lead lines → prompt box + copy button → closing line. Bilingual via the page's `.vi`/`.en` + `html[data-lang]` mechanism (verified identical to the tool pages).
  - **Toggle-wiring decision: single switching box** (not paired buttons). One `.prompt-copy` button with `data-copytarget="landing"`; the handler reads `landing-` + current `data-lang` → copies `#landing-vi` or `#landing-en`. Confirmation label switches per language ("Đã chép ✓" / "Copied ✓").
  - **Box component decision:** used the CLAUDE.md `.prompt-box` (Candara) rather than t1-l1's mono `.promptbox`. Rationale: SPEC-03 Step 2 explicitly calls for it; the First Landing prompt is a single conversational sentence that suits Candara; and `index.html` doesn't load JetBrains Mono, so the mono box wouldn't have matched t1-l1 anyway. The two surfaces (harbor teaser vs. tool page) reading slightly differently is acceptable.
  - Appended the `.prompt-box`/`.prompt-copy` CSS (using the page's CSS vars) + a `.landing-kicker`/`.landing-lead`/`.landing-close` helper set to the main `<style>`, and the copy handler to the existing `<script>` — **all additions, skipping `.highlight` which the page already had**.
  - **Hardened the copy handler** with the `execCommand` textarea fallback (matching t1-l1's `copyText` reliability), after noticing my first draft silently no-op'd when `navigator.clipboard` rejects.
- **Verified in-browser (375px + desktop):** insertion is first-in-main before the essay; zero language leakage either direction (including inside the prompt box and copy confirmation); copy button confirms per language via the fallback path; box VI text carries `Làm ngay · Để sau · Bỏ luôn`, EN carries `Now · Later · Drop`, old labels gone; no horizontal overflow; at 375px the eyebrow (y≈480) and prompt-box top (y≈748) sit within the first screenful, essay begins below at y≈1338, untouched.
- **git diff:** not applicable — this folder is not a git repo. Confirmed additions-only by construction: one inserted block + CSS append (no existing rule changed) + script append; the essay and everything below are byte-for-byte untouched.

**Next**

1. L2 pages (8) and L3/L4 pages (16) still need the accordion + friction/reorder coupled treatment (Sessions 5–6 line). L2 is `.lv`/`.le` minified; L3/L4 is the `data-s` JS-content mechanism (unread).
2. Two open questions from Session 6 still pending Yên: the "Understand it" mapping for pages with no Anatomy section (t6/t8 pattern), and confirmation of the drafted friction/step VI across t2–t8.

**Open questions**

- ~~Confirm the First Landing label reconciliation (VI `Làm ngay · Để sau · Bỏ luôn`, EN `Now · Later · Drop`)~~ → **Resolved 28.07: Yên approved.** These labels are now locked and supersede the Gate-A-frozen First Landing copy (`Làm hôm nay · Hẹn ngày · Buông` / `Do today · Schedule · Let go`). t1-l1 and the Harbor First Landing now share one triage vocabulary.

---

## Baseline word counts (both languages combined, 27.07.2026)

| File | Words |
|---|---|
| index.html | 2,759 |
| t0-archipelago.html | 8,205 |
| t1-l1-two-minute-triage.html | 3,882 |
| t2-l1-warm-rewrite.html | 2,759 |
| t3-l1-which-emotion-is-this.html | 2,752 |
| t4-l1-my-tarot-friend.html | 2,641 |
| t5-l1-mirror-questions.html | 2,686 |
| t6-l1-walk-prompter.html | 1,687 |
| t7-l1-feynman-mirror.html | 3,765 |
| t8-l1-constraint-shift-scanner.html | 2,264 |
| t1-l2-weekly-preview-builder.html | 3,128 |
| t2-l2-difficult-conversation-rehearsal-room.html | 4,109 |
| t3-l2-self-talk-transcriber.html | 3,381 |
| t4-l2-love-evening-designer.html | 3,532 |
| t5-l2-values-collision-detector.html | 3,648 |
| t6-l2-green-minutes-map.html | 3,410 |
| t7-l2-book-to-practice-extractor.html | 5,500 |
| t8-l2-opportunity-radar.html | 5,915 |

---

## Page status

| Page | Rewritten | QA passed | Deployed |
|---|---|---|---|
| index.html | ☐ | ☐ | ☐ |
| t0-archipelago.html (intro only) | ☐ | ☐ | ☐ |
| t1-l1 · t2-l1 · t3-l1 · t4-l1 | ☐ | ☐ | ☐ |
| t5-l1 · t6-l1 · t7-l1 · t8-l1 | ☐ | ☐ | ☐ |
| t1-l2 · t2-l2 · t3-l2 · t4-l2 | ☐ | ☐ | ☐ |
| t5-l2 · t6-l2 · t7-l2 · t8-l2 | ☐ | ☐ | ☐ |


---

### 28.07.2026 · Beginner test — THE ONE PROPAGATED FIX

Yên ran the 28.07 beginner test on a live L1, then opened one island page. This is the entry SPEC-04 Step 0 reads.

**Test telemetry**
- Seconds to Copy: **20**.
- Pasted into AI: **yes**.
- First hesitation: the prompt felt too short and a little irrelevant in the test context ("I'm testing a webpage — should I really do the exercise now?"). A framing/hook concern, not a mechanism failure.
- Toggles opened: **yes**.

**THE ONE PROPAGATED FIX** (applies to all touched files: 8 × L1 + index.html)

1. **Light cut, not deep cut.** Use the toggle system to shorten the page, but the deep cut is risky. Keep complete sentences and double-word adjectives — the readability that lets beginners follow easily. Use direct-framing to trim unnecessary expression only. → Recorded as a change-request; SPEC-04 rebannered as a light cut.
2. **The reorder is confirmed** — prompt-first "really makes sense." Anatomy frozen.
3. **Invest in the hook.** `Bài tập này giúp xử lý hay giảm nhẹ điều gì:` is a great hook — it gives the exercise an evident benefit for the reader's life. Spend more words there: a more precise, appealing benefit description. → Block 0 becomes a 1–2 sentence benefit hook, budget-exempt.

**Applied to the pilot (t1-l1-two-minute-triage.html), visible layer — this session**
- Block 0 friction line rewritten from a 1-line label into a benefit hook (VI native + EN), `TODO-YEN` flagged.
- Promise/intro light-cut: removed the duplicated payoff clause (now carried by the hook) and the repeated "trong đầu bạn"; kept full sentences + double-word phrasing. `TODO-YEN` flagged.
- Reorder + toggles untouched (frozen). Prompt byte-identical.

**Next**
- Gate check with Yên on the pilot t1 light-cut + hook (the reference for this pass).
- On approval, run SPEC-04 Session A light cut across t2, t3, t4 (toggle-layer trim + enriched hook per page, VI drafted with TODO-YEN), then Session B t5–t8.

**Open questions**
- One only: approve the pilot t1 hook + light-cut as the frozen reference for the light-cut pass? (Then I propagate.)


### 28.07.2026 · SPEC-04 Session A (light cut) — t2, t3, t4

Pilot t1 approved by Yên as the frozen reference ("Approved — propagate"). Applied the same light-cut treatment to Session A:
- **t2-l1 (Warm Rewrite):** friction line → benefit hook (situation → a warmer version you can send without second-guessing). Lede already lean — left intact.
- **t3-l1 (Which Emotion Is This):** friction line → benefit hook (blurry feeling → words precise enough it takes shape and loosens). Lede light-cut: dropped the opening rhetorical question that duplicated the hook.
- **t4-l1 (My Tarot Friend):** friction line → benefit hook (a circling question → a fresh lens to see what you already knew). Lede left intact.
- Convention preserved per file: t2/t3/t4 are `.lv`/`.le` and minified — edited by whole-span replacement, not line number. Verified one `.lv` + one `.le` per hook, zero leakage. Prompts byte-identical. Reorder + toggles untouched. All VI/EN flagged `TODO-YEN`.

**Friction-line table (Session A so far — for Yên's review)**

| Page | VI hook | EN hook |
|---|---|---|
| t1-l1 | …khi đầu quá đầy… → ba danh sách ngắn, nhìn toàn cảnh và bình tĩnh lại | …head too full… → three short lists, see the whole picture and steady yourself |
| t2-l1 | …tin nhắn khó cần gửi… → phiên bản ấm hơn để bấm gửi mà lòng nhẹ đi | …hard message… → a warmer version you can send without second-guessing |
| t3-l1 | …cảm xúc mù mờ… → vài từ đủ chính xác, cái mơ hồ nặng nề có hình hài và dịu lại | …feeling too blurry… → words precise enough the heavy fog takes shape and loosens |
| t4-l1 | …câu hỏi cứ xoay tròn… → lăng kính mới lạ, thấy điều mình vốn đã biết | …question that keeps circling… → a fresh lens, notice what you already knew |

**Next**
- SPEC-04 Session B: same treatment on t5, t6, t7, t8 (+ index.html First Landing hook check). Then full friction-line table (8) + TODO-YEN sweep for Yên.

**Open questions**
- None blocking. Yên to clear the TODO-YEN VI/EN on t1–t4 hooks at her convenience.


### 28.07.2026 · SPEC-04 Session B (light cut) — t5, t6, t7, t8

Completed the light-cut pass. Three different toggle mechanisms handled correctly per file:
- **t5-l1 (Mirror Questions):** `.lv`/`.le`, minified. Hook → the gap between believed vs real attention, look straight at it without judgment. Lede intact. Prompt verified byte-identical.
- **t6-l1 (Walk Prompter):** `data-lang` paired paragraphs — edited the VI and EN friction lines separately. Hook → a tiny noticing-prompt returns you to where your feet are. Lede intact.
- **t7-l1 (Feynman Mirror):** `.vi`/`.en`. Hook → an untested "I get it," the vague spots reveal themselves, loose understanding turns solid. Lede light-cut: dropped the first sentence (now in the hook), kept "Tấm gương chỉ ra vết nứt…".
- **t8-l1 (Constraint-Shift Scanner):** `data-lang` paired paragraphs. Hook → vague worry your field is shifting becomes a named map in under ten minutes. Lede light-cut: dropped the final payoff sentence (now in the hook), kept the scarcity-migration concept.
- All VI/EN flagged `TODO-YEN`. Reorder + toggles untouched. Verified: one VI + one EN hook per page, zero leakage, prompts byte-identical.

**Full friction-line table — all 8 L1 pages (for Yên's review)**

| Page | Mechanism | EN benefit hook (the promise) |
|---|---|---|
| t1-l1 Two-Minute Triage | .vi/.en | head too full → three short lists, see the whole picture and steady yourself |
| t2-l1 Warm Rewrite | .lv/.le | a hard message that may land wrong → a warmer version you can send without second-guessing |
| t3-l1 Which Emotion Is This | .lv/.le | a feeling too blurry to name → words precise enough the heavy fog takes shape and loosens |
| t4-l1 My Tarot Friend | .lv/.le | a question that keeps circling → a fresh lens, notice what you already knew |
| t5-l1 Mirror Questions | .lv/.le | the gap believed vs real attention → look straight at it, clearly, without judgment |
| t6-l1 Walk Prompter | data-lang | a walk while your mind is elsewhere → a tiny prompt so the route finally has you inside it |
| t7-l1 Feynman Mirror | .vi/.en | an untested "I get it" → vague spots reveal themselves, loose understanding turns solid |
| t8-l1 Constraint-Shift Scanner | data-lang | vague worry your field is shifting → a named map, one personal implication, under ten minutes |

**Done** — 8/8 L1 pages carry the enriched benefit hook + light cut. The propagated fix (light cut, not deep) is fully applied across the L1 tier.

**Next**
- Yên clears the `TODO-YEN` VI/EN flags on the 8 hooks (+ t1/t3/t7/t8 light-cut edits).
- Deploy the 8 same-name files via GitHub → Vercel; phone spot-check 3 pages.
- Remaining Phase-2 scope unchanged: index.html + t0 map intro to budget, then L2 tier.

**Open questions**
- None blocking. One flag: the git commit archive is stalled by a stale `.git/HEAD.lock` that this environment cannot remove (permission denied). Session A + B edits are saved to the files but uncommitted since 7c0b010. Clear the lock on the local machine to resume the commit archive.


---

### 28.07.2026 · SPEC-07 + SPEC-08 — presentation deliverables + sweep + manifest

**SPEC-07 built (two new files, zero risk to the live site):**
- `phase2-showcase.html` — standalone powder-amber, bilingual (`.vi`/`.en` + data-lang toggle), before/after phone panels built from the true original (git `d3f7682`) vs the current pilot, three honest numbers, one-sentence story, path-for-the-rest, single live link to `./index.html`. Verified: 24/24 VI/EN span balance, only external refs are Google Fonts + `./index.html`.
- `TALKING-POINTS.md` — one page, honest, no efficacy claims, VI key-phrases inline. **Not deployed, not linked.**

**Honest numbers (recomputed — the light-cut decision retired SPEC-07's assumed "≤300 words" claim):**
- Prompt position on the pilot: **2nd section → 1st** (git `d3f7682` had "When to use" first; the prompt was section 2 of 7).
- Teaching folded behind toggles: **0 → 3** (original had zero `<details>`, all expanded; now three, all closed by default).
- Steps to a result: **3** (copy → paste → answer).
- Word count was *not* cut (light cut, per Yên): ~1,591 → ~1,774 words/lang total. The felt length shrank by collapsing teaching, not by deletion. The showcase and talking points tell this true story.

**SPEC-08 sweep (entry layer: index, t0, 8×L1, showcase):**
- All `<details>` closed by default (0 open) across all 8 L1. ✓
- Friction line present on every L1 (t6/t8 carry two — VI + EN data-lang paragraphs). ✓
- Map-back footer present on every L1. ✓
- All `href="./…html"` targets exist in the folder — no broken relative links. ✓
- Prompt/Instructions `<pre>` blocks **byte-identical vs the pre-SPEC-04 baseline (f1714fa)** on all pages — my edits never touched a prompt. ✓
- Language-class integrity per file convention verified (`.vi/.en` on t1/t7 + index + showcase; `.lv/.le` on t2–t5; `data-lang` paired on t6/t8); zero leakage. ✓
- Open `TODO-YEN` flags: **31** across the 8 L1 — these are the enriched hooks + pre-existing prompt/step flags awaiting Yên's clearance. Listed for her, not defects.

**DEPLOY MANIFEST — upload same-name on GitHub web → Vercel auto-redeploys**

Live baseline is commit `92cf459`; the only changes since are these. Upload:

- [ ] `phase2-showcase.html`  *(NEW file — the before/after page for the talk)*
- [ ] `t1-l1-two-minute-triage.html`
- [ ] `t2-l1-warm-rewrite.html`
- [ ] `t3-l1-which-emotion-is-this.html`
- [ ] `t4-l1-my-tarot-friend.html`
- [ ] `t5-l1-mirror-questions.html`
- [ ] `t6-l1-walk-prompter.html`
- [ ] `t7-l1-feynman-mirror.html`
- [ ] `t8-l1-constraint-shift-scanner.html`

**Do NOT upload:** `TALKING-POINTS.md`, `PROGRESS.md`, `DECISIONS.md`, `DESIGN-BRIEF.md`, `CLAUDE.md`, all `SPEC-*.md`, `_before/`, `_snapshots/`, `_writetest.tmp`. index.html and t0-archipelago.html are already live at `92cf459` (First Landing included) — no re-upload needed.

**Deliberately staged (not done this run — with reason):**
- **SPEC-05 (Harbor essay + map intro cut):** high-blast-radius redesign of the live front door and the JS-driven map; the spec itself flags t0 as "highest blast radius — uncertainty → stop and ask," and the ≤200-visible budget would mean collapsing the Harbor's map preview and navigation sections. Not presentation-blocking (the showcase carries the before/after story). Best done with Yên's eyes on the result.
- **SPEC-06 (L2 tier, 8 pages):** a full coupled transformation (friction + prompt-first reorder + accordions + cut) of eight minified pages, still in original long-form. DECISIONS + PROPOSITION schedule L2–L4 *after* the presentation, and every drafted VI line needs Yên's review plus a fresh beginner test. Rushing 8 pages blind reproduces the Phase-1 failure the whole process exists to prevent.

**Done** — L1 tier light-cut + enriched hooks complete (8/8); showcase + talking points built; entry layer swept and shippable; deploy manifest ready.

**Next (Yên)**
1. Clear the 31 `TODO-YEN` VI/EN flags on the L1 hooks (or accept them).
2. Clear the stale `.git/HEAD.lock` on your machine, then commit the archive.
3. Upload the 9 files above → verify live on phone.
4. Green-light SPEC-05 (front door) and SPEC-06 (L2) as the next blocks, post-presentation.

**Open questions** — none blocking. One judgment call logged for transparency: the showcase "before" panel uses git `d3f7682` (the true pre-Phase-2 original), not `_before/` (which was snapshotted after the reorder and would understate the change).


---

### 28.07.2026 · SPEC-05 done (index) + SPEC-06 assessment (L2 needs the pilot-gate)

**SPEC-05 — `index.html` (the Harbor): done, surgical.**
- Compressed the WHY essay ("Vì sao có hành trình này") from 3 paragraphs to **one visible paragraph per language** carrying the heart — the One Day / Everyday tension, AI-as-ally, and the fish/rod craft line. The blockquote (the site's best line) stays visible.
- The **full original essay moved intact** into `<details class="deep"><summary>Đọc trọn câu chuyện / Read the whole story</summary>` — closed by default. Nothing deleted.
- Added the one visible instruction: **→ Bắt đầu từ Bãi Cát (L1) của bất kỳ hòn đảo nào**, linking to `./t0-archipelago.html`.
- Appended `details.deep` + `.start-here` CSS as `/* Phase-2 additions (SPEC-05) */`. First Landing, the map preview, landmarks, how-to-play, ship's log, what-you-need, and CTA all **untouched**. Verified: 7/7 sections balanced, 1 `<details>` closed, toggle CSS present, t0 link resolves, `TODO-YEN` on the drafted VI.
- **Boundary note:** index visible count is still ~1,215 VI / ~1,042 EN — above the ≤200 goal. The spec's concrete index steps only name the essay + instruction; hitting ≤200 would mean collapsing the Harbor's map-preview and navigation sections too, which is a larger front-door redesign and a separate decision for Yên.

**SPEC-05 — `t0-archipelago.html`: no cut needed (finding logged).**
- The intro/machinery boundary: t0 has **no intro prose** to cut. `<body>` (line 945) goes straight into the JS-driven SVG map (`<main class="chart-shell">`). All text lives in the `STRINGS` i18n object (line 1345) as short UI labels + a terse 3-panel onboarding, already well under budget. SPEC-05's assumption of cuttable intro prose does not match this file. Zero changes — correct outcome, JS/map/LINKS untouched.

**SPEC-06 — L2 tier: assessed, NOT blind-transformed (deliberate, protective).**
- Structure finding: each L2 page is **two giant minified lines** (t1-l2 line 127 = 6,010 chars holding the hero + first four sections; line 161 = 8,283 chars holding the rest), with the Instructions `<pre>` block inline between them.
- The SPEC-06 anatomy requires an **Instructions-first reorder + accordion-wrapping of the deep sections**. On this two-giant-line structure that cannot be done as a clean surgical edit without effectively **regenerating the page body — a violation of iron rule #1** — and risks breaking eight live pages' toggles and prompt byte-identity.
- The section→anatomy mapping (which existing sections become *Hiểu sâu hơn / Biến nó thành của bạn / Bánh lái*) is also a **design judgment** Yên should weigh, and the spec calls for **local browser QA** — neither available in a blind batch pass.
- **Recommended path (matches the project's own pilot-gate discipline):** transform **t1-l2 as a single verified pilot** — friction hook + relocate the intact Build/Instructions block to the top + wrap deep sections in accordions + footer + light cut — verify structurally (prompt byte-identical, toggle balance, details closed) AND in a browser, freeze it as the L2 reference, THEN propagate the identical transformation to t2–t8-l2. This is safe and honors DECISIONS' coupling rule + the Phase-1 anti-regeneration lesson. Blind-batching 8 minified live pages is the documented failure mode and was declined on purpose.

**Done this run:** SPEC-04 (L1 8/8) · SPEC-05 (index; t0 no-op) · SPEC-07 (showcase + talking points, then paused at Yên's request) · SPEC-08 (sweep + deploy manifest).

**Next (Yên's call):**
1. Green-light the **t1-l2 pilot** approach for SPEC-06 (I run it next, you browser-check it before I touch the other 7).
2. Decide whether the Harbor should also collapse its map-preview/navigation sections toward ≤200 visible, or keep them.
3. Brainstorm the **phase2-showcase.html** framing with me (you asked to pause it) — the honest numbers are order + collapse, not word-cutting.
4. Clear the stale `.git/HEAD.lock` on your machine to resume the commit archive; clear the open `TODO-YEN` flags; upload the 9 files in the manifest.

---

### 28.07.2026 · L2 de-risking — protocol + mechanical verifier (no live page touched)

**Why:** Yên asked to adjust the instructions so the L2 tier can be improved *fast and without incident*, after 4.8 correctly stopped rather than blind-transform eight dense pages. Root cause of the stall diagnosed precisely: not *impossible edit* but *un-reviewable diff* — six L2 files are minified into two ~9,000-char lines, so the project's main safety mechanism (a human reading `git diff` + a browser check) goes blind. The fix is to make the diff machine-readable and to name the only safe edit primitives.

**Done**

- **Mapped the real L2 structure (all 8).** Two families, not one:
  - **Family A — minified (`t1`–`t6-l2`):** `.lv`/`.le`, `body[data-lang]`, eight `<section>`s in two giant lines, Instructions in `<pre id="prompt-vi/-en">`. (Correction to SPEC-06's blanket "all L2 = `.lv`/`.le`".)
  - **Family B — pretty-printed (`t7`, `t8-l2`):** `.vi`/`.en`, `html[data-lang]`, one `<h2>`/section, lines ≤ 850 chars, Instructions in `<pre id="inst-vi/-en">` + a second product block `frame-vi/-en`. These edit exactly like an L1 pilot page — the two easy wins to do first.
  - Finding: on `t1`–`t6`, `prompt-vi` and `prompt-en` are byte-identical English Instructions (same prompt shown in both UI languages); the *example* blocks are what differ by language.
  - Finding: the Instructions `<pre>` already sits high (right after the hero), and all deep material (anatomy, design-notes, rudder, build-your-own) is the *trailing run* of sections — so **prompt-first needs no section relocation**, only in-place accordion wraps.
- **Built + proved the verifier `tools/verify-l2.pl`** (Perl; no deps; runs on this machine). Checks per file: product `<pre>` byte-identity vs a frozen baseline (rule 5), `.lv`/`.le`|`.vi`/`.en` span balance, all `details.deep` closed by default, `<section>`/`<details>`/`<pre>` tag balance, rough word total. Froze the pristine baseline `tools/l2-prompt-baseline.txt` (8 files × their product blocks). **Negative-tested:** corrupting a prompt (either family, per-block granular), breaking a span pair, and leaving an accordion `open` each correctly `[FAIL]`; editing an `example-*` block correctly `[PASS]`. Exit code 0/1 wired for scripting. Added `tools/README.md`.
- **Adjusted the standing instructions (the actual deliverable):**
  - `CLAUDE.md` — new section **"The L2 protocol"**: the two-family split, a table mapping every SPEC-06 requirement to an *additive/in-place* primitive, the ban on section relocation on a minified line (with a CSS-`order` fallback if order ever truly must change), and the verifier gate. Iron rule 4 given a pointer to it; Per-page QA gained an L2 verifier line. All additive — no existing rule rewritten.
  - `SPEC-06_L2-trail.md` — corrected the family split, replaced the risky "whole-`<section>` replacement" premise with the additive+verifier method, added the concrete `t1-l2` section→accordion map (verified in source), and folded in the 28.07 "light cut, not deep" telemetry.
- **No live HTML page was touched.** All 8 L2 files remain byte-identical to HEAD; the verifier confirms `[PASS]` on all 8.

**Next**

1. Run the **`t1-l2` pilot** under the new protocol (friction hook + light cut + in-place accordion wraps + footer), `perl tools/verify-l2.pl t1-l2-...` to `[PASS]`, then hand to Yên for the browser gate.
2. On approval, propagate the frozen map to `t2`–`t6-l2`; do `t7`/`t8-l2` as L1-style edits.

**Open questions**

- One design call, reserved for the pilot gate (not silently decided): on `t1-l2`, do the two leading explanatory sections (*what this assistant does* / *why an assistant, not a prompt*) stay as a short light-cut visible intro, or get wrapped in place in their own closed accordion? Recommendation: wrap in place (keeps the visible layer prompt-first with zero relocation).

---

### 28.07.2026 · SPEC-06 pilot — `t1-l2` transformed + verified (awaiting Yên's browser gate)

**Done** — ran the L2 protocol on the first page, `t1-l2-weekly-preview-builder.html`, additive/in-place only, zero section relocation:

- **Friction hook** (block 0) inserted in the hero above the name — a benefit hook (whole week in your head → one compact, screenshot-able card). VI+EN, `TODO-YEN`.
- **Three deep accordions**, wrapped in place with the L1 `details.deep`/`.deep-body` pattern, all closed by default: **Hiểu sâu hơn / Understand it** (Anatomy + Design notes) · **Bánh lái / The rudder** (test probes) · **Biến nó thành của bạn / Make it yours** (build-your-own). The original divider now sits between the last two cards.
- **Output-example slot** added ("Nó trả về gì / What it gives back") with an illustrative WEEK CARD in the monospace card — directly answers the 28.07 beginner-test wish to see the tool's output. VI+EN, `TODO-YEN`.
- **Prompt-first:** the Instructions `<pre>` + copy + starters sit high (unmoved); all deep teaching is now collapsed below.
- **Untouched:** the Instructions block (byte-identical, sha256-verified AND direct extraction-diff vs HEAD = zero difference), the meal-planning example block, the footer trio (map-back + improve-this-GPT + letter invite), and the toggle/copy scripts.
- **Design call I made for the pilot (flag for Yên):** kept sections *what this does* + *why an assistant* **visible** (light orientation) rather than collapsing them — this matches L1's exact 3-accordion count and avoids single-section summary/heading redundancy. If Yên wants an even more prompt-first page, section 2 (*why an assistant* + its 3-slot frame) can be collapsed in place too — trivial, her call at the gate.

**QA**
- `perl tools/verify-l2.pl t1-l2-...` → **[PASS]**: prompt-vi/en byte-identical, span balance 70=70, 3 accordions all closed, `<section>`/`<details>`/`<pre>` balanced (9/3/6).
- Browser (file render, VI + EN): hero hook renders; visible order correct; **zero language leakage** either direction; all 3 accordions closed on load and open/close works (marker flips → ↗); WEEK CARD + copy button render; footer trio intact.
- Committed as the L2 reference artifact (pending Yên's live browser sign-off before propagation).

**TODO-YEN on this page (2)** — the friction hook VI and the WEEK CARD example VI (both my drafts).

**Next**
1. Yên browser-checks `t1-l2` live → approve/adjust (esp. the visible-vs-collapsed call on sections 1–2, and the WEEK CARD example) → freeze as the L2 reference.
2. Propagate the identical primitive set to `t2`–`t6-l2` (minified family), verifier-gated per page; do `t7`/`t8-l2` as L1-style edits.

**Open questions**
- The sections 1–2 visible-vs-collapsed call above (Yên decides at the gate).
- Minor: keep or drop the `— · —` divider now sitting between the *rudder* and *make it yours* accordions.

---

### 28.07.2026 · SPEC-06 propagation — L2 tier complete (8/8), autonomous batch

Yên approved the pilot and said to proceed through all remaining L2 pages autonomously. Ran t2 through t8 in one continuous session, verifier-gating every file before moving to the next.

**Done**

- **t2–t6-l2** (minified family, `.lv`/`.le`): same primitive set as the t1 pilot — friction hook, an added "Nó trả về gì cho bạn / What it gives back" example section, three accordions (*Hiểu sâu hơn* / *Bánh lái* / *Biến nó thành của bạn*) wrapped in place around the identical trailing section run every one of these six pages shares (anatomy+design-notes / rudder / build-your-own). Confirmed via `grep` before editing that sections 2–8 are word-for-word identical in heading text across all six files — only section 1's title and all body copy differ — so the six edit anchors transferred without modification.
  - t2 Difficult Conversation Rehearsal Room — example: a coach note after `/pause`.
  - t3 Self-Talk Transcriber — example: one attack→coach re-voiced pair.
  - t4 Love Evening Designer — example: a 3-beat evening + mandatory plan-B.
  - t5 Values Collision Detector — example: one FEEDS/COLLISION/QUESTION detection.
  - t6 Green Minutes Map — example: a 3-pocket MAP reading.
- **t7–t8-l2** (pretty-printed family, `.vi`/`.en`, readable line lengths): same anatomy, applied as direct HTML edits rather than giant-line surgery. These two files lock **two** product blocks each (`inst-vi/en` = Instructions, `frame-vi/en` = the 6-block build-your-own frame) — the verifier's per-`<pre>`-id design (from Session 9) handled this without changes.
  - t7 Book-to-Practice Extractor — example: one 📖/→/◷/✓ extracted practice.
  - t8 Opportunity Radar — example: one 📡 VERDICT/WHY/HIDDEN-ASK/MOVE/EXPIRY reading.
- **Zero section relocation** across all 7 files — every accordion wrap was a two-point additive insert (`<details>` before the section, `</details>` after it), exactly as the protocol specifies. No live prompt or frame block was ever opened for editing.
- **Verifier gate run on every file before moving to the next** (`perl tools/verify-l2.pl <file>`) — all 8 pages now show `[PASS]`: every product `<pre>` block byte-identical (sha256) against the pristine baseline, language spans balanced, exactly 3 closed accordions per page, tag balance intact. Final `perl tools/verify-l2.pl all` confirms 8/8 green.
- t7 additionally spot-checked via `get_page_text`: confirmed the visible-layer order (hero → what it does → why an assistant → two paths → blueprint with Instructions high → build steps → new example → three collapsed accordion titles with no body text leaking) renders exactly as designed.
- **Committed one file (or one same-family batch) per commit** for a recoverable trail: `7980095` (t2–t5), `6616ff3` (t6), `faaad9f` (t7), `c836ff4` (t8) — following `ef77a3d` (t1 pilot) and `d24dc2a` (protocol + tooling).
- Cleared a recurring stale `.git/HEAD.lock`/`index.lock` (Dropbox-sync artifact, not an active git process) before each commit; logged the pattern to memory so future sessions recognize it immediately.

**The L2 tier is now 8/8 complete.** Combined with L1 (8/8, done in prior sessions), both tool tiers of the site now carry the prompt-first anatomy.

**TODO-YEN review list (new drafted VI this session — all flagged inline, one hook + one example per page)**

| Page | Hook (VI, compressed) |
|---|---|
| t2 Rehearsal Room | …cuộc nói chuyện khó đang chờ, sợ mất chỗ đứng khi đối phương né tránh → sàn tập an toàn giữ vững thông điệp |
| t3 Self-Talk Transcriber | …giọng trong đầu cứ mắng mãi, nghe như đúng nhưng tàn nhẫn quá → tách rời từng giọng, giữ điều đúng, tháo phần sắc nhọn |
| t4 Love Evening Designer | …muốn dành buổi tối cho người thương nhưng cả hai gần cạn pin → thiết kế vừa năng lượng thật, kèm phương án B |
| t5 Values Collision Detector | …nói rõ mình coi trọng điều gì nhưng lịch tuần lại đi ngược → dán vào, thấy đúng một va chạm, không phán xét |
| t6 Green Minutes Map | …nghĩ chẳng còn phút nào cho trời xanh giữa tuần đã kín → soi ra khoảng nhỏ đang có sẵn, trung thực từng phút |
| t7 Book-to-Practice Extractor | …sách đọc xong, ghi chú đầy sổ, ngày thường vẫn y nguyên → chưng cất tối đa ba thực hành vừa đời sống thật |
| t8 Opportunity Radar | …cơ hội lướt ngang dưới lớp áo bình thường, không chắc cái nào thật → phán quyết trung thực đúng vị thế, kèm nước đi một bước |

Every hook + example pair carries `<!-- TODO-YEN: review VI -->`. None of the frozen Instructions/frame/prompt blocks were touched by this pass — only new surrounding copy.

**Next**

1. Yên browser-checks the propagated pages (t2–t8) the same way she gated t1 — spot-check a few from each family; the verifier already rules out structural corruption, so this pass is for design feel and register, not safety.
2. Clear the `TODO-YEN` flags above (7 hooks + 7 examples).
3. L3/L4 tiers (16 pages, `data-s` JS-content mechanism per Session 6's finding) remain unstarted — a different mechanism entirely, needs its own read-first pass before any recipe is proposed.
4. Consider whether `tools/verify-l2.pl` is worth generalizing into a repo-wide QA script once L3/L4 begin, since its per-block-id byte-lock and closed-accordion checks are mechanism-agnostic.

**Open questions**

- None blocking. The two open items logged at the t1 pilot gate (visible-vs-collapsed sections 1–2; keep/drop the divider between rudder and make-it-yours) still apply uniformly to all 8 pages now, so resolving them once at review will settle the whole tier.

---

### 28.07.2026 · SPEC-09 · Step-0 recon — **STOP RULE FIRED** (no HTML page touched)

Ran SPEC-09 Step 0 on both pilot files. The Step-0 **Stop rule** triggered: the render mechanism makes the SPEC-09 transformation impossible without restructuring the pages' JS/DOM — a Yên decision, never a silent move. Zero bytes of either HTML file changed. Findings and two options below, one question at the end.

**Root finding: L3/L4 are not documents — they are interactive single-page apps.** SPEC-09 (and the whole L1/L2 anatomy) assumes a scrollable page of prose sections with a copy-paste product block. Neither pilot is that.

**Step-0 recon — `t1-l3-focus-guardian.html` (Focus Guardian)**
1. **Content locus:** a JS `STRINGS` object (`vi`/`en` keys), rendered into the DOM via `[data-s]` attributes + `applyStrings()`. Prose lives in JS, not HTML. The HTML is an empty skeleton of five `<section class="screen">` blocks (S1–S5).
2. **Language mechanism:** JS re-render, not CSS visibility. `setLang(l)` rewrites every `[data-s]` node's `textContent` and re-runs the active screen's render fn. **No localStorage lang key** — language sits in `state.lang` inside `localStorage["fg.v1"]` (the whole app state). `data-s` selects which STRINGS key fills each node.
3. **Section inventory:** there are **no content sections** in the L1/L2 sense. There is a **screen flow**: S1 welcome → S2 arm (set priority + block length) → S3 guard (live countdown + distraction logger) → S4 reflection (tag distractions, answer one question) → S5 portfolio (stats + unlockable "tactics shelf"). Only one screen is visible at a time (`.screen.on`); order is enforced by `go(id)` JS navigation, not by DOM order.
4. **The product block:** **none exists.** There is no custom-GPT instruction block, no system prompt, nothing copyable-as-a-product. The product *is* the running timer/logger app. It uses **no AI at all** — fully client-side.
5. **Copy mechanism:** `copyExport()` copies a text summary of the user's *own logged sessions* (with `execCommand` fallback already present). It is a data-export button, not a "copy the prompt" button.
6. **Footer + island id:** `.arch-mapback` + `.arch-letter-invite` already present. Mapback → `./t0-archipelago.html` with **no `#island-` fragment** (unlike the L1 pages). Hero eyebrow = "Chủ đề 1 · Cấp 3".
7. **Minification:** formatted/readable, not minified.

**Step-0 recon — `t1-l4-energy-ledger.html` (Energy Ledger)**
1. **Content locus:** same architecture — `STRINGS` JS object + `[data-s]`, five `<section class="screen">` (S1–S5).
2. **Language mechanism:** JS re-render (`setLang`), state in `window.storage` under `enl_state` (Claude-artifact storage API), not plain localStorage.
3. **Section inventory:** screen flow, no prose sections: S1 welcome → S2 ledger hub (log entries) → S3 **reading (live AI call)** → S4 readings archive → S5 export/import. Again one screen at a time via `go(id)`.
4. **The product block:** the closest thing is `buildPrompt()` (JS), which assembles a system prompt **dynamically from the user's own ledger entries** and POSTs it to `api.anthropic.com`. It is machinery, not a copy-paste deliverable, and cannot be shown/frozen as a static block. **The real "full" product is an external Claude artifact** — a hand-added block **inside `<head>`** (lines 4–12) links to `claude.ai/public/artifacts/28cb…`.
5. **Copy mechanism:** `copyText()` exports the user's ledger as text (with fallback). Data export, not prompt copy.
6. **Footer + island id:** footer present; mapback → `./t0-archipelago.html`, no fragment. Hero eyebrow = "Chủ đề 1 · Cấp 4".
7. **Minification:** formatted/readable.

**Why every SPEC-09 transformation step is inapplicable here (not just hard — inapplicable):**
- **Reorder to prompt-first** — there is nothing to reorder. The page shows one screen at a time; the "order" is a JS state machine, and there is no prompt/product block to lift to the top.
- **Three accordions (Understand it / Make it yours / The rudder)** — grep confirms **zero** anatomy, design-notes, variations, build-your-own, rudder, or troubleshooting content on either page (0 matches). SPEC-09 Step 1's own rule is decisive: *"a content type that is absent gets no accordion — never invent content to fill one."* Applied honestly → **zero accordions on both pages.** The whole accordion pass evaporates.
- **The "three steps" (copy → paste as instructions → say the first line)** — assumes a copy-paste-instructions product. Neither page has one. L3 is used entirely in-browser; L4's product is a live app / external artifact.
- **Benefit hook + footer** — the hook *could* be added to the S1 welcome screen (add a `hook` key to STRINGS + one `[data-s]` node); the footer two-liner **already exists** on both. But doing only the hook would leave each page in exactly the "half-state" DECISIONS forbids, and would pre-empt the design call that is Yên's.

**Additional observations (flagged, NOT acted on — out of scope under the stop rule):**
- `t1-l4` has a VI-only "Trước beginning" block wedged **inside `<head>`** (invalid placement) with no EN counterpart and no language toggle — it renders but bypasses the page's own i18n. Recent hand-edit, points to the live artifact.
- `t1-l4` standalone relies on `window.storage` (Claude-artifact API) + a keyless `fetch` to `api.anthropic.com`; **neither works on the plain Vercel-hosted file**, so the in-page "L3-level fallback you can use here" the head block promises won't actually persist or read outside the artifact. Real bug, but Yên's to decide — untouched.
- Both files are untouched since the very first commit (`d3f7682`); they never went through any Phase-2 pass.

**Step 1 anatomy mapping:** the SPEC-09 default mapping table is sound *in principle*, but it has **no inputs** on these two pages (no teaching content to map). The Session-6 open question it was meant to close is moot for the L3/L4 tier as these pages currently stand.

**TWO OPTIONS for the L3/L4 tier (Yên's call — this is the pilot-defining decision):**

- **Option A — App-fit minimal template (low risk, additive, honors "never invent content").** Accept L3/L4 as interactive apps. Define the L3/L4 standard as: **(1)** add the Block-0 benefit hook to the **S1 welcome screen** (new `hook`/`hookLabel` keys in `STRINGS` vi+en + one `[data-s]` node above the title — a clean additive edit that fits the mechanism), and **(2)** confirm the footer two-liner (already present). **No reorder** (the flow *is* the order), **no accordions** (no teaching content exists), **no copy-paste three-steps** (no instruction block). Freeze that as the frozen L3/L4 template; SPEC-10 then only adds one hook per page. Fast, safe, and truthful about what these pages are.
- **Option B — Commission real teaching content, then apply the fuller standard.** If the L3/L4 tier should carry the same *Understand it / Make it yours / The rudder* depth as L1/L2, that teaching content must first be **written** (it does not exist on these pages), then hosted in accordions placed after the tool. That means new product authoring **plus** a JS/DOM change to render static teaching sections alongside the screen state-machine — a larger scope than SPEC-09 anticipates, needing its own spec and per-line VI review. Higher value, but it is content *design*, not a *pilot transformation*.

**Done this session:** Step-0 recon on both pilots; stop-rule finding + two options recorded. **Zero HTML files touched** — `git diff` shows only `PROGRESS.md`.

**Next:** await Yên's choice of Option A or B (below). On A, I run the minimal hook-only pilot on t1-l3 + t1-l4 and hand back for the gate. On B, we scope a new spec first.

**Open question (one, maximum):**
- L3/L4 are interactive apps with **no teaching sections and no copy-paste product**, so the L1/L2 coupled anatomy cannot apply as written. Do you want **Option A** (minimal app-fit template: benefit hook on the welcome screen + the existing footer, frozen as the tier standard) or **Option B** (commission real teaching content first, then a fuller accordion treatment under a new spec)?

---

### 28.07.2026 · SPEC-09 · Option A executed — t1-l3 + t1-l4 pilots (awaiting Yên's browser gate)

Yên chose **Option A** (recorded in DECISIONS.md). Ran the app-fit minimal template on both pilots — additive edits only, +8 lines per file, zero existing logic touched.

**What each page got (identical primitive set):**
1. **Block-0 benefit hook** on the S1 welcome screen: one `<p class="friction-line" data-s="hook">` node inserted immediately above the title (between the glyph and `<h1>`), fed by a new `hook` key added to both `vi` and `en` in the `STRINGS` object. Rendered through the page's own `applyStrings()` + `data-s` path — no new toggle mechanism.
2. **`.friction-line` CSS** appended as `/* Phase-2 additions (SPEC-09 Option A) */` at the end of the main `<style>` (`font-size:15px; color:var(--amber-deep); margin-bottom:1rem;` — the canonical CLAUDE.md rule).
3. **Footer two-liner** — already present on both (map-back + letter invite), confirmed, unchanged.

**Deliberately NOT done (per Option A / SPEC-09 Step-1 rule):** no prompt-first reorder (the screen flow *is* the order), no accordions (grep-confirmed zero teaching content — never invent), no copy-paste three-steps (no instruction block exists). These pages are prompt-first by construction: S1 welcome → the tool itself.

**Hooks drafted this session (VI native first; both languages `TODO-YEN`):**

| Page | Felt situation → durable relief (EN, condensed) |
|---|---|
| t1-l3 Focus Guardian | focused blocks keep getting splintered and you can't see why → a guardian that holds one block and logs each distraction as data; over a few watches you see what pulls you away and learn to protect your attention |
| t1-l4 Energy Ledger | end a day drained, can't name what emptied you → a ledger of every energy deposit/withdrawal the AI reads for your true chargers, silent withdrawals, and a 7-day experiment; a ledger you keep and return to |

Both hooks lead with the frozen VI opener `Bài tập này giúp xử lý hay giảm nhẹ điều gì:` and the pilot's EN opener `What this exercise eases:` (the live t1-l1 wording, which supersedes SPEC-09's older "The friction here:"). For L3/L4 the relief is written as *durable* per the spec ("qua vài ca gác… học được" / "một cuốn sổ cái bạn giữ lại và quay về được").

**QA (browser, file render, both languages):**
- Hook renders on S1 in the correct position (below glyph, above title) on both pages. ✓
- VI↔EN toggle **through the JS path**: hook, eyebrow, promise, callout all switch together; **zero leakage from the added content** either direction (l3 EN eyebrow = "THEME 1 · LEVEL 3", l4 = "LEVEL 4"). ✓
- `git diff --stat`: only `t1-l3`, `t1-l4` (+8 each), `DECISIONS.md`, `PROGRESS.md`. Product/tool logic byte-untouched (l4 `buildPrompt` never opened). ✓
- Accordions / product-block byte-identity checks: N/A (neither exists on these pages).

**TODO-YEN this session (4):** the VI + EN hook on each of t1-l3 and t1-l4.

**Pre-existing issues re-confirmed in the browser (flagged in the Step-0 recon; NOT touched — Yên's call):**
- t1-l4's "Trước khi bắt đầu" block (wedged in `<head>`) stays **VI-only in EN mode** — it sits outside the i18n system.
- t1-l4 standalone fires the "couldn't save" notice because `window.storage` doesn't exist off-artifact; the in-page "L3-level fallback you can use here" won't actually persist on the Vercel file.

**Next**
1. **Yên's browser gate** (§Gate in SPEC-09): read both hooks aloud in VI — site, or translation? Confirm the app-fit template (hook + existing footer, no accordions) is the right L3/L4 standard. Verdict: `Approved — propagate.` or one adjustment list.
2. On approval, freeze the two pilots as the L3/L4 template; SPEC-10 adds one hook per page across the remaining 14 L3/L4 files (same additive `STRINGS`-key + `data-s`-node + `.friction-line`-CSS primitive), family-checked per file.

**Open question (one):**
- Two of the L3/L4 pages might not share this exact `STRINGS`+`data-s` mechanism (Session-6 noted only that L3/L4 "use data-s"; I've now confirmed it for t1-l3 and t1-l4 specifically). Should SPEC-10 propagation **re-run Step-0 recon per file** before adding the hook (safe, slower), or assume the t1 mechanism holds tier-wide and only fall back to recon on a mismatch (faster)?

---

### 28.07.2026 · Pilot clarity revision + SPEC-10 Session A (t2–t5-l3)

Yên read the two pilots at the gate and gave one adjustment: **the explanatory "how-it-works" text was too terse for a first-time reader to grasp the concept** — "a newbie must understand on the first read." She supplied the exact expanded VI for t1-l4's how-it-works. Standing directive for the rest of the tier: *light cut, but prioritise ease of understanding and smoothness.* This is the propagation signal (gate passed with an adjustment, not a hold).

**Pilot revisions (t1-l3, t1-l4):**
- **t1-l4** — replaced `howTitle`/`howBody` with Yên's exact expanded VI (names the tool, spells out "log a line → after ≥8 entries the AI reads and analyses → chargers, drainers, a hidden pattern, a 7-day experiment to live with more energy"). EN rewritten to match, expanded and concrete. Yên's VI is her own copy → **no TODO-YEN**. *(Note for Yên: your text has "sổ liệu thu thập" — preserved verbatim; flag if that should be "số liệu".)*
- **t1-l3** — expanded `howTitle`/`howBody` in the same spirit (my VI draft → `TODO-YEN`): the terse "write a sentence, choose minutes, tap to log, tag, reflect" is now a flowing first-read explanation of the whole watch → reflect → tactics-shelf loop. EN matched.
- Both are string-value edits inside `STRINGS`; structure untouched. Verified in-browser: render + VI↔EN toggle clean, zero leakage.

**SPEC-10 Session A — the four t2–t5 L3 pages, Option A applied (hook + footer; footer already present):**
- **Step-0 recon per file (never skipped):** all four confirmed the pilot mechanism — `STRINGS` object + `[data-s]`, `applyStrings()` re-render, screen state-machine, `<h1 data-s="title">` in S1, `.arch-mapback` footer present. **No divergence** → the t1 primitive set applied verbatim. (This answers the open question above for Session A: recon *was* run per file and confirmed uniformity; keep doing so.)
- Each page got the identical additive set (+8 lines): one `<p class="friction-line" data-s="hook">` node above the S1 title, a `hook` key in both `vi`/`en` of `STRINGS`, and the canonical `.friction-line` CSS as `/* Phase-2 additions (SPEC-09 Option A) */`. No reorder, no accordions, no product block (none of these apply — same as the pilots).
- **Clarity directive applied judiciously:** t2/t4/t5 already carry clear, complete "how-it-works" callouts → left as-is (expanding them would bloat, against the light-cut rule). **t3-l3 has *no* how-it-works callout** (its concept lived only in a short poetic promise) → the clear, concrete concept was written into the **hook** itself, so a first-time reader gets it above the title. Rule for the tier: expand terse explanatory copy; where a page has none, the hook carries the concept; never inflate copy that already reads clearly.
- Verified in-browser: t2-l3 and t3-l3 render + toggle VI↔EN cleanly (eyebrow → THEME 2/3 · LEVEL 3, hook switches, zero leakage); t4-l3, t5-l3 confirmed structurally identical (same mechanism, +8 lines, 2 hook keys / 1 node / 1 CSS each). `git diff --stat`: only the 6 files (2 pilots + 4 Session-A) changed.

**Session A hook table (VI drafts → all `TODO-YEN`; EN paired):**

| Page | Island/theme | Hook (EN, condensed) |
|---|---|---|
| t2-l3 Conflict Decoder | Chủ đề 2 · Cấp 3 | a clash with someone you care about keeps smouldering → seven steps to take it apart, see both sides' needs, craft one opening line steady enough to say; kept as a record that reveals your conflict habits |
| t3-l3 Emotion First-Aid Kit | Chủ đề 3 · Cấp 3 | a strong emotion hits, no room left to think → two quick taps (how strong, what flavour) hand you a few technique cards that fit, no choosing while overwhelmed |
| t4-l3 My Money Jars | Chủ đề 4 · Cấp 3 | money comes and goes, can't see the trade-offs → each amount splits into jars you name; spending empties one in front of you; a dry jar must borrow openly, so every trade-off is visible |
| t5-l3 Personal User Manual | Chủ đề 5 · Cấp 3 | colleagues learn to work with you by trial and error → write the manual of your rhythm, channels, sensitive buttons as a shareable doc in your name; writing it clarifies yourself too |

**TODO-YEN this session:** t1-l3 how-it-works VI + t1-l3 hook (already flagged from the pilot); the 4 Session-A hooks (VI + EN each). t1-l4 how-it-works is Yên's own copy (no flag) — plus the "sổ liệu" spelling check noted above.

**Next**
1. Yên spot-checks t2–t5-l3 (hook register in VI; concept clear on first read). Verdict → then **SPEC-10 Session B: t6, t7, t8 — L3** (recon per file first; t6-l3, t7-l3, t8-l3 not yet read — expect the same mechanism but confirm, and check each for a terse vs. clear "how-it-works").
2. Then Sessions C (t2–t5-l4) and D (t6–t8-l4 + sweep).

**Open questions**
- ~~For callout-less L3/L4 pages (like t3-l3), hook-carries-concept vs. add a short visible how-it-works line?~~ → **Resolved: add the line.** Yên: keep the hook and the intro distinct. Now a standing rule (DECISIONS 28.07) for Sessions B–D.

**Follow-up (same day) — t3-l3 how-it-works callout added:**
- t3-l3 was the one Session-A page with no how-it-works callout. Added one: the tier's `.callout` markup (`howTitle` + `howBody`) inserted between the promise and the "I need first aid" button, plus the `.callout` / `.callout strong` CSS (t3-l3 lacked it) appended to its Phase-2 block, plus `howTitle`/`howBody` in `STRINGS` vi+en. The hook now stays pure felt-situation/relief; the callout carries the mechanics (two taps → cards → try → mark helped/not → the kit remembers → History). Both `TODO-YEN`. Verified in-browser: renders below the promise, VI↔EN toggle clean, zero leakage. +9 lines, additive only.

---

### 28.07.2026 · SPEC-10 Session B — t6, t7, t8 — L3 (**L3 tier now 8/8**)

**Step-0 recon per file (never skipped):** all three confirmed the pilot mechanism — `STRINGS` + `[data-s]`, screen state-machine, `<h1 data-s="title">` in S1, `.arch-mapback` footer present, no hook yet. **No divergence.**
- **t6-l3 Seasonal Rhythm Guide** and **t7-l3 Personal Curriculum** already carry clear, complete how-it-works callouts → left as-is (light-cut rule); hook only. Standard additive set (+8 lines each): hook node, `hook` key vi/en, `.friction-line` CSS.
- **t8-l3 Transferable Capacity Map** had **no how-it-works callout** (its S1 `.callout` holds `catTitle` = the *five-zones reference*, a taxonomy, not a mechanics description) → applied the callout-less rule (DECISIONS 28.07): added a how-it-works `.callout` (`howTitle`/`howBody`) **between the promise and the existing five-zones callout**, so S1 now reads hook → promise → how-it-works → five-zones reference. `.callout` CSS already existed → markup + strings only; +15 lines. Hook + how-it-works both `TODO-YEN`.
- **QA:** t8-l3 verified in-browser (render + VI↔EN toggle: eyebrow → THEME 8, hook + new how-it-works both switch, zero leakage); t6-l3 render confirmed; t7-l3 structurally identical (+8 lines, 2 hook keys / 1 node / 1 CSS). `git diff --stat`: only the three files changed.

**Session B hook table (VI drafts → all `TODO-YEN`; EN paired):**

| Page | Theme | Hook (EN, condensed) |
|---|---|---|
| t6-l3 Seasonal Rhythm Guide | Chủ đề 6 · Cấp 3 | blaming yourself for a dead month while last month flew → fill 12 month-cards from memory into a visible wheel of seasons; read your own rhythm, stop scheduling heavy work into a low season |
| t7-l3 Personal Curriculum | Chủ đề 7 · Cấp 3 | book after book, unsure if you're learning or collecting → every goal gets a checkable "done means", every module makes a real artifact; learning leaves a visible trace |
| t8-l3 Transferable Capacity Map | Chủ đề 8 · Cấp 3 | "will AI replace me?" circling, going nowhere → classify each capacity into five durability zones, see your portfolio's exposure, know what to build |

t8-l3 also carries a new how-it-works (VI + EN, `TODO-YEN`): *list your capacities → sort each into one of five zones → the map draws your portfolio's AI-exposure and shows which zones to build.*

**The L3 tier is now complete: t1–t8-l3, 8/8**, all carrying the Option-A benefit hook (and a visible how-it-works on every page).

**Next**
1. Yên spot-checks t6–t8-l3 (VI hook register; on t8, that the new how-it-works reads clearly before the five-zones list).
2. **SPEC-10 Session C: t2, t3, t4, t5 — L4** (recon per file; reference = the t1-l4 pilot; expect the same mechanism but confirm, and apply the callout-less rule + clarity pass as needed).
3. Then Session D (t6–t8-l4 + final sweep of this spec + the full 16-row hook review sheet for Yên).

**Open questions**
- None blocking. Standing rules now cover the recurring cases (callout-less → add how-it-works; terse → expand; clear → leave). Sessions C/D should be mechanical unless an L4 page diverges (L4 pages may carry the live-AI/artifact pattern seen on t1-l4 — recon will catch it).

---

### 28.07.2026 · SPEC-10 Session C — t2, t3, t4, t5 — L4

**Step-0 recon per file (never skipped):** all four confirmed the t1-l4 pilot mechanism — `STRINGS` + `[data-s]`, `<h1 data-s="title">` in S1, `.arch-mapback` footer, a how-it-works `.callout` already present, `.callout` CSS present, no hook yet. All four **also carry the known L4 pattern** (head "Trước khi bắt đầu" artifact block + `window.storage` + `api.anthropic.com`), exactly like t1-l4 — this is the L4 norm, not a divergence, and the hook goes in identically. **No page diverged; none needed a how-it-works added** (all four already had clear ones → hook only, light-cut rule).
- Standard additive set per page (+8 lines): hook node above the S1 title, `hook` key in `vi`/`en`, `.friction-line` CSS as `/* Phase-2 additions (SPEC-09 Option A) */`.
- Anchor note: t3-l4 uses `eyebrow:"…", title:"…"` **with a space after the comma** (matched exactly); the others have no space.

**QA:** structural verification passed on all four — 2 `hook` keys / 1 `data-s="hook"` node / 1 `.friction-line` rule each, +8 lines, diff scope limited to the four files. **In-browser render check is PENDING for this batch:** the preview pane refused to open the L4 files this session (transient file:// access error — the L3 files opened fine earlier the same session; grep reads all four fine and the git diff is clean, so the files are intact). The edit is byte-identical to the already-rendered t1-l4 pilot and to t1/t2/t3/t6/t8-l3 verified this session; leakage is impossible by construction (single string per language via `applyStrings`), and no hook string contains an unescaped quote. **Re-run the browser render/toggle on t2–t5-l4 next session (or Yên confirms at her gate).**

**Session C hook table (VI drafts → all `TODO-YEN`; EN paired):**

| Page | Theme | Hook (EN, condensed) |
|---|---|---|
| t2-l4 Relationship Garden | Chủ đề 2 · Cấp 4 | a precious tie quietly drying up, unnoticed until you've drifted apart → five relationships as trees, each real moment together a watering; the thirsty one shows itself, and the AI walks the garden |
| t3-l4 Failure Digestion Station | Chủ đề 3 · Cấp 4 | a failure that stings with shame but never becomes a lesson → tell it; the AI sorts it by the science of failure and reflects it in your words; shame stays outside, the lesson goes on a shelf |
| t4-l4 Futures Wind Tunnel | Chủ đề 4 · Cấp 4 | a big decision, seeing only the future you're hoping for → the AI blows it through four futures, shows where it lives or dies, reveals the hidden bet + one fix, before you put real money down |
| t5-l4 Adjacent Possible Finder | Chủ đề 5 · Cấp 4 | want to change direction but see only where you stand or far-off dreams → the AI scans your position and points to moves one step away, each grounded in what you already have |

**L4 tier progress: t1–t5 done (5/8).** Remaining for Session D: **t6-l4, t7-l4, and t8's TWO L4 files** (`t8-l4a-disruption-rehearsal-room`, `t8-l4b-rebundle-studio`).

**Next**
1. Re-run the in-browser render/toggle on t2–t5-l4 (pending from this session) — or fold into Yên's gate.
2. **SPEC-10 Session D: t6, t7, t8 — L4** (note: t8 = two files, t8-l4a + t8-l4b) + final sweep + the full 16-row (now 18 with the two t8 files) hook review sheet for Yên.

**Open questions**
- None blocking. Only the pending L4 browser render check above.

---

### 28.07.2026 · SPEC-10 Session D — t6, t7, t8 — L4 (**SPEC-10 propagation COMPLETE**)

**Note:** t8 ships **two** L4 files (`t8-l4a-disruption-rehearsal-room`, `t8-l4b-rebundle-studio`), so Session D was **four** files, and the L3/L4 tier is **17 files**, not the 16 SPEC-10's title assumed.

**Step-0 recon per file:** all four confirmed the t1-l4 pilot mechanism + the known L4 head-artifact/`window.storage`/API pattern; all had a clear how-it-works callout already → **hook only** (+8 lines each): hook node, `hook` key vi/en, `.friction-line` CSS. No divergence, no page needed a how-it-works added.

**QA — browser render still blocked for L4 (root cause now identified):** the preview pane opens L3 files fine but **refuses every L4 file**. Confirmed this session by opening t7-l3 (works) immediately after t8-l4b failed. Root cause: the L4 files carry a **malformed `<head>`** — the hand-added "Trước khi bắt đầu" artifact block sits *inside `<head>`* before `<meta charset>` — plus external artifact/API URLs; the file:// preview gate refuses them. **This is a pre-existing property of the L4 files, not caused by the hook edits** (which only add a string). Structural verification passed on all four (2 hook keys / 1 node / 1 CSS, +8 lines, clean diff); the edit is byte-identical to the t1-l4 pilot that *did* render+toggle at the SPEC-09 gate; leakage impossible by construction. **Recommend Yên does the live render check on the deployed (Vercel) L4 pages, where the head issue doesn't block rendering.**

**FINAL SWEEP (all 17 L3/L4 pages):** every page carries exactly the hook (2 `hook` keys / 1 `data-s="hook"` node / 1 `.friction-line` rule); every page carries `TODO-YEN` flags. Footers already present tier-wide. Two pages carry an *added* how-it-works callout (t3-l3, t8-l3); the rest kept their existing one.

**Adapted pages (logged):** none skipped. Two callout-less pages adapted per the standing rule — **t3-l3** and **t8-l3** got a new visible how-it-works callout. **t1-l3 / t1-l4** how-it-works was expanded for first-read clarity (Yên's gate note); t1-l4's is her own VI.

**Three pages weakest against the anatomy (for Yên's eye):**
1. **All 9 L4 pages** — the malformed `<head>` artifact block (VI-only, no toggle, invalid placement) and the `window.storage`/keyless-API dependency mean the standalone Vercel file can't persist/read; the "L3-level fallback you can use here" promise on t1-l4 (and siblings) won't actually work off-artifact. Structural, pre-existing, flagged since SPEC-09 — a Yên decision, untouched.
2. **t3-l4 Failure Digestion Station** — its promise is a two-line aphorism ("Một thất bại đưa vào, một bài học lấy ra. Sự xấu hổ đứng ngoài cửa."); the hook now carries the concept, but the promise itself is the tersest in the tier if a first-read test flags it.
3. **t8-l3 vs t5-l4 naming overlap** — both lean on the "adjacent/rebundle capacities" idea; the copy already cross-references (t8-l4b's privacy line distinguishes it from t5-l4), but worth a glance that the hooks don't blur.

**Next**
1. Yên's review of the full 17-page hook sheet (below in the handback) + live render check on the deployed L4 pages.
2. Clear the tier's `TODO-YEN` flags (17 pages).
3. RUN-ORDER items beyond SPEC-10 (showcase/talking-points/deploy) as scheduled.

**Open questions**
- None blocking. The L4 `<head>` malformation + standalone-persistence gap is the one real defect surfaced repeatedly — it predates this work and is Yên's call whether/when to fix (out of SPEC-10 scope).

---

### 28.07.2026 · SPEC-11 — The Shipyard guide page (`t0-shipyard.html`) built

One new standalone bilingual page teaching how an L3 tool is commissioned, in nine steps, with an interactive spec-builder. Step 0: read `index.html` + `t0-archipelago.html`; mirrored the `html[data-lang]` + `.vi`/`.en` toggle, `#btn-vi`/`#btn-en` markup, `setLang`, and localStorage key `lg.harbor.lang` exactly; footer mirrors the site's `Trở về hải đồ · Back to the chart` + credit.

**Hand-back report (§9):**

**(a) Decisions differing from the spec:**
1. **Divider glyph changed `— · —` → `· — ·`.** §8 specifies the divider as `— · —` (two em-dashes), but §3a/acceptance test 3a caps the whole page at **≤1 em-dash**. Reduced to one em-dash to pass the hard ceiling; the divider keeps its dash-and-dots look. Prose em-dashes: **0**. Total page em-dashes: **1** (the divider).
2. **Step 1 depth toggle exceeds the §2 ≤130-word soft budget** because §4 requires all five frozen golden questions carried in full there. Treated the frozen questions as product (CLAUDE.md rule 5, budget-exempt). All other toggles within/near budget.
3. **Cover uses the frozen subtitle as the "one-line promise"** (no separate promise line) + a short drafted eyebrow (`Một chuyến đóng tàu có thật / One real build`). Block A total ≈ 21 words ≤ 35.

**(b) TODO-YEN flags — 22 total, by section:** cover eyebrow ×1 · nine step beats ×9 · nine depth toggles ×9 · Step-3 mock chat ×1 · slipway microcopy ×1 · closing invitation ×1. (Frozen copy carries no flag: title, subtitle, captain reframe, 9 step names, Step-4 caption, Step-7 reassurance, 5 questions, closing blockquote, VI assembly template.)

**(c) Acceptance tests (§9):**
1. Visible layer within budgets; ≤3-min read — PASS (beats ≤45 words; depth collapsed). Note the Step-1 depth over-budget above.
2. Zero forbidden tech terms in the visible layer (`regex`/`JSON`/`schema`/`localStorage`/`data model`) — PASS (`localStorage`/`JSON` appear only in the `<script>`; `file HTML` appears only inside the generated brief, which is product).
3. Frozen copy verbatim & placed — PASS (spot-checked reframe, closing, reassurance, VI template = present).
3a. Writing System — PASS: no banned negation openers; **em-dash count = 1**; no forbidden translated-from-English pattern; sentence lengths visibly varied with fragments (`Thế là xong bến.` `Khớp thì gật. Chưa khớp thì nói.`); three sweeps run.
4. VI/EN toggle, no leakage anywhere — PASS (scripted: EN mode 0 visible `.vi`, VI mode 0 visible `.en`, including form labels & assembled brief).
5. Spec-builder — PASS (scripted: type → `saveSlipway` writes `shipyard-specbuilder-v1`; `restoreSlipway` on load; assemble builds VI+EN brief with the fixed technical block + learner answers; copy uses Clipboard API + textarea fallback, label flips to `Đã chép ✓ / Copied ✓`).
6. Nine `<details>` closed on load; open/close works — PASS (9 total, 0 `open`).
7. No horizontal overflow at 375px; diacritics uncut — PASS by construction (max-width, `pre-wrap`, responsive); worth Yên's eye on a real phone.
8. Rust ≤2/screen; no `#ffffff` outside print; attribution once — PASS (rust: closing blockquote + Step-4 caption; `#fff` only in `@media print`; credit ×1, footer only).
9. Footer link relative + site wording — PASS.
10. Print: toggles open, form hidden — PASS (print CSS forces `.deep-body` open, hides `.langrow/.btnrow/.clearlink/.mapback`).

**(d) Diff = one new file:** `git status` confirms `t0-shipyard.html` is the only added tracked file; no existing page touched; **not deployed, not linked into the map** (linking is a separate decision per §0.2).

**Browser QA done this session:** rendered in the preview pane (this is a `.vi`/`.en` content page like index/L3, so it opens fine — unlike the L4 apps); toggle + details + spec-builder verified via an inspection script.

**Next**
1. Yên's 2-minute inspection (§10): phone-width read; open Step-4's toggle; fill + assemble + copy the spec-builder into a note; toggle VI↔EN twice hunting leakage; read the captain reframe + Step-7 reassurance aloud in VI.
2. Clear the 22 `TODO-YEN` (drafted VI/EN passages).
3. Decide whether/how to link the Shipyard into the map (`t0-archipelago.html` / `index.html`) — deliberately not done.

**Open questions**
- One: where should the Shipyard live in the site's navigation — a landmark on the map, a link from the Harbor, or reachable only from an L3 page? Not linked anywhere yet, by spec.

---

### 28.07.2026 · SPEC-08 (as amended) — Sweep & Ship · Session 10

Scope amended per the RUN-ORDER precedence rule: the sweep now covers the **whole transformed site** (index + t0 + 8×L1 + 8×L2 + 8×L3 + 9×L4 + showcase + shipyard = 36 deployable pages), not just the original 19; word budgets are **soft targets** (light-cut supersedes deep-cut).

**Step 1 — automated sweep (all pages): CLEAN, no fixes needed.**
- `<details>` closed by default: **0 open** across every page. ✓
- Session-4 defect class (accordion markup without CSS): **none** — every page with `class="deep"` markup also has `details.deep` CSS (Ship-Supplement check #4). L3/L4 correctly carry no accordions (Option A = hook only). ✓
- Relative-link integrity: **every `./*.html` target exists**; no broken links. ✓
- No stray absolute URLs beyond Google Fonts + the L4 Claude-artifact links. ✓
- Footer two-liner present on **all 33 tool pages** (mapback ×4 markers each); benefit hook present on **all 33**. ✓
- L2 product-block verifier (`tools/verify-l2.pl all`): **8/8 [PASS]** — Instructions/frame `<pre>` blocks byte-identical to baseline. ✓
- L3/L4 product blocks untouched by the hook edits (additive string only). ✓

**Step 2 — spot-check:** verified during the propagation sessions and this sweep (render + VI↔EN toggle + details + copy). The **9 L4 pages cannot be previewed in the file:// pane** (pre-existing malformed `<head>` artifact block, not caused by any edit) — re-verify live on Vercel after deploy.

**Step 3 — fix batch: EMPTY.** The sweep surfaced no defects.

**Step 4 — DEPLOY MANIFEST** (upload same-name on GitHub web → Vercel auto-redeploys; or covered by the push in the Ship Supplement below). 36 pages, alphabetized:

- [ ] index.html
- [ ] phase2-showcase.html  *(NEW)*
- [ ] t0-shipyard.html  *(NEW)*
- [ ] t1-l1-two-minute-triage.html · t1-l2-weekly-preview-builder.html · t1-l3-focus-guardian.html · t1-l4-energy-ledger.html
- [ ] t2-l1-warm-rewrite.html · t2-l2-difficult-conversation-rehearsal-room.html · t2-l3-conflict-decoder.html · t2-l4-relationship-garden.html
- [ ] t3-l1-which-emotion-is-this.html · t3-l2-self-talk-transcriber.html · t3-l3-emotion-first-aid-kit.html · t3-l4-failure-digestion-station.html
- [ ] t4-l1-my-tarot-friend.html · t4-l2-love-evening-designer.html · t4-l3-my-money-jars.html · t4-l4-futures-wind-tunnel.html
- [ ] t5-l1-mirror-questions.html · t5-l2-values-collision-detector.html · t5-l3-personal-user-manual.html · t5-l4-adjacent-possible-finder.html
- [ ] t6-l1-walk-prompter.html · t6-l2-green-minutes-map.html · t6-l3-seasonal-rythm-guide.html · t6-l4-sit-spot-journal.html
- [ ] t7-l1-feynman-mirror.html · t7-l2-book-to-practice-extractor.html · t7-l3-personal-curriculum.html · t7-l4-unlearning-journal.html
- [ ] t8-l1-constraint-shift-scanner.html · t8-l2-opportunity-radar.html · t8-l3-transferable-capacity-map.html · t8-l4a-disruption-rehearsal-room.html · t8-l4b-rebundle-studio.html

**NOT uploaded/deployed:** `t0-archipelago.html` (unchanged), all SPEC/process `.md`, `TALKING-POINTS.md`, `_before/`, `_snapshots/`, `_writetest.tmp` (now git-ignored), and **`t0-archipelago-living-atlas.html`** — see flag below.

**Ship Supplement results:**
1. **Batched push: DONE.** `git push origin main --tags` succeeded — origin/main now at merge commit `46ffd45`; tag `phase2-structural` pushed. **Note:** the first push was rejected because origin had a commit I lacked — `e90fba2 "Add files via upload"` (Yên deploying index + 8 L1 + 8 L2 via GitHub web). Fetched and checked: **all 17 of those files were byte-identical to local HEAD**, so `git merge origin/main` was **conflict-free** (both sides had made the same change) and lost nothing. No force-push, no history rewrite. Verified on origin: 40 HTML files, all new pages present (shipyard, showcase, L3, L4), the two unvetted `t0-archipelago-*` files + `_writetest.tmp` correctly absent.
2. **Vercel** auto-redeploys from the push (fallback = the manifest above via GitHub web upload).
3. **Sanofi audit** (`grep -ril sanofi *.html`): **zero hits** — nothing to neutralize. Closes the standing open-question #3.
4. **Unstyled `details.deep`:** none (Step-1 result above).
- Secret scan before push: clean (no keys/tokens in any HTML/MD).

**Open `TODO-YEN`: 126 flags across the site** — invisible HTML comments, safe to ship; the drafted VI/EN hooks + how-it-works + shipyard copy await Yên's voice review (per-tier tables logged in the sessions above). Ship policy: flags ship in place, cleared 29.07 morning.

**Two flags for Yên (surfaced, not silently actioned):**
- **Two unvetted files appeared in the working tree** (Dropbox-synced from elsewhere, not created here): **`t0-archipelago-living-atlas.html`** (130 KB) and **`t0-archipelago-illustrated-storybook.html`**. **I did not create or review them, so both are excluded from the commit/push** — they stay local and undeployed until you decide what they are (experimental alternatives to `t0-archipelago.html`?).
- The push makes the **paper trail public** on GitHub (SPEC files, RUN-ORDER, TALKING-POINTS, WRITING-SYSTEM). Consistent with Session 8's decision to track the paper trail; flagging so you can adjust if any of it should stay private.

**Done — Phase 2 whole-site is swept and shippable.** L1·L2·L3·L4 all carry the prompt-first/benefit-hook standard; showcase + shipyard built; sweep clean; pushed for Vercel deploy.

**Next (Yên's phone QA, ~10 min):** walk the lighthouse path Harbor → First Landing → t1 beach → t1-l2 → t1-l3 → t1-l4 → back to map → mark the landmark (the demo walk for 29.07); spot-check one page per tier on a second island; send one test letter; read three VI hooks aloud. Then the final line: **Shipped, 28.07, ready for 29.07.**
