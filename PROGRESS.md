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
