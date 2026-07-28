# tools/ — the L2 safety net

`verify-l2.pl` is the mechanical gate that makes editing the dense L2 pages safe. Six of
the eight L2 files are minified into two ~9,000-character lines; a human cannot eyeball
that diff, and that — not the difficulty of the edit itself — is what stalled the L2 tier.
This script reads the diff a human can't.

**Requirements:** Perl (present on this machine: `perl -v`). No install, no dependencies —
uses only core `Digest::SHA`.

## Use

```bash
# verify one file you just edited (must print [PASS] before the browser check)
perl tools/verify-l2.pl t1-l2-weekly-preview-builder.html

# verify all eight
perl tools/verify-l2.pl all

# regenerate the frozen prompt baseline — ONLY after a prompt change Yên approved
perl tools/verify-l2.pl baseline
```

## What it checks

- **Product `<pre>` byte-identity.** The Instructions / framing blocks (`prompt-*` on
  t1–t6, `inst-*` + `frame-*` on t7/t8) are hashed against `l2-prompt-baseline.txt`.
  Any change fails — this enforces iron rule 5. Editable `example-*` blocks are excluded.
- **Language-span balance.** `.lv`=`.le` (t1–t6) or `.vi`=`.en` (t7/t8). A broken pair fails.
- **Accordions closed by default.** Every `<details class="deep">` must have no `open`.
- **Tag balance.** `<section>`, `<details>`, `<pre>` open/close counts must match — a torn
  boundary on a minified line fails here.
- **Rough word total** per file (a coarse budget signal; never fails the run).

`[PASS]` is the precondition for shipping, not the whole story: it proves nothing is
*corrupted*. The browser check still owns *design* and *language-leakage in both directions*.

## Files

- `verify-l2.pl` — the checker.
- `l2-prompt-baseline.txt` — frozen sha256 of every product `<pre>` block, captured while
  the files were pristine. Committed. Do not hand-edit; regenerate only via the `baseline`
  command after an approved prompt change.
