# SPEC-05 · The Door — `index.html` + `t0-archipelago.html` intro to budget

**Goal:** the two highest-traffic surfaces reach **≤ 200 visible / ≤ 500 total per language.** The First Landing block (already live, copy frozen) stays untouched at the top.
**Files touched:** two — `index.html`, `t0-archipelago.html` (intro text only; the map itself, its LINKS object, and all marking logic are out of bounds). Plus `PROGRESS.md`.
**Caution:** `t0-archipelago.html` is JS-driven and the site's highest-blast-radius file. Read it fully, identify exactly where intro prose ends and map machinery begins, and log that boundary before cutting. Uncertainty → stop and ask.

---

## `index.html` — the Harbor

1. **Untouchable:** the First Landing block, verbatim.
2. **The essay** (*Vì sao có hành trình này* and siblings): compress to one visible paragraph per language carrying its heart — the fish/rod line survives; it is the site's best sentence. The full remaining essay moves intact into one `<details class="deep"><summary>Đọc trọn câu chuyện / Read the whole story</summary>` — its words count toward *total*, so trim inside the toggle as needed to reach ≤ 500.
3. **One instruction, stated once, visible:** *Bắt đầu từ Bãi Cát của bất kỳ hòn đảo nào (L1). / Start on any island's beach (L1).* Link to `./t0-archipelago.html`.
4. Footer, letter link, toggle mechanism: untouched.

## `t0-archipelago.html` — the map intro

1. Cut the intro prose above/around the map to ≤ 200 visible per language: what this map is, the one instruction (start at any beach), and the marking promise (*the map remembers your voyage — on this device, honestly*). Everything else: collapse behind one `details` or delete with a log entry.
2. **Out of bounds:** the map rendering, LINKS object, localStorage marking logic, lighthouse mechanic, export/import. `git diff` must show zero changes inside script blocks.

## QA

- Both pages: visible count ≤ 200 per language · First Landing intact byte-identical (index) · map fully functional — open the page, toggle language, mark one landmark, watch it persist, unmark it (t0).
- Phone check at 375px: Harbor shows First Landing + one paragraph + one instruction within two screenfuls.

## Hand back

Word counts before → after, both pages, both languages. The intro/machinery boundary you identified in t0. Everything deleted, logged by one line each. One question maximum.
