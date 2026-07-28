# CLAUDE.md — Archipelago Journey · Standing Rules for Claude Code

This file governs every session in this repository. Read it fully before touching any file. These rules come from the project's DESIGN-BRIEF.md (Gate A, locked 27.07.2026) and from hard lessons in Phase 1. Breaking them reproduces the failure that cost four full rebuilds.

## What this project is

A live bilingual (Vietnamese/English) learning site teaching beginners to use AI: 38 flat, standalone HTML files, deployed via GitHub → Vercel at https://life-game-make-ai-your-ally.vercel.app/. No backend, no build step, no framework. Every page carries its own inline CSS and its own language-toggle JavaScript.

Structure: `index.html` (the Harbor) → `t0-archipelago.html` (the map) → 8 themes × 4 levels of tool pages (`t{1-8}-l{1-4}-*.html`).

## The five iron rules

1. **Surgical edits only. Never regenerate a file.** Edit the specific blocks a spec names; leave every other byte untouched. Full-file regeneration is the Phase 1 failure mode and is forbidden even when it seems faster.
2. **File names are frozen. Links are relative and final.** Never rename existing files, never add absolute URLs, never restructure directories. New files may be *added* only when a spec explicitly creates one.
3. **Preserve the language-toggle mechanism exactly.** The site uses `html[data-lang]` + per-span classes, localStorage key `lg.harbor.lang`. **Class conventions are per-file: L1 pages use `.vi`/`.en`; L2 pages use `.lv`/`.le`.** New content in a file uses that file's convention. After editing, verify both directions: no EN visible in VI mode, none reversed.
4. **Preserve the existing inline CSS skeleton.** Add only the rules a spec provides, at the end of the page's `<style>`, marked `/* Phase-2 additions */`. **Some L2 files are minified to two giant lines** — edit them by anchored string edits, never by line number. For L2 structural work follow **The L2 protocol** below: additive/in-place edits only, never section relocation, and the verifier gate before any browser check.
5. **Prompts and Instruction blocks are product, not prose.** They keep full text unless a spec says otherwise. Word budgets never apply to them.

## Word budgets (per language, locked at Gate A)

| Page type | Visible | Total |
|---|---|---|
| Harbor / map intro | ≤ 200 | ≤ 500 |
| L1 | ≤ 300 | ≤ 750 |
| L2 | ≤ 400 | ≤ 900 |

Reading test: the visible layer reads aloud in ≤ 90 seconds. Prompts/Instructions exempt.

## Rewrite register (when a spec calls for new or cut prose)

- Vietnamese drafted natively first; English follows. Word-for-word translation in either direction is a defect.
- Warm, plain, nautical — the site's established voice. One light, human line per page maximum; playfulness is texture, never volume. Test for every light line: would you show it to a room of 30 HR professionals?
- English game vocabulary stays out of Vietnamese copy. No villain personification.
- Every VI sentence Claude drafts gets `<!-- TODO-YEN: review VI -->` until Yên clears it.

## Visual constants (do not deviate)

Palette anchors: background `#eaf1f6` / `#f6fafc`, ink `#22323e` / `#33454f`, amber accent `#d99a44`, deep amber `#b97a1f`, hairline `#cfdee6`. Never `#ffffff`, never dark sections, never blue/purple/neon.
Headings: Playfair Display, weight ≤ 700. Body: Candara / Segoe UI, line-height ≥ 1.8 (Vietnamese diacritics clip below that). Symbols are text characters (○ → ↗ ⟳ ·), never emoji.

## New shared components (use these exact rules when a spec calls for them)

```css
/* Phase-2 additions */
.prompt-box { background:#f6fafc; border:1px solid #cfdee6; border-left:3px solid #d99a44;
  border-radius:0 10px 10px 0; padding:1.3rem 1.5rem; margin:1.4rem 0;
  font-family:'Candara','Segoe UI',sans-serif; font-size:17px; line-height:1.8; white-space:pre-wrap; }
.prompt-copy { min-height:48px; border-radius:9px; background:#d99a44; color:#f6fafc;
  border:1px solid #d99a44; font-weight:600; padding:.7rem 1.6rem; cursor:pointer;
  font-family:'Candara','Segoe UI',sans-serif; font-size:16px; }
.prompt-copy:hover { background:#b97a1f; }
.friction-line { font-size:15px; letter-spacing:.3px; color:#b97a1f; margin-bottom:1rem; }
details.deep { border:1px solid #cfdee6; border-radius:10px; background:#f6fafc;
  padding:0; margin:1.2rem 0; }
details.deep summary { cursor:pointer; padding:1rem 1.4rem; font-family:'Playfair Display',Georgia,serif;
  font-size:19px; color:#22323e; list-style:none; }
details.deep summary::before { content:"→ "; color:#d99a44; }
details.deep[open] summary::before { content:"↗ "; }
details.deep .deep-body { padding:0 1.4rem 1.2rem; }
```

Copy-button behaviour (vanilla, no dependency):

```html
<button class="prompt-copy" data-copytarget="promptText1"
  data-done-vi="Đã chép ✓" data-done-en="Copied ✓">…</button>
<script>
document.querySelectorAll('.prompt-copy').forEach(function(btn){
  btn.addEventListener('click', function(){
    var t = document.getElementById(btn.dataset.copytarget);
    navigator.clipboard.writeText(t.textContent.trim()).then(function(){
      var old = btn.textContent;
      btn.textContent = btn.dataset.doneVi || 'Đã chép ✓'; /* spec: pick per current language mode */
      setTimeout(function(){ btn.textContent = old; }, 2000);
    });
  });
});
</script>
```

Adapt the "done" label to the page's actual language-toggle pattern (rule 3): render both labels through the same VI/EN mechanism the page uses, so the confirmation appears in the reader's current language.

## The L2 protocol — transform the eight L2 pages fast and without incident

L2 is where Phase-1's ghost is loudest: the pages are dense and most are minified, so a human can't eyeball the diff. That single fact — *un-reviewable diff*, not *impossible edit* — is what stalled the tier. This protocol removes the risk mechanically. Follow it exactly.

**First, confirm the family** (`grep 'class="lv"' <file>`):

- **Family A — minified (`t1`–`t6-l2`):** `.lv`/`.le` spans, `body[data-lang]`, eight `<section>`s packed into two ~9,000-char lines, Instructions in `<pre id="prompt-vi/-en">`. Edit only by anchored string edits, never by line number.
- **Family B — pretty-printed (`t7`, `t8-l2`):** `.vi`/`.en` spans, `html[data-lang]`, one `<h2>` per section, lines ≤ 850 chars, Instructions in `<pre id="inst-vi/-en">` plus a `frame-vi/-en` block. These read and edit exactly like an L1 pilot page, with human-readable diffs. **No special handling — do these two first; they are easy wins that prove the L2 anatomy on real content.**

**The only safe primitives on a minified file. Every SPEC-06 requirement is an *additive* or *in-place* edit — never a relocation:**

| Requirement | Safe primitive |
|---|---|
| Block-0 friction hook | Insert one `.lv`+`.le` pair right after the hero name. Additive. |
| Light cut (SPEC-04 method) | Replace the *inner text* of a matched `<span class="lv">…</span>` / `…"le"`. Structure untouched. |
| Build + Instructions kept high | Already sits right after the hero. The product `<pre>` is **never moved and never edited.** |
| Collapse a deep section | Insert `<details class="deep"><summary>…</summary>` immediately before the target `<section>`'s `<h2>` (anchored on its unique heading text) and `</details>` immediately after that section's `</section>`. Two-point additive wrap; the section's bytes never move. |
| Footer two-liner | Insert before the existing footer. Additive. |

**Forbidden on a minified line:** cut-and-paste relocation of a `<section>` — the single edit most likely to tear a boundary you can't see. You will not need it: the deep material (anatomy, design-notes, rudder, build-your-own) is already the *trailing run* of sections, so collapsing it in place delivers a prompt-first page with zero relocation. If a different visual order is ever genuinely required, achieve it with CSS (`main{display:flex;flex-direction:column}` + `order:`), never by moving bytes.

**The gate that replaces the un-reviewable diff.** After editing any L2 file, and before the browser check, run:

```bash
perl tools/verify-l2.pl <file>
```

It must print **[PASS]**. The script hashes the frozen Instructions/framing `<pre>` blocks (rule 5), checks `.lv`/`.le` (or `.vi`/`.en`) span balance, confirms every `details.deep` is closed by default, and checks `<section>`/`<details>`/`<pre>` tag balance — it reads the 9,000-char diff a human can't. A machine `[PASS]` is the precondition; the browser check is then only for design and language-leakage, not corruption-hunting. Product `<pre>` blocks are frozen in `tools/l2-prompt-baseline.txt`; regenerate it (`perl tools/verify-l2.pl baseline`) **only** after a prompt change Yên has explicitly approved.

**Sequence (the same pilot-gate discipline that worked for L1):** transform **`t1-l2` as the single pilot** → verifier `[PASS]` → Yên browser-checks it → freeze it as the L2 reference → propagate the identical primitive set to `t2`–`t6-l2`; do `t7`/`t8-l2` as L1-style edits. One design decision belongs to the pilot, not a silent guess: on `t1-l2` the two leading explanatory sections ("what this assistant does" / "why an assistant, not a prompt") either stay as a short light-cut visible intro **or** get wrapped — in place — in their own closed accordion. Recommend wrapping in place (keeps the visible layer prompt-first with zero relocation); confirm at the pilot gate.

## Session discipline

- Open every session by reading `PROGRESS.md` (create it at repo root on first session if absent).
- Close every session by appending three lines to `PROGRESS.md`: **Done** / **Next** / **Open questions**. Dates in DD.MM.YYYY.
- **Close every session with a git commit** — message `SPEC-0X Session Y: [one line]`. This is the permanent version archive; every state of every file stays recoverable via `git show <commit>:<file>`. Never rewrite history, never force-push, never delete tags.
- One file is touched at most once per session. Batch limit: 4–6 pages, then stop.
- Anything you are uncertain about becomes a written question in PROGRESS.md, never a silent guess. This applies doubly to Vietnamese copy: flag any VI sentence you drafted yourself with `<!-- TODO-YEN: review VI -->`.

## Per-page QA (run before declaring a page done)

- [ ] Prompt visible without scrolling at 375px width; Copy button works and confirms in the correct language.
- [ ] Friction line present, ≤ 12 words per language.
- [ ] All `details.deep` closed by default; open/close works.
- [ ] Language toggle clean in both directions.
- [ ] Map-back footer line present and links relatively.
- [ ] File name unchanged; all links relative; nothing outside the spec's named blocks was modified (`git diff` confirms).
- [ ] **(L2 only)** `perl tools/verify-l2.pl <file>` prints `[PASS]` before the browser check.
