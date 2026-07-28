# RUN-ORDER — TONIGHT 28.07.2026 · Finish Phase 2 whole-site before the 29.07 presentation

**Goal:** by end of night, all 34 in-scope pages carry the coupled standard (benefit hook · prompt-first reorder · accordions · footer two-liner · light cut), t0 intro is within budget, the showcase + talking points exist, everything is committed, pushed, deployed, and phone-checked.

**Already done (do not touch again):** `index.html` (First Landing), all 8 L1 pages (full coupled standard + light cut + benefit hooks).

**Remaining:** 8 × L2 · 8 × L3 · 8 × L4 · `t0-archipelago.html` intro · showcase page · talking points · sweep + ship.

---

## Setup (Yên, once, 5 minutes — before any session)

1. On your local machine, delete the stale lock: remove the file `.git/HEAD.lock` inside the repo folder. Verify with `git status` that the repo responds. (Session A+B light-cut edits from earlier today are saved but uncommitted since `7c0b010` — the first session tonight commits them.)
2. Confirm `CLAUDE.md`, `DECISIONS.md`, `PROGRESS.md`, and all SPEC files (existing SPEC-01–08 + tonight's SPEC-09, SPEC-10, DECISIONS-APPEND) sit in the repo root.
3. Append the contents of `DECISIONS-APPEND_28.07-evening.md` to `DECISIONS.md` (or let Session 1 do it — Step 0 of Session 1 covers this).
4. Open Claude Code in the repo folder. Phone within reach for gates.

## Model routing

| Work | Model | Why |
|---|---|---|
| Session 1 catch-up commit + L2 tier (2 sessions) | Sonnet 4.6 | Known mechanism family, mechanical mirroring |
| t0 intro cut | Opus 4.8 | One page, high blast radius, budget prose surgery |
| **SPEC-09 pilots (t1-l3 + t1-l4)** | **Opus 4.8** | Unread mechanism; the template every later page copies |
| SPEC-10 propagation (4 sessions) | Sonnet 4.6 | Mirroring an approved reference |
| Showcase + talking points (SPEC-07) | Opus 4.8 | Presentation-facing copy |
| Final sweep + ship (SPEC-08 + supplement below) | Sonnet 4.6 | Checklist execution |

## Precedence rule (log it in DECISIONS via the APPEND file)

Existing SPEC-04–08 were written before the 28.07 beginner test. Where their text conflicts with the 28.07 change requests (light cut supersedes deep cut · Block 0 is a budget-exempt benefit hook · accordion+reorder always travel together), **the change requests win**. Claude Code reads each existing spec fully, applies it *as amended*, and notes each amendment applied in PROGRESS.md.

---

## The sequence

| # | Session | Feed Claude Code | Yên inspects after | Gate |
|---|---|---|---|---|
| 1 | Catch-up + L2-A | `Read CLAUDE.md, PROGRESS.md, DECISIONS-APPEND_28.07-evening.md (append it to DECISIONS.md), then commit the uncommitted Session A/B light-cut work. Then read SPEC-06 fully; if it prescribes the coupled treatment for L2 pages, execute its first batch (t1–t4-l2) as amended by the 28.07 change requests; if it prescribes anything else, apply SPEC-10 §Per-page algorithm to t1–t4-l2 instead.` | Skim 1 L2 page at phone width | Hooks read true in VI (async — clear TODO-YEN later) |
| 2 | L2-B | `Continue: same treatment on t5–t8-l2. Close with the 8-hook L2 table in PROGRESS.md.` | — | async |
| 3 | t0 intro | `Read SPEC-05 fully, execute as amended (light-cut discipline; intro ≤ 200 visible words per language is now a soft target — keep complete sentences).` | t0 on phone: intro short, map JS untouched, marking still works | **Hard gate: the map must still mark landmarks** |
| 4 | **Pilots** | `Read SPEC-09_l3-l4-pilots.md and execute it. Opus. Stop exactly at its stop point.` | Both pilot pages, phone width, checklist in SPEC-09 §Gate | **Hard gate: approve or adjust once → template frozen** |
| 5 | Propagate A | `Read the approved pilots + SPEC-10, execute Session A (t2–t5-l3).` | — | async |
| 6 | Propagate B | `Continue SPEC-10 Session B (t6–t8-l3).` | Spot-check 1 page | async |
| 7 | Propagate C | `Continue SPEC-10 Session C (t2–t5-l4).` | — | async |
| 8 | Propagate D | `Continue SPEC-10 Session D (t6–t8-l4). Close with the full 14-hook table.` | Spot-check 1 page | async |
| 9 | Showcase | `Read SPEC-07 fully, execute as amended. The showcase shows one L1 before/after pair PLUS a one-screen "the path for the rest" panel describing the full-ladder rollout now live.` | The showcase page + talking points | Yes/no |
| 10 | Sweep + ship | `Read SPEC-08 fully, execute as amended, then run the Ship Supplement in RUN-ORDER-TONIGHT.md.` | Phone QA below | **Ship** |

Between sessions 4→5 nothing else can run — the gate is the only serial point. Keep that inspection to 5 minutes: approve, or list adjustments **once** (Gate B rule).

## Ship Supplement (session 10, after SPEC-08)

1. `git add -A && git commit` (message per CLAUDE.md), then `git push origin main --tags` — this is the batched push Yên deferred in Session 8; it carries `phase2-structural` plus tonight's commits.
2. Vercel auto-redeploys from the push. If the repo→Vercel hook is not confirmed, fall back to the same-name GitHub web upload ritual for changed files (list them from `git diff --name-only phase2-structural..HEAD`).
3. Grep audit: `grep -ril "sanofi" *.html` — report any hits to Yên (open question #3; decide neutralize now or after 29.07).
4. Confirm zero pages carry unstyled `<details>` (the Session-4 defect class): grep every touched file for `details.deep` CSS presence where `class="deep"` markup exists.

## Yên's phone QA (after deploy, 10 minutes)

- Walk the lighthouse path end to end: Harbor → First Landing copy → t1 beach → t1-l2 → t1-l3 → t1-l4 → back to map → mark the landmark. This is the demo walk for tomorrow — rehearse it as you QA it.
- Spot-check one page per tier on a second island (e.g., t4-l2, t6-l3, t8-l4): toggle VI↔EN twice, open/close accordions, press Copy.
- Send one test letter through the form.
- Read three friction hooks aloud in Vietnamese. Site, or translation? Flag any that fail — they are one-line fixes tomorrow morning.

## Cut lines (if the night runs short)

The order above means every stopping point ships coherent. Priority if forced to choose: **(1)** L2 + t0 + showcase (the demo path and deliverables) — sessions 1–3 + 9–10; **(2)** L3 tier complete (sessions 4–6) so at least the ladder *deepens*; **(3)** L4. A half-done tier is fine: transformed pages are self-contained; untransformed pages still work as before. Never cut session 10 — an unshipped perfect night loses to a shipped good one.

## TODO-YEN policy tonight

Flags are HTML comments — invisible live, safe to ship. Tonight ships with flags in place; Yên clears them tomorrow morning (the propagation sessions collect every drafted line into review tables in PROGRESS.md, so the sweep is one sitting).

## Honest load estimate

Ten sessions ≈ 4–6 hours of Claude Code runtime + your two hard gates + final QA. Tight and real. The anti-fatigue rules hold *within* each session (batch cap, one-touch-per-file, PROGRESS close); tonight stacks sessions, it never enlarges them.
