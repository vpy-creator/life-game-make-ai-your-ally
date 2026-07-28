# DECISIONS — Archipelago

Append-only. One line per decision, newest at the bottom. A locked decision changes only by a new dated line that says so explicitly.

---

## Inherited from Phase 1 (locked)

- `2026-07-18` — All 38 filenames are final; file names never change again.
- `2026-07-18` — All internal links are relative (`./file.html`). No re-linking, ever.
- `2026-07-18` — Deploy route: edit locally → upload same-name file on GitHub web → Vercel auto-redeploy. URLs stay stable.
- `2026-07-18` — Visual system is powder-amber; bilingual VI/EN with `data-lang` toggle; pages are self-contained.
- `2026-07-18` — Letter form posts to a live Google Sheet; this is the single feedback channel.
- `2026-07-18` — The archipelago metaphor is kept. Participants received it well; the difficulty lives in the page texts.
- `2026-07-18` — SPEC-file habit is kept, now extended with a mandatory word budget.

## Phase 2

- `2026-07-27` — Phase 2 rewrites page content: shorter, beginner-first. Prompt moves to the top; teaching moves behind `<details>`.
- `2026-07-27` — One site, one link, serves both Sanofi HR and the Level-up community.
- `2026-07-27` — Deadline compressed from 3 days to 2. Sanofi HR presentation on 29.07.2026.
- `2026-07-27` — **Scope for the 2-day sprint: 18 pages** — `index.html`, `t0-archipelago.html` intro, 8 × L1, 8 × L2. L3–L4 follow after the presentation.
- `2026-07-27` — **Tone: warm + light touch, plus full length discipline.** Playfulness is texture, never volume. Test for every light line: would you show it to a room of 30 HR professionals?
- `2026-07-27` — Word budgets locked: Harbor/map ≤ 200 visible; L1 ≤ 300 visible / ≤ 750 total; L2 ≤ 400 visible / ≤ 900 total — per language. Prompts and Instruction blocks exempt.
- `2026-07-27` — **Class conventions stay per-file.** L1 uses `.vi`/`.en`, L2 uses `.lv`/`.le`. Normalising was considered and rejected: it touches every span for zero user benefit.
- `2026-07-27` — Beginner test happens the morning of 28.07. Everything is batched today; findings apply as **one propagated fix** across all touched files.
- `2026-07-27` — Presentation deliverable: the live site, plus a standalone before/after showcase page, plus a short talking-points document.
- `2026-07-27` — Production rule: one frozen skeleton; sessions generate content blocks only, inserted by surgical edit. A file is touched once per batch. Unchanged files are never regenerated.
- `2026-07-27` — **Gameful layer adopted (SuperBetter brief).** Order outranks length: the beginner's first act on every page is the prompt, never reading. Explanation is the reward for acting.
- `2026-07-27` — **Block 0 · friction line** on every L1 and L2 page: `Bài tập này giúp xử lý hay giảm nhẹ điều gì: … / The friction here: …` — ≤ 12 words per language, names a felt situation, never a personal failing. Drafted natively in Vietnamese first; every drafted line carries `<!-- TODO-YEN: review -->` until Yên clears it.
- `2026-07-27` — **Harbor gains "Lần Cập Bờ Đầu Tiên / First Landing"** — a 60-second action block above the essay, copy frozen in DESIGN-BRIEF §3. The prompt is the trimmed two-minute-triage prompt; prompt text is budget-exempt. This block *is* the "start here" ribbon — one element, both jobs.
- `2026-07-27` — **Footer two-liner on every tool page:** map-back line (*Đã dùng thật rồi? → Quay lại bản đồ và đánh dấu cột mốc này.*) + one-sentence letter invitation. Closes the marking loop at the point of effort.
- `2026-07-27` — **English game vocabulary stays out of Vietnamese copy.** The established nautical VI register (bờ, đảo, cột mốc, hải đăng, hải trình, vệt sóng, ma sát) carries every gameful function. No "power-up", no "epic win", no villain personification — for Sanofi, name the friction, skip the costume.
- `2026-07-27` — **Re-locked:** no scores, no streaks, no percentages, no accounts. Self-report marking + lighthouse stay the only progress mechanics; the lighthouse stays the only celebratory beat.
- `2026-07-27` — **Deferred past 29.07:** small-tailwinds page (việc nhỏ tiếp sức), sailor-name field, share-to-recruit button, wake-line animation. Each ships only if buildable in one sitting with zero ongoing maintenance.

---

## Change requests

_(A locked decision that needs to change gets a dated entry here, with the reason and what it costs.)_

- `2026-07-28` — **Not a change, a reaffirmation.** Yên reviewed the live `t1-l1` pilot and confirmed the `<details class="deep">` accordion collapsing (decided 27.07, line 19 above) is working exactly as intended — pages read shorter and less intimidating with deep content collapsed. Elevated from a spec-gated component to an always-apply default in `CLAUDE.md` ("Page anatomy rule") so it doesn't need to be re-requested per page. Applies to all 32 tool pages, most of which don't have it yet — rollout continues under the existing batch limit.
- `2026-07-28` — **The accordion pass and the block 0–4 reorder always travel together, per page.** Yên's call: never a page with collapsed deep content but the old top order. Each page transformed gets, in one pass, both the three accordions AND the full visible anatomy (friction line, prompt-first + three steps, output-example slot, when-to-use below the prompt). Recorded in `CLAUDE.md` "Page anatomy rule". Corrects Session 4's earlier accordion-only pass on t2–t5-l1, which are being completed to the full standard.
- `2026-07-28` — **Adding accordions requires adding their CSS.** A `<details class="deep">` with no `details.deep` rules renders as an unstyled native disclosure and does not match the pilot. The `details.deep` block (+ `.friction-line`, `.try-steps`) must be appended to each page's main `<style>` whenever the accordions are added. Session 4's first accordion pass on t2–t5-l1 shipped the markup without the CSS — a defect, now fixed.

- `2026-07-28` — **Light cut supersedes deep cut for the L1 tier (SPEC-04).** From the 28.07 beginner test, Yên's call after reading a live L1: the deep cut to `≤ 300 visible / ≤ 750 total` is *risky* — it threatens the readability that complete sentences and double-word adjectives give beginners. SPEC-04 becomes a **light cut**: keep complete sentences and the warm double-word phrasing; use direct-framing discipline to trim only unnecessary expression (filler, restatement, throat-clearing). Word budgets drop from hard ceilings to soft targets. A true deep cut, if ever needed, is a separate later decision.
- `2026-07-28` — **The friction line grows from a label into a benefit hook.** Supersedes the 27.07 `≤ 12 words per language` cap on Block 0. Yên: the `Bài tập này giúp xử lý hay giảm nhẹ điều gì:` opener is the page's strongest hook — it earns more words. Block 0 becomes a 1–2 sentence benefit statement: name the felt situation, then the concrete relief the tool delivers. Budget-exempt like a prompt; still drafted natively in VI, still `TODO-YEN` until cleared. Register rules (felt situation, never a personal failing; nautical-plain; no game jargon) all hold.
- `2026-07-28` — **Reaffirmation (beginner test):** the Block 0–4 reorder (prompt-first) reads correctly to a real beginner — "the reorder really makes sense." No change; the anatomy stays frozen.

## Phase 2 — 28.07.2026 evening (the all-night sprint)

- `2026-07-28` — **Scope extended: Phase 2 completes tonight.** All 34 in-scope pages (L1 done + 8 L2 + 8 L3 + 8 L4 + t0 intro) plus showcase, talking points, sweep, push, deploy — sequenced by RUN-ORDER-TONIGHT.md. Cut lines defined there; any stopping point ships coherent.
- `2026-07-28` — **Precedence: the 28.07 change requests amend SPEC-04–08.** Where a pre-test spec conflicts with light-cut-supersedes-deep-cut, the budget-exempt benefit hook, or the coupled accordion+reorder rule, the change request wins. Amendments applied are noted in PROGRESS.md per session.
- `2026-07-28` — **L3/L4 accordion mapping decided** (closes the Session-6 open question): teaching/theory/design → *Hiểu sâu hơn*; variations/customization/build-your-own → *Biến nó thành của bạn*; repair/troubleshooting/limits → *Bánh lái*. Absent content type = no accordion; one or two accordions is a correct outcome. Operational setup sections stay visible — they belong to the action path. Full rules in SPEC-09 §1.
- `2026-07-28` — **L3/L4 pilots are t1-l3 + t1-l4, Opus, one combined gate.** On approval the pair freezes as the tier templates; SPEC-10 propagates in four level-pure sessions. This keeps the t1 island the canonical full ladder: Harbor First Landing → t1 beach → t1-l4.
- `2026-07-28` — **L2/L3/L4 inherit the beginner-test standard from birth:** benefit hook + light cut + coupled anatomy applied in one pass per page — no page ever exists in a half-state.
- `2026-07-28` — **Three-steps block gets a level variant.** L1/L2: copy → paste into your AI → answer its first question. L3/L4: written from each page's own setup text (create assistant / paste as instructions / open with the first line). Drafted natively in VI, TODO-YEN until cleared.
- `2026-07-28` — **Ship policy tonight: TODO-YEN flags deploy.** They are HTML comments, invisible live. Yên clears them the morning of 29.07 from the consolidated tables in PROGRESS.md.
- `2026-07-28` — **The deferred git push happens tonight** as the batched push (Session-8 intent): `git push origin main --tags` at RUN-ORDER session 10, carrying `phase2-structural` + all sprint commits.
- `2026-07-28` — **Showcase (SPEC-07 amended):** one L1 before/after pair PLUS a one-screen "the path for the rest" panel — reframed tonight from roadmap to *shipped*: the full ladder is live.
- `2026-07-28` — **The L2 "improve this GPT" footers survive unchanged** (open question closed by working rule; see SPEC-10 §L2 fallback).
- `2026-07-28` — **L3/L4 template refinement: callout-less pages get a short visible how-it-works line.** From Yên's Session-A review: where an L3/L4 page has *no* existing "how-it-works" callout (e.g. t3-l3), do **not** let the benefit hook carry the mechanics — **add a short visible how-it-works callout** (the tier's `.callout` + `howTitle`/`howBody` pattern, plus its CSS if the page lacks it) so the hook stays pure felt-situation/relief framing and the intro/mechanics stay distinct. Pages that already have a clear callout are left as-is (light-cut rule). Applied to t3-l3; standing rule for Sessions B–D. Also from the same review: **expand terse how-it-works copy for first-read clarity** (a newbie must understand on first read) — never inflate copy that already reads clearly.
- `2026-07-28` — **L3/L4 are interactive apps, not documents — Option A chosen.** SPEC-09 Step-0 recon found both pilots (t1-l3, t1-l4) are single-page JS apps rendered from a `STRINGS` object via `[data-s]`, with a screen state-machine (S1–S5), **no prose sections and no copy-paste product block.** The L1/L2 coupled anatomy (prompt-first reorder + three accordions + copy-paste three-steps) is therefore *inapplicable*, not merely hard. Yên chose **Option A: the app-fit minimal template** — the L3/L4 standard is **(1)** a Block-0 benefit hook added to the S1 welcome screen (new `hook` key in `STRINGS` vi+en + one `[data-s]` node above the title) and **(2)** the footer two-liner (already present on both). No reorder (the flow *is* the order), no accordions (SPEC-09 Step-1 rule: absent content type gets none — never invent), no copy-paste steps (no instruction block exists). This freezes as the L3/L4 template; SPEC-10 adds one hook per page. Supersedes SPEC-09's assumption of a copyable Instruction "product block" for the L3/L4 tier.
