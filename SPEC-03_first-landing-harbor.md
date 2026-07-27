# SPEC-03 · First Landing — `index.html` (the Harbor)

**Prerequisite:** SPEC-01 approved (the prompt-box component is proven there). Runs independently of SPEC-02.
**Files touched:** exactly one — `index.html`. Plus `PROGRESS.md`.
**Nature of the change:** one new block inserted above the existing essay. The essay *"Vì sao có hành trình này / Why this journey exists"* and everything below it stay intact, in place, unabridged. Nothing on this page is shortened, moved, or rewritten.

---

## Step 0 — Read before cutting

Open `index.html`. Confirm the language-toggle pattern (it should match the tool pages; verify rather than assume). Locate the exact insertion point: after the page's title/header block (*Bến Cảng / The Harbor* + its intro paragraph), before the `○ Vì sao có hành trình này` heading.

## Step 1 — The block (copy is frozen at Gate A; insert verbatim)

Structure: eyebrow label → two short lines → prompt box with copy button → one closing line. Rendered through the page's VI/EN mechanism. Wrap it in a `.highlight`-style container (bg `#f7ead4`, 1px `#cfdee6` border, radius 10px) so it reads as the page's single action moment.

**VI:**

> **○ LẦN CẬP BỜ ĐẦU TIÊN · 60 GIÂY**
>
> Khoan đọc tiếp. Chép đoạn dưới đây, dán vào một AI chat bất kỳ, bấm Enter.
> Sáu mươi giây nữa bạn sẽ có một thứ mang về được — rồi hẵng quay lại đọc phần còn lại.
>
> [prompt box + nút **Chép**]
>
> Câu này lấy từ Bãi Cát của một hòn đảo trong quần đảo. Còn ba mươi mốt công cụ nữa đang đợi.

**EN:**

> **○ YOUR FIRST LANDING · 60 SECONDS**
>
> Hold off on reading. Copy the block below, paste it into any AI chat, press Enter.
> Sixty seconds from now you will have something to take home — then come back for the rest.
>
> [prompt box + **Copy** button]
>
> This one comes from the Beach of one island in the archipelago. Thirty-one more tools are waiting.

**Prompt text (frozen; both languages inside one box, VI shown in VI mode, EN in EN mode):**

VI:
```
Tôi sẽ kể ra mọi việc đang chiếm chỗ trong đầu tôi lúc này. Hãy hỏi tôi từng câu một cho đến khi tôi kể hết, rồi xếp chúng thành ba nhóm: Làm hôm nay · Hẹn ngày · Buông. Chỉ hỏi thôi, đừng khuyên.
```

EN:
```
I'm going to list everything taking up space in my head right now. Ask me one question at a time until I've emptied it out, then sort the list into three groups: Do today · Schedule · Let go. Just ask — no advice.
```

## Step 2 — CSS and script

Append the `/* Phase-2 additions */` prompt-box CSS and the copy script from CLAUDE.md (skip any rules the Harbor's `<style>` already covers). The copy button copies the prompt of the *currently displayed language* — wire `data-copytarget` to switch with the language mode, or use two paired buttons following the page's existing VI/EN pattern, whichever is cleaner in this page's mechanism.

## Step 3 — Verify

- At 375px width: the eyebrow, first line, and the top of the prompt box appear within the first two screenfuls; the essay begins below the block undisturbed.
- Language toggle: no leakage in either direction, including inside the prompt box and the copy confirmation.
- `git diff` shows additions only — zero deletions, zero modified lines outside the insertion and the `<style>`/script appends.
- Copy button delivers the correct language's prompt to the clipboard in both modes.

## Step 4 — Hand back for inspection

PROGRESS.md + report: the insertion point chosen, the toggle wiring decision (single switching box vs. paired), and confirmation of the git-diff additions-only check. One question maximum.
