# SPEC-01 · Pilot Reorder — `t1-l1-two-minute-triage.html`

**Goal:** produce the first inspectable Phase-2 page. Reorder one L1 tool page into the frozen beginner-first anatomy. Reordering, wrapping, and two tiny additions only — no prose rewriting in this spec.
**Files touched:** exactly one — `t1-l1-two-minute-triage.html`. Plus `PROGRESS.md`.
**Prerequisite:** read `CLAUDE.md` in full. Its five iron rules and QA checklist apply.

---

## Step 0 — Read before cutting

Open the file. Map its current structure: identify the 8 content sections, locate the copy-paste prompt (currently around section 3), and identify the exact language-toggle mechanism (classes / data attributes / paired elements). Write a 5-line structural summary into PROGRESS.md before editing. If the toggle pattern is ambiguous, stop and log the question.

## Step 1 — Target anatomy (block order is locked)

Rearrange the page's existing content into this order. Move blocks; do not rewrite their sentences.

**Visible on arrival:**

0. **Friction line** (NEW — the only new prose in this spec)
   - Format: `<p class="friction-line">Bài tập này giúp xử lý hay giảm nhẹ điều gì: … / The friction here: …</p>` rendered through the page's VI/EN mechanism.
   - Content for this page (approved): VI `Bài tập này giúp xử lý hay giảm nhẹ điều gì: đầu quá đầy để bắt đầu bất cứ việc gì.` · EN `The friction here: a head too full to start anything.`
1. **Tool name + existing one-line promise** (the current title block, moved intact).
2. **Dùng ngay / Try it now** — the prompt in a `.prompt-box` with `id="promptText1"` on the prompt text element, a `.prompt-copy` button, and above it exactly three steps drawn from the page's existing instructions, compressed to their shortest existing sentences: *chép → dán vào AI của bạn → trả lời câu hỏi đầu tiên / copy → paste into your AI → answer its first question*. The prompt text itself is untouched, character for character.
3. **One tiny example of the output** — if the page already contains an example, move its shortest 3–4 lines here. If none exists, insert `<!-- TODO-YEN: example needed -->` and leave the slot empty.
4. **Khi nào dùng / When to use** — if the page has a use-cases section, move its first three bullets here intact. Otherwise `<!-- TODO-YEN: 3 bullets needed -->`.

**Collapsed (`<details class="deep">`, all closed by default):**

5. `<summary>Hiểu sâu hơn / Understand it</summary>` — the existing anatomy + design-notes sections, moved intact into `.deep-body`.
6. `<summary>Biến nó thành của bạn / Make it yours</summary>` — the existing variations + build-your-own sections, moved intact.
7. `<summary>Bánh lái / The rudder</summary>` — the existing rudder section, moved intact.

Any existing content that fits none of these blocks: move it to the end of block 5's `.deep-body` and flag `<!-- TODO-YEN: homeless content -->`. Delete nothing.

## Step 2 — Footer (NEW — two lines, both languages)

Immediately above the existing page footer:

> VI: `Đã dùng thật rồi? → Quay lại bản đồ và đánh dấu cột mốc này.` — "bản đồ" links relatively to `./t0-archipelago.html`.
> EN: `Used it for real? → Return to the map and mark this landmark.`

> VI: `Một câu cảm nhận, nếu bạn muốn gửi →` linking to the site's existing letter page/form (find its relative path from the current footer or the Harbor).
> EN: `One sentence, if you'd like to send one →`

Style: body text size, color `#6b7d88`, no box.

## Step 3 — CSS and script

Append the `/* Phase-2 additions */` CSS block and the copy-button script from CLAUDE.md at the end of the page's existing `<style>` and before `</body>` respectively. Wire the "done" label into the page's language mechanism.

## Step 4 — Verify

Run the full CLAUDE.md QA checklist. Then run `git diff --stat` and confirm exactly one HTML file changed. Serve locally (`python3 -m http.server`) and check the page at 375px width: the prompt box must sit within the first screenful.

## Step 5 — Hand back for inspection

Append to PROGRESS.md and report to Yên:
1. The structural summary from Step 0.
2. A before/after outline (old section order → new block order).
3. Every `TODO-YEN` flag, listed.
4. Confirmation that prompt text is byte-identical (quote its first and last line).
5. One screenshot-equivalent description of the first viewport at phone width.

**Stop here. Do not proceed to other pages. SPEC-02 runs only after Yên approves this page.**
