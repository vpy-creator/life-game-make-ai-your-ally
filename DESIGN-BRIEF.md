# DESIGN-BRIEF — Archipelago Phase 2

**Status:** awaiting Gate A approval · **Date:** 27.07.2026
**Locks at Gate A.** Changing anything below afterwards is a written entry in `DECISIONS.md`, never a silent rebuild.

---

## 1. Audience

Two audiences, one site, one link.

- **Sanofi HR team** — professional adults, mixed AI confidence, arriving from a presentation. They judge in 30 seconds whether this is usable at work.
- **Level-up community** — self-directed learners arriving from an invitation post. More curious, equally impatient.

**Design for the nervous beginner in both.** The confident user is served by the same page; the collapsed layers hold everything they want.

## 2. The first five minutes

A nervous beginner opens the link on a phone.

| Minute | What happens | What must be true |
|---|---|---|
| 0:00–0:30 | Lands on Harbor, reads the promise | Understands what this is in one sentence; sees a "start here" path |
| 0:30–1:30 | Taps into the map, picks an island | Choice feels light — 8 islands, no explanation needed to pick |
| 1:30–2:30 | Lands on an L1 page, sees the prompt immediately | Prompt visible within one scroll; copy button obvious |
| 2:30–4:00 | Copies, pastes into their AI, answers one question | Three steps only, stated plainly |
| 4:00–5:00 | Gets a result that resembles the tiny example | Recognises success; feels capable |

**Success signal:** they paste the prompt. Everything on the page serves that one act.

## 3. Page anatomy

### L1 pages (the beach) — 8 files

**Visible on arrival:**

0. **Friction line** — `Bài tập này giúp xử lý hay giảm nhẹ điều gì: … / The friction here: …` — the specific everyday problem this tool clears. Names a felt situation, never a personal failing (*ba việc cùng khẩn, không việc nào rõ*). Drafted VI-first, flagged `TODO-YEN` until cleared. ≤ 12 words
1. **Name + one-line promise** — what you will have in 5 minutes. ≤ 30 words
2. **Dùng ngay / Try it now** — three steps (*copy → paste into your AI → answer its first question*) then the prompt box with copy button. ≤ 60 words + the prompt
3. **One tiny example** — 3–4 lines of real output, so they recognise success. ≤ 80 words
4. **Khi nào dùng / When to use** — 3 bullets. ≤ 45 words

**Collapsed (`<details>`, closed by default):**

5. **Hiểu sâu hơn / Understand it** — anatomy + design notes, merged and halved. ≤ 250 words
6. **Biến nó thành của bạn / Make it yours** — variations + build-your-own, merged. ≤ 180 words
7. **Bánh lái / The rudder** — one short paragraph. ≤ 60 words

### L2 pages (the trail) — 8 files

Same shape, one substitution: step 2 becomes **Dựng trợ lý / Build the assistant** — two short paths (Custom GPT · Claude Project), then the Instructions block with copy button. The blueprint is the product; it keeps full length.

Sections 5–7 collapse identically. "Anatomy of an assistant" folds into *Understand it*. Block 0 (friction line) applies to L2 exactly as to L1.

### Footer — every L1 and L2 page, two lines, above the existing page footer

> VI · `Đã dùng thật rồi? → Quay lại bản đồ và đánh dấu cột mốc này.` — "bản đồ" links `./t0-archipelago.html`
> EN · `Used it for real? → Return to the map and mark this landmark.`

> VI · `Một câu cảm nhận, nếu bạn muốn gửi → [thư]` · EN · `One sentence, if you'd like to send one → [letter]`

Body size, color `--muted`, no box. This closes the marking loop at the point of effort — the site's *I did this* moment, one navigation before the map grants it.

### Harbor (`index.html`) + map intro (`t0-archipelago.html`)

≤ 200 words visible per language. One instruction, stated once: **start on any island's beach (L1)**.

**The First Landing block** sits at the top of Harbor, above everything else — it is the first-visit ribbon and the first win in one element. Copy is frozen; insert verbatim; prompt text is budget-exempt. Container: highlight style (`--amber-pale` bg, 1px `--hair` border, radius 10px).

> **○ LẦN CẬP BỜ ĐẦU TIÊN · 60 GIÂY**
> Khoan đọc tiếp. Chép đoạn dưới đây, dán vào một AI chat bất kỳ, bấm Enter.
> Sáu mươi giây nữa bạn sẽ có một thứ mang về được — rồi hẵng quay lại đọc phần còn lại.
> `[prompt box + nút Chép]`
> Câu này lấy từ Bãi Cát của một hòn đảo trong quần đảo. Còn ba mươi mốt công cụ nữa đang đợi.

> **○ YOUR FIRST LANDING · 60 SECONDS**
> Hold off on reading. Copy the block below, paste it into any AI chat, press Enter.
> Sixty seconds from now you will have something to take home — then come back for the rest.
> `[prompt box + Copy button]`
> This one comes from the Beach of one island in the archipelago. Thirty-one more tools are waiting.

Prompt (VI): `Tôi sẽ kể ra mọi việc đang chiếm chỗ trong đầu tôi lúc này. Hãy hỏi tôi từng câu một cho đến khi tôi kể hết, rồi xếp chúng thành ba nhóm: Làm hôm nay · Hẹn ngày · Buông. Chỉ hỏi thôi, đừng khuyên.`

Prompt (EN): `I'm going to list everything taking up space in my head right now. Ask me one question at a time until I've emptied it out, then sort the list into three groups: Do today · Schedule · Let go. Just ask — no advice.`

The copy button delivers the currently displayed language's prompt; confirmation label (*Đã chép ✓ / Copied ✓*) renders through the same `data-lang` mechanism.

## 4. Word budgets

| Page type | Visible (per language) | Total (per language) | Currently |
|---|---|---|---|
| Harbor / map intro | ≤ 200 | ≤ 500 | ~1,380 / ~4,100 |
| L1 | ≤ 300 | ≤ 750 | ~840–1,940 |
| L2 | ≤ 400 | ≤ 900 | ~1,560–2,960 |

**Prompts and Instruction blocks are exempt.** They are content, not prose — they keep their full length.

**Reading test:** the visible layer reads aloud in ≤ 90 seconds.

## 5. Tone — warm, light touch, length-disciplined

Yen-voice warmth stays. Playfulness enters as **texture, never as volume**.

**Permitted:**

- One light, human line per page — usually in the promise or the tiny example.
- Example outputs written from real life, with real texture (a messy Tuesday, a half-finished chore), rather than sanitised placeholders.
- The archipelago metaphor carried in section names and section marks, already in place.
- Micro-copy with a pulse: "Dán vào. Trả lời một câu. Xong." / "Paste. Answer one question. Done."

**Excluded:**

- Jokes that need setup. Anything requiring a second sentence to land.
- Playfulness inside the prompt blocks — those stay precise.
- Humour that reads as unserious to a Sanofi HR audience. Test: would you show this line to a room of 30 HR professionals?
- English game vocabulary in Vietnamese copy — no "power-up", "epic win", "gameful". The nautical VI register (bờ, đảo, cột mốc, hải đăng, ma sát) already performs every gameful function.
- Villain personification. Name the friction as a felt situation; skip the costume — charming to a Level-up learner, infantilizing to a Sanofi director.

**The discipline:** short is the kindness. Every cut word is a gift to the beginner.

## 6. Style capsule — powder-amber (embedded verbatim, do not re-derive)

```
--ink-deep:#22323e; --ink:#33454f;
--amber:#d99a44; --amber-deep:#b97a1f; --amber-pale:#f7ead4;
--rust:#b56a4a;
--powder:#eaf1f6; --powder-pale:#f6fafc; --mist:#e1ecf1;
--muted:#6b7d88; --hair:#cfdee6;
```

- **Headers:** Playfair Display (700), letter-spacing 0.5px, line-height 1.35
- **Body:** Candara / Segoe UI fallback, 17px mobile / 18.5px ≥768px, line-height 1.85, letter-spacing 0.3px
- **Mono:** JetBrains Mono for prompt blocks
- **Wrap:** max-width 840px, padding 0 20px
- **Section marks:** ○ → ↗ ⟳ · (kept as-is)
- **Eyebrow:** Playfair 12px, letter-spacing 4px, uppercase, amber-deep

## 7. Technical locks

- **File names never change.** All 38 filenames are final.
- **All links relative** (`./file.html`). Nothing to re-link, ever.
- **Language toggle:** `html[data-lang]` + per-span classes, `localStorage` key `lg.harbor.lang`.
- **Class-name inconsistency, resolved:** L1 pages use `.vi` / `.en`; L2 pages use `.lv` / `.le`. **Decision: keep each file's existing convention.** Normalising would touch every span for zero user benefit. New content in an L1 file uses `.vi`/`.en`; new content in an L2 file uses `.lv`/`.le`.
- **L2 files are minified to single lines.** Rewrites replace whole `<section>` blocks by anchor, never by line number.
- **Deploy ritual unchanged:** edit locally → upload same-name file on GitHub web → Vercel auto-redeploys.

## 8. Gate C — per-page QA checklist

- [ ] Prompt visible within one phone scroll; copy button works and confirms in the current language
- [ ] Friction line present, ≤ 12 words per language, situation-framed
- [ ] Footer two-liner present: map-back link + letter invitation
- [ ] Visible word count within budget, both languages
- [ ] All `<details>` closed by default; open/close works on phone
- [ ] No language leakage (no EN in VI mode, none reversed)
- [ ] All links relative; footer map-back present; filename unchanged
- [ ] Visible layer reads aloud in ≤ 90 seconds

---

**Gate A sign-off:** _______________  ·  Date: __________
