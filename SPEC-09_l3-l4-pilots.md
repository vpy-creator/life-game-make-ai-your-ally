# SPEC-09 · Pilots — t1-l3 and t1-l4 (the fourth mechanism, mapped and templated)

**Model:** Opus 4.8. **Files touched:** the two files matching `t1-l3-*.html` and `t1-l4-*.html`, plus `PROGRESS.md`. Nothing else.
**Purpose:** these two pages become the reference implementations for the entire L3 and L4 tiers. Every judgment call made here multiplies by seven. Read slowly, flag ambiguity, never guess silently.
**Prerequisite:** CLAUDE.md read in full. The approved t1-l1 pilot open as the anatomy reference.

---

## Step 0 — Reconnaissance (mandatory, before any edit; write it all to PROGRESS.md)

Session 4 established only this much: L3/L4 pages use a JS content-object + `data-s` attributes, not span pairs. Everything else is unknown. For **each** of the two files, document:

1. **Content locus.** Where does the visible text live — in HTML elements, or inside a JavaScript object the page renders from? If a JS object: map its shape (keys per section? per language? nested?). **The edit locus follows the content locus** — if prose lives in the JS object, surgical edits happen in the JS object, and the HTML skeleton stays untouched.
2. **Language mechanism.** How does VI↔EN switch — CSS visibility, or JS re-render? What is the localStorage key? What do `data-s` attributes select?
3. **Section inventory.** List every content section in source/render order, with its role: promise, when-to-use, the product block, anatomy/teaching, design notes, variations, build-your-own, repair/rudder, troubleshooting, anything novel.
4. **The product block.** L3 pages ship a *tool* and L4 a *companion* — the product is likely an **Instruction block** (custom-GPT instructions or a long system prompt), possibly multiple blocks. Locate each, note its element/object key. These are **budget-exempt and byte-identical forever** (CLAUDE.md rule 5).
5. **Copy mechanism.** Existing copy buttons? Which function, which ids, does it confirm per language?
6. **Footer + island id.** Existing footer components; the island id from the page's own hero (t1 → expect `tu-quang`, but read it, never assume).
7. **Minification.** Single-line or formatted? Determines anchor-based vs. line-based editing (always anchor-based if any doubt).

**Stop rule:** if the render mechanism makes any transformation below impossible without restructuring the page's JS (e.g., section order is hard-coded in a render loop that cannot be reordered by data alone), STOP, write the finding and 2 options to PROGRESS.md, and hand back. Restructuring render logic is a Yên decision, never a silent move.

## Step 1 — The anatomy mapping (decided; log via DECISIONS-APPEND)

This resolves the open question pending since Session 6. Default mapping from whatever sections exist to the three accordions:

| Accordion (labels identical to the pilot) | Absorbs these content types |
|---|---|
| **Hiểu sâu hơn / Understand it** | anatomy, teaching, theory, design notes, "why this works" |
| **Biến nó thành của bạn / Make it yours** | variations, customization, build-your-own, extension ideas |
| **Bánh lái / The rudder** | repair, troubleshooting, "when it drifts", limits & cautions |

**Rules:** a content type that is absent gets **no accordion — never invent content to fill one.** Two accordions, or one, is a correct outcome. A section that fits no category: leave it visible if short (≤ 60 words/language), else place it in the nearest accordion and flag `<!-- TODO-YEN: mapping check -->`. Novel L3/L4 section types (e.g., "setting up your GPT", step-by-step installation) that are *operational* — the reader needs them to use the product — stay **visible**: they are part of the action path, not teaching.

## Step 2 — The transformation (per page)

Apply the full coupled standard, adapted to the mechanism found in Step 0:

1. **Block 0 · benefit hook.** `Bài tập này giúp xử lý hay giảm nhẹ điều gì:` opener (VI; EN: `The friction here:`), 1–2 sentences, budget-exempt: name the felt situation, then the concrete relief. For L3/L4 the relief is *durable* — a tool you keep, a companion that remembers — let the hook say so. Drafted natively in VI first. Register: felt situation, never a personal failing; nautical-plain; zero game jargon. Both languages flagged `<!-- TODO-YEN: review -->`.
2. **Reorder to prompt-first.** Visible order: hook → name+promise → **the product block with its copy button + three try-it steps** → output-example slot (`<!-- TODO-YEN: example needed -->` if none exists) → when-to-use → operational sections if any → accordions → footer. If order lives in a JS array/object: reorder the data. If in HTML: cut/paste blocks byte-identical.
   **Three steps, L3/L4 variant** (draft VI natively per page, TODO-YEN): the L1 steps ("copy → paste → answer") assume a chat prompt; L3/L4 products may need "copy → create a new custom assistant / open your AI's instruction settings → paste as instructions → say the first line". Write the three steps from what the page's own setup text actually says.
3. **Accordions.** Per the Step 1 mapping, `<details class="deep">` closed by default — implemented in whichever layer the mechanism requires (HTML wrap, or a render-template change if content is JS-driven; if the latter, keep the change minimal and identical across both pilots).
4. **CSS.** Append `/* Phase-2 additions */` with `details.deep`, `.friction-line`, `.try-steps` (+ `.prompt-box`/`.prompt-copy` only if the page lacks a working copy mechanism). Suffix any colliding selector and log it.
5. **Copy button.** Keep the page's existing mechanism if it works and confirms per language; add the CLAUDE.md handler only if absent. Harden with the `execCommand` fallback (Session 7 lesson).
6. **Footer two-liner.** Map-back (`./t0-archipelago.html#island-{id-from-hero}`) + letter invitation, rendered through the page's own language mechanism.
7. **Light cut.** Trim filler, restatement, throat-clearing only. Complete sentences and double-word phrasing stay. Budgets are soft targets. Every cut sentence noted in PROGRESS.md (file + first words), so nothing vanishes unaccountably.

## Step 3 — QA (per page, before hand-back)

Full CLAUDE.md checklist, plus mechanism-specific checks:
- [ ] Toggle VI↔EN **through the JS path** twice; verify hook, steps, accordion summaries, copy confirmation, and footer all switch. Zero leakage either direction.
- [ ] Product block byte-identical (diff the extracted text against pre-edit).
- [ ] Accordions closed on load; open/close works after a language switch (re-render must not reset or break them).
- [ ] 375px: hook + product block reachable within one short scroll; no horizontal overflow.
- [ ] `git diff` — only the two named files + PROGRESS.md changed.

## Stop point — hand back for the Gate

Commit (`SPEC-09: L3+L4 pilots`). Hand Yên: (a) the Step-0 recon summary for both mechanisms, (b) the accordion mapping actually used per page (which sections went where, which accordions were omitted), (c) both hooks + steps VI/EN, (d) any TODO-YEN and judgment calls, (e) **one question maximum**. Then stop — touch nothing further.

## §Gate — Yên's 5-minute inspection (phone in hand)

- Seconds until you can press Copy on each page? Press it; paste; byte-identical?
- Toggle twice; watch the accordions survive the switch.
- Read both hooks aloud in VI. Site, or translation?
- Does the L3/L4 "three steps" variant match what you'd actually tell a beginner setting up a custom assistant?
- Verdict: `Approved — propagate.` or a single adjustment list. The template freezes on approval; SPEC-10 mirrors these two pages exactly.
