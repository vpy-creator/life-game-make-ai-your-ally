# SPEC-11 — The Shipyard (Xưởng Đóng Tàu)
## A guide page: how an L3 tool is born, from first intention to launch day

**Date:** 28.07.2026
**Executor:** Claude Code, working inside `…/ARCHIPELAGO-Git folder/life-game-make-ai-your-ally/`
**Recommended model:** Opus-class. One page, high blast radius (it teaches the method the whole site rests on).
**Output:** exactly one new file, `t0-shipyard.html`. Touch no other file.

---

## 0. How to run this spec

1. Before writing anything, read `index.html` and `t0-archipelago.html` in the repo root. Mirror their language-toggle mechanism (body classes, localStorage key, button markup) and their footer link-back convention exactly. Site conventions beat anything in this spec if they conflict on mechanics.
2. Build the complete page in one pass, then STOP and hand back for inspection. Do not deploy, do not edit other pages, do not add the page to any index — linking it into the map is a separate decision.
3. End with the hand-back report defined in §9.

---

## 1. What this page is and why it exists

The course promised: *show the learner a real creation first, then guide them to do the same.* This page delivers both halves in one scroll:

- **The true story (visible layer):** the nine steps Yên actually walked to create a real artifact ("Floor care card sets"), told as a shipyard voyage — from first conversation to QR code.
- **The depth (collapsed layer):** at each step, a `<details>` toggle holds the design intelligence — what to think about, what to inspect before saying yes.
- **The doing (interactive):** a five-question spec-builder that assembles the learner's own ready-to-paste brief for Claude Code.

**Audience:** a smart, non-technical adult (Sanofi HR, Level-up community). They will never write code. They will *commission* tools.

**Central reframe (governs all copy):** the learner is the one commissioning the boat; Claude is the shipyard. Their skill is knowing what the boat must carry, watching the build, and asking for changes. Every sentence on this page must be readable by someone who has never seen HTML. The words "regex", "JSON", "schema", "localStorage", "data model" are forbidden in the visible layer; inside `<details>` layers, only plain-language equivalents ("bộ nhớ của công cụ", "thực đơn để chọn", "quy tắc tự động").

---

## 2. Page architecture and word budgets

Follows the site's beginner-first anatomy: story visible, depth collapsed, everything budgeted. Budgets are per language.

| # | Block | Visible? | Budget |
|---|-------|----------|--------|
| A | Cover: eyebrow, title, one-line promise | visible | ≤ 35 words |
| B | The captain reframe | visible | ≤ 60 words |
| C | Voyage timeline: 9 steps, each = story beat + collapsed depth | beats visible, depth collapsed | beat ≤ 45 words each; depth ≤ 130 words each |
| D | Spec-builder: "Ụ tàu của bạn / Your slipway" | visible (form) | microcopy ≤ 180 words total |
| E | Closing: tools that teach, invitation | visible | ≤ 70 words |
| F | Footer: link back to map + credit | visible | fixed |

Reading the visible layer aloud takes ≤ 3 minutes. All `<details>` closed by default.

---

## 3. Frozen copy (use verbatim; Yên's voice, do not "improve")

**Title:** VI `Xưởng Đóng Tàu` · EN `The Shipyard`
**Subtitle:** VI `Cách một công cụ L3 ra đời, từ ý định đầu tiên đến ngày hạ thủy` · EN `How an L3 tool comes to life, from first intention to launch day`

**Block B, the captain reframe:**
- VI: `Bạn là người đặt đóng con tàu. Claude là xưởng. Bạn không cần biết đóng ván. Bạn cần biết con tàu này chở gì, cho ai, và đi đâu. Trang này kể lại một chuyến đóng tàu thật, đủ chín bước. Rồi đến lượt bạn.`
- EN: `You are the one commissioning the boat. Claude is the shipyard. You never need to cut a plank. You need to know what this boat carries, for whom, and where it sails. This page retells one real build, all nine steps. Then it is your turn.`

**The nine step names (timeline labels):**

| # | VI | EN |
|---|----|----|
| 1 | Trò chuyện để nhìn rõ ý định | Talk until the intention is clear |
| 2 | Dọn bến cho Claude Code | Prepare the dock |
| 3 | Xưởng bắt đầu đóng | The yard starts building |
| 4 | Duyệt từng bước | Approve step by step |
| 5 | Quyết định lại giữa chừng | Decide again mid-build |
| 6 | Chạy thử nhiều vòng | Sea trials |
| 7 | Tự tay sửa câu chữ | Fix the wording yourself |
| 8 | Hạ thủy | Launch day |
| 9 | Kể lại chuyến đi | Tell the story |

**Emotional beats (place exactly where indicated in §4):**
- Step 4 caption: VI `Thận trọng: duyệt mỗi lần.` · EN `Careful: review every step before you approve.`
- Step 7 reassurance: VI `Mở file ra thấy toàn mã lệnh? Bình tĩnh. Bạn chỉ cần tìm đúng dòng chữ muốn sửa, sửa, rồi Ctrl + S.` · EN `You open the file and see a wall of code? Stay calm. Find the exact line of text you want to change, change it, press Ctrl + S.`

**The five design questions (heart of the page; frozen):**
1. VI `Khi hình dung công cụ này đang giúp bạn, nó đang âm thầm làm gì cho bạn?` · EN `When you picture this tool helping you, what is it quietly doing for you?`
2. VI `Công cụ này cần nhớ gì về bạn giữa những lần dùng?` · EN `What should this tool remember about you between visits?`
3. VI `Ở ô trống nào bạn sẽ đứng hình? Hãy đặt một thực đơn ở đó.` · EN `At which blank box would you freeze? Put a menu there.`
4. VI `Quy tắc nào công cụ này tuyệt đối phải giữ giúp bạn?` · EN `What is the one rule this tool must never let you break?`
5. VI `Sau mười lần dùng, bạn muốn nó cho bạn thấy mẫu hình nào về chính mình?` · EN `After ten uses, what pattern about yourself should it show you?`

**Closing line (Block E, as blockquote):**
- VI: `Công cụ L3 tốt nhất là công cụ mà sau một năm, bạn không cần nữa: bạn đã trở thành công cụ.`
- EN: `The best L3 tool is the one you no longer need after a year: you have become the tool.`

All other copy: you draft it, in both languages, following the Writing System in §3B, and flag every drafted VI passage with an HTML comment `<!-- TODO-YEN: review -->` so Yên can inspect voice.

---

## 3B. WRITING SYSTEM — Vietnamese quality (READ THIS BEFORE DRAFTING A SINGLE SENTENCE)

This section exists because generic AI Vietnamese fails this author every time: sentences all the same medium length, blunt, correct, breathless, every clause a full subject-verb-object, polite and dead. Frozen copy in §3 is already in her voice; leave it verbatim. Everything you draft (step beats, all nine depth toggles, form microcopy, closing) must pass the rules below. This capsule is self-contained; follow it without any other reference.

### Who is writing, and to whom
The voice is a companion who walked this road a little ahead, sitting beside the reader with a map and a lantern, never lecturing from a podium. The reader is intelligent, practical, busy, eager to learn. Warm, plain, unhurried. Address: `tôi` for the guide's voice, `bạn` for the reader. The audience is professional (Sanofi HR, a learning community), so warmth stays composed: spoken rhythm without slang overload.

### Register by block
- Step beats and the captain reframe and the closing invitation: the **companion register** — walking-beside warmth, a light hand, an occasional rhetorical question thrown to the reader.
- The nine depth toggles: the **explainer register** — clear, grounded, teaching to the root, one notch lighter than a printed book (shorter paragraphs, no lecture).
- A block may shift register between its beat and its toggle. That shift is correct; she writes that way.

### The rhythm law (this is the fix for blunt, choppy Vietnamese)
1. Vary sentence length deliberately. A short punch, then a longer breathing sentence that carries the reader forward, then a fragment. Equal-length sentences in a row are the machine fingerprint; break them.
2. Sentence fragments without a subject are welcome where they land: `Bình tĩnh.` `Thế là xong bến.` `Đến lượt bạn.`
3. Use `...` (ellipsis) to let a thought hang and invite the reader to finish it. Use it for real, use it often.
4. Use end particles as the breath of the voice, dosed for a composed audience: `nhé`, `nha`, `nhỉ`, `đấy`, `thôi`, `đâu`. One or two per short passage, not every line.
5. Throw the reader a real question sometimes: `Bạn thấy quen không?` `Vậy con tàu của bạn chở gì?`
6. One apt, vivid word beats ten safe ones. Reach for warm, concrete verbs (`loay hoay`, `rón rén`, `thong thả`, `trồi lên`, `đâm ra bối rối`) over flat correctness.
7. Prefer flowing prose for anything with feeling in it. Reserve bullet lists for genuine lists (a checklist, steps), and let explanation and reassurance move as prose.

### Direct framing (positive-first, hard rule)
Open every passage with the true, useful, living statement. State what a thing IS. Ban these openers and rewrite them positively:
- `Câu hỏi không phải là…`, `Vấn đề không nằm ở…`
- `Đây không phải chuyện…`, `Đây không đơn giản là…`
- `Đừng nghĩ rằng…`, `Đừng hiểu lầm…`
- `Không phải X mà là Y`, `Thay vì X, hãy Y` (when X is only there to be knocked down)
- `Nghe có vẻ X, nhưng thực ra Y`
- any sentence starting with `Không`, `Chẳng`, `Đừng`
- restating the reader's question before answering it

Polarity contrast (`X, chứ không phải Y`) is allowed once in the whole page, only when the opposite genuinely carries meaning, positive half first. Functional negations needed for safety or precision (a warning about losing data, a rule the tool must enforce) are fine: write them once, plainly, move on.

### The em-dash rule
Vietnamese copy is written WITHOUT `—`. Hard ceiling: one for the entire page, and only when every other mark falls short. Replace, in priority order: comma → colon → split into two sentences → `...` → parentheses. A string like `A — B — C` inside one sentence is the machine fingerprint; rewrite it immediately. The short hyphen `-` for bullet markers is fine.

### Forbidden "translated-from-English" patterns (delete on sight, rewrite)
- Textbook openers: `Trong cuộc sống hiện đại ngày nay…`, `Trong thế giới đầy biến động…`, `Chào mừng bạn đến với…`
- Worn frames: `Điều quan trọng cần lưu ý là…`, `Hãy nhớ rằng…`, `Có thể nói rằng…`, `Về cơ bản…`
- `một cách` + adjective chains (`một cách hiệu quả`, `một cách sâu sắc`): find a real adverb or rewrite the sentence.
- `không chỉ… mà còn…` repeated across a passage.
- Machine calques: `tối ưu hóa trải nghiệm`, `nâng tầm bản thân`, `phiên bản tốt nhất của chính mình`, `hành trình chữa lành` as a slogan.
- Brochure invitations: `Hãy cùng nhau khám phá…!`. Her invitations have a scene, a place, a game in them.
- Circular summaries: `Tóm lại, …` that repeats the opening. Close with an invitation, a question, or one resonant line.
- Emoji sprinkled through the text. Use none here; the symbol set in §8 carries all the marks.

### English quality (the guide is bilingual)
Same care: warm, plain, varied rhythm, zero jargon on the surface. Short sentences mixed with longer ones. No `—` spam (same one-per-page discipline). No "in today's fast-paced world" openers. The English reads like a calm, capable person talking, not a manual.

### Gold standard — a before/after so you can see the target

Blunt machine Vietnamese (REJECT):
> `Bước này rất quan trọng. Bạn cần kiểm tra kỹ. Claude sẽ làm việc theo từng bước. Bạn phải duyệt mỗi bước một cách cẩn thận.`

In-voice Vietnamese (TARGET):
> `Đây là chỗ bạn cầm lái. Claude đóng từng mảnh ván và kể cho bạn nghe nó đang làm gì... bạn đọc lời kể ấy, gật hoặc lắc. Chưa yên tâm thì cứ nói thẳng, nói bằng lời thường của bạn. Con tàu là của bạn mà.`

Notice what changed: varied lengths, a fragment, an ellipsis that breathes, one image (`cầm lái`, `mảnh ván`) doing the work, a particle (`mà`) at the close, and the reader kept in the driver's seat.

### Final read-aloud test (run on every drafted passage before flagging TODO-YEN)
Read it out loud. If it sounds like "correct AI Vietnamese" — even, polite, every sentence a full clause, no breath, no surprise — it fails. Rewrite until you hear a person talking. Three sweeps before you finish: (1) scan for the banned negation openers, (2) count `—` (ceiling: one), (3) scan the forbidden-pattern list above.

---

## 4. Block C in detail — the nine steps

Each step renders as: number badge + step name (visible) + one story beat from the real Floor-care build (visible, ≤ 45 words) + one `<details>` toggle (collapsed). Content per step:

**Step 1 — Talk until the intention is clear.**
Beat: in Claude chat (not Code), Yên brainstormed the first intention, researched the topic, decided the artifact's type and depth, and finished with a spec file ready to hand over.
Depth toggle `Năm câu hỏi vàng / The five golden questions`: the five frozen questions from §3, each with one sentence of plain explanation. Add the menu principle in one sentence: a menu wide enough to find yourself in, narrow enough not to drown in. Close with: your answers become the spec; the spec-builder below assembles it for you.

**Step 2 — Prepare the dock.**
Beat: create one folder named after the tool; put in it the spec file, the research file, any images; give Claude Code permission to work in that folder; paste the spec as the first message.
Depth toggle: why one folder matters (everything in one place, nothing lost, easy to start again); what "give permission" looks like the first time.

**Step 3 — The yard starts building.**
Beat: Claude Code works in steps and narrates what it does.
Depth toggle: what a work-step looks like; you are allowed to understand nothing of the code and everything of the narration; judge the narration, ignore the code.
Include one **mock conversation panel** (see §6) recreating this moment: one Claude message proposing a step, one Yên reply approving.

**Step 4 — Approve step by step.**
Beat + frozen caption `Thận trọng: duyệt mỗi lần.`
Depth toggle `Nhìn gì trước khi gật đầu / What to look at before you nod`: a 4-item checklist — does the narration match what I asked; is it touching only my folder; is it inventing content that should be mine (my words, my lists); did it ask me when unsure. If any answer worries you, say so in plain language; Claude adjusts.

**Step 5 — Decide again mid-build.**
Beat: new questions surface mid-build; Yên went back to Claude chat to think, then returned to Code with decisions: colors, Vietnamese-friendly Google fonts (Playfair Display for headers, Candara for body), how saving should work.
Depth toggle: chat is for thinking, Code is for building; commuting between them is the normal rhythm, never a failure.

**Step 6 — Sea trials.**
Beat: test, find issues, ask for fixes, test again; several rounds.
Depth toggle `Danh sách chạy thử / The trial checklist`: open on your phone; press every button; type Vietnamese with full diacritics; close the file, reopen, check your entries survived; hand it to one person who knows nothing and watch their first five minutes in silence.

**Step 7 — Fix the wording yourself.**
Beat + frozen reassurance from §3.
Depth toggle: open the file in any text editor; change only words between `>` and `<`; save with Ctrl + S; refresh the browser to see it. Your first direct touch of the boat, and the moment it starts becoming yours.

**Step 8 — Launch day.**
Beat: two routes. Route one, share the file itself: send the .html, the person saves it in an easy-to-find folder, opens it in their browser (data then lives in that browser). Route two, make it a small website with Netlify, then create a QR code (Canva has a QR app) so anyone can reach it by camera.
Depth toggle: choosing between routes — private personal tool: file. Tool for a group or workshop: Netlify + QR. One caution, phrased gently: with the file route, browser data stays on that one device in that one browser; keep using the same one.

**Step 9 — Tell the story.**
Beat: Yên described the process, showed it to others, and that became this page.
Depth toggle: describing what you made in your own words is the final test of understanding, and the moment your tool becomes teachable to others. Invite: when your tool floats, tell the story via the letter on the map.

---

## 5. Block D — the spec-builder ("Ụ tàu của bạn / Your slipway")

An interactive form that turns the five answers into a ready-to-paste brief.

**Fields (all plain text, generous height, labels = the five frozen questions):**
1. `toolName` — single line, own label: VI `Tên công cụ của bạn` / EN `Your tool's name`
2. `q1_promise` — textarea
3. `q2_memory` — textarea
4. `q3_menus` — textarea, helper text: list the choices you want offered, or write `Claude đề xuất, tôi duyệt` ("Claude proposes, I approve")
5. `q4_rule` — textarea
6. `q5_pattern` — textarea

**Behavior:**
- Autosave every field to localStorage (key `shipyard-specbuilder-v1`) on input; restore on load. Add a small `Xoá và làm lại / Clear and restart` link with a confirm dialog.
- One primary button `Ghép bản đặt tàu / Assemble my brief`. On click, render the assembled brief in a read-only panel with a `Sao chép / Copy` button (Clipboard API with textarea-select fallback; button text flips to `Đã chép ✓ / Copied ✓` for 2 seconds).
- Fields respect the active language for labels; the learner's own answers are inserted as typed.

**Assembly template (VI shown; produce EN template too, chosen by active language):**

```
Hãy dựng cho tôi một công cụ dạng một file HTML duy nhất, tên là: {toolName}.

ĐIỀU CÔNG CỤ ÂM THẦM LÀM CHO TÔI:
{q1_promise}

CÔNG CỤ CẦN NHỚ GIỮA NHỮNG LẦN DÙNG:
{q2_memory}

NHỮNG CHỖ CẦN CÓ THỰC ĐƠN ĐỂ CHỌN (thay cho ô trống):
{q3_menus}

QUY TẮC CÔNG CỤ PHẢI GIỮ GIÚP TÔI:
{q4_rule}

SAU NHIỀU LẦN DÙNG, CÔNG CỤ CHO TÔI THẤY:
{q5_pattern}

YÊU CẦU KỸ THUẬT CỐ ĐỊNH:
- Một file HTML duy nhất, mở được bằng trình duyệt, dùng được trên điện thoại.
- Mọi dữ liệu lưu ngay trong trình duyệt của tôi; hoạt động không cần mạng; tuyệt đối riêng tư.
- Chữ tiếng Việt hiển thị đẹp, dấu không bị cắt.
- Có nút xuất dữ liệu ra file để tôi tự sao lưu.
- Làm từng bước và giải thích bằng lời thường; khi phân vân, hỏi tôi trước khi quyết.
- Sau khi dựng xong, cho tôi biết những chỗ bạn tự quyết khác với bản đặt tàu này, và vì sao.
```

The fixed technical block is part of the template, always appended, never editable — it silently carries the L3 constraints (single file, offline, private, bilingual-quality Vietnamese, backup export, step-wise narration, divergence report) so the learner gets an expert-grade brief without meeting a single technical term.

---

## 6. Styled recreations (no image files)

Two visual components stand in for the original slide screenshots. Self-contained, CSS only:

- **Mock chat panel** (used in Step 3): rounded container, two message bubbles. Claude bubble: bg `#f6fafc`, 1px `#cfdee6` border, small label `Claude Code` in muted; Yên bubble: bg `#f7ead4`, right-aligned, small label `Bạn / You`. Monospace is forbidden; these show narration, never code.
- **Mock screen frame** (used in Step 8): a thin browser-like frame (top bar with three muted dots, `#e1ecf1`) around a miniature abstract page (a few powder/amber blocks suggesting a tool's screen). Decorative, `aria-hidden="true"`.

Keep both light and quiet; they illustrate, the text teaches.

---

## 7. Technical constraints

- One file: `t0-shipyard.html`. Everything inline. No external dependency except the Google Fonts link.
- Bilingual VI/EN via the site's existing toggle mechanism (read it from `t0-archipelago.html` and reuse exactly: same class scheme, same localStorage key family, same button placement).
- All links relative. Footer contains the site's standard link back to `./t0-archipelago.html` (mirror wording from existing pages).
- No analytics, no network calls at runtime.
- `<details>`/`<summary>` for all depth toggles, closed by default, summary row ≥ 44px touch target.
- Print stylesheet: toggles print open, form and buttons hidden, white background allowed in print only.
- Default language: VI.

---

## 8. Visual System: powder-amber v1

PALETTE (exact hex, no substitutions):
- Background: #eaf1f6 (main) · #f6fafc (cover/light sections) · #e1ecf1 (callout boxes)
- Text: #22323e (headings) · #33454f (body) · #6b7d88 (captions/muted)
- Primary accent: #d99a44 (amber — lines, symbols, labels, primary buttons; repeat freely)
- Deep accent: #b97a1f (amber-deep — small labels, drop caps, text-on-pale)
- Highlight box bg: #f7ead4 (amber-pale)
- Rare accent: #b56a4a (rust — maximum 2 uses per screen; blockquotes, one emphasis moment)
- Hairlines/borders: #cfdee6
- NEVER pure white #ffffff. NEVER dark/black sections. NEVER blue/purple/neon accents.

TYPOGRAPHY:
- Headings: 'Playfair Display' (Google Fonts), fallback Georgia serif. letter-spacing 0.5px, line-height 1.35, weight ≤ 700.
- Body: 'Candara', fallback 'Segoe UI', sans-serif. 18.5px desktop / 17px mobile, line-height ≥ 1.8 (Vietnamese diacritics need it), letter-spacing 0.3px.
- Load: https://fonts.googleapis.com/css2?family=Playfair+Display:ital,wght@0,400;0,500;0,700;1,400;1,500&display=swap
- Vietnamese: never font-weight 800–900; add font-feature-settings:"ss01" on headings.

SYMBOLS (text characters, not emoji): ○ opening · → step/progress · ↗ insight · ⟳ review/closing · divider "— · —" letter-spaced 10px, colored #d99a44.

COMPONENTS:
- Eyebrow label: Playfair, 12px, letter-spacing 5px, uppercase, #b97a1f
- Callout (concept): bg #e1ecf1, border-left 3px #d99a44, radius 0 6px 6px 0
- Highlight (practice/action): bg #f7ead4, 1px border #cfdee6, radius 10px
- Blockquote: border-left 3px #b56a4a, bg #f6fafc (counts toward rust limit)
- Buttons: min-height 48px, radius 9px; primary = bg #d99a44, text #f6fafc, hover #b97a1f
- Cards/panels: bg #f6fafc or #e1ecf1, 1px #cfdee6 border, radius 10px
- Attribution footer (mandatory, once): centered, 12px, color #6b7d88, top border 1px #cfdee6, margin-top 2rem — text "Vũ Phi Yên & Claude AI". NEVER in the header/eyebrow/cover — footer only, quiet.

RESPONSIVE (mandatory):
- Mobile-first from 375px; breakpoints 768px, 1024px; desktop content max-width 840–960px centered
- Touch targets ≥ 44×44px; no horizontal overflow at 375px; inputs font-size ≥ 16px (prevents iOS zoom)
- Grids collapse to 1 column < 768px; respect prefers-reduced-motion
- Print stylesheet: white bg allowed in print only, page-break-inside: avoid on cards/boxes

FEEL: bright well-lit workspace on a calm morning — clear, warm-professional, unhurried. Flat colors, no gradients, no shadows heavier than 0 2px 8px rgba(34,50,62,.06).

Timeline treatment for the nine steps: number badges as circles, 1.5px amber border, Playfair numerals, a thin vertical hairline connecting badges on desktop; badges left-aligned above content on mobile.

---

## 9. Acceptance tests and hand-back report

Before handing back, verify each item and report pass/fail:

1. Visible layer per language within budgets (§2); reading it aloud ≤ 3 minutes.
2. Zero forbidden technical terms in the visible layer; only plain-language equivalents inside toggles.
3. All frozen copy from §3 appears verbatim, correctly placed.
3a. Writing System (§3B) passes on every drafted passage, VI and EN: no banned negation openers; `—` count ≤ 1 for the whole page; no forbidden translated-from-English pattern present; sentence lengths visibly varied (no run of equal-length full-clause sentences); the read-aloud test passes. State the `—` count and confirm the three sweeps in the report.
4. VI/EN toggle: no leakage either direction anywhere, including form labels, button states, assembled brief.
5. Spec-builder: type in all fields → refresh → answers survive. Assemble → copy → paste elsewhere → text complete, fixed technical block present, learner answers intact.
6. All nine `<details>` closed on load; each opens and closes by touch at 375px.
7. No horizontal overflow at 375px with Vietnamese text; diacritics uncut in all headings.
8. Rust color ≤ 2 uses per screen; no #ffffff outside print; attribution footer present once.
9. Footer link back to the map is relative and matches site wording.
10. Print preview: toggles open, form hidden, no broken boxes.

**Hand-back report:** list (a) every place you decided differently from this spec and why, (b) every `TODO-YEN` flag count by section, (c) the acceptance-test results, (d) nothing else touched — confirm the diff is one new file.

---

## 10. Yên's 2-minute inspection checklist (for her, after hand-back)

- Phone width: seconds until the first step beat is readable?
- Open Step 4's toggle. Does the "before you nod" checklist sound like you?
- Fill the spec-builder with a throwaway idea, assemble, copy, paste into a note. Would this brief make you proud to send?
- Toggle VI ↔ EN twice, scroll full page, hunt for leakage.
- Read the captain reframe and Step 7's reassurance aloud in Vietnamese. Your voice, or a translation's?
