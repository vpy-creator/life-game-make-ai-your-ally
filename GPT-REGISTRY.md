# GPT-REGISTRY — the one place that knows which assistants are alive

**Purpose.** The L2 tier ships eight Custom GPTs. Before this file existed, nothing in the repo recorded which ones had been created or where they lived — which is how `t7` and `t8` came to ship a button pointing at `PASTE-GPT-LINK-HERE` and serving a 404 to every visitor who pressed it. This file is the state that was missing.

**The rule.** A link reaches an HTML page only after it appears in the table below. The table is the source; the pages are the copy.

**Owner:** Yên (the GPTs live under her ChatGPT account).
**Operating record:** `GPT-BUILD-KIT.html` — real names, frozen Instructions, starters, capabilities, live links, per assistant.

---

## Status — 03.08.2026 · **8 / 8 built · 8 / 8 wired**

| # | GPT name as published | Page it serves | Built | Wired | Public link |
|---|---|---|---|---|---|
| 1 | Weekly Preview Builder · Life Game | `t1-l2-weekly-preview-builder.html` | ✅ | ✅ | https://chatgpt.com/g/g-6a70a441d4508191a52244451e2018b6-weekly-preview-builder-life-game |
| 2 | Difficult Conversation Rehearsal Room | `t2-l2-difficult-conversation-rehearsal-room.html` | ✅ | ✅ | https://chatgpt.com/g/g-6a58f114b644819180588754f7e4ee8a-difficult-conversation-rehearsal-room |
| 3 | Trợ lý chuyển hoá Tiếng nói bên trong | `t3-l2-self-talk-transcriber.html` | ✅ | ✅ | https://chatgpt.com/g/g-6a70a6c31bb88191bc78c2806a875766-tro-ly-chuyen-hoa-tieng-noi-ben-trong |
| 4 | Trợ lý Thiết kế Buổi tối thương yêu | `t4-l2-love-evening-designer.html` | ✅ | ✅ | https://chatgpt.com/g/g-6a70a8d054c08191bae7df3faadb7f25-tro-ly-thiet-ke-buoi-toi-thuong-yeu |
| 5 | Máy Dò Va Chạm Giá Trị | `t5-l2-values-collision-detector.html` | ✅ | ✅ | https://chatgpt.com/g/g-6a70aa62b1dc81919c83b8524423b8df-may-do-va-cham-gia-tri |
| 6 | Bản Đồ 'Tìm Một Phút Xanh' | `t6-l2-green-minutes-map.html` | ✅ | ✅ | https://chatgpt.com/g/g-6a70abc3e6888191bfe0e46c3f07e4af-ban-do-tim-mot-phut-xanh |
| 7 | Máy Chiết Xuất Từ Sách Ra Thực Hành | `t7-l2-book-to-practice-extractor.html` | ✅ | ✅ | https://chatgpt.com/g/g-6a70ad20e6108191b31f47f85f11c811-may-chiet-xuat-tu-sach-ra-thuc-hanh |
| 8 | Ra-đa Dò Cơ Hội | `t8-l2-opportunity-radar.html` | ✅ | ✅ | https://chatgpt.com/g/g-6a70adf9659c81918492e12fae05fc2e-ra-da-do-co-hoi |

Page H1 now matches the published GPT name on all eight — see *Resolved · the naming drift* below.

**Remaining step: upload the eight L2 files, `index.html`, and `t0-tool-directory.html` to GitHub so Vercel deploys them.** Until that happens all of today's changes live only on the local disk.

---

## Resolved · the naming drift

Four assistants carried a published name different from the H1 of the page that linked to them. Yên chose: **rename the four page H1s to match the GPTs.** Closed 03.08.2026 —

| Page | Old H1 | New H1 (now matches the GPT) |
|---|---|---|
| `t3-l2-self-talk-transcriber.html` | Người Chép Lại Tiếng Nói Bên Trong | Trợ lý chuyển hoá Tiếng nói bên trong |
| `t4-l2-love-evening-designer.html` | Người Thiết Kế Buổi Tối Thương | Trợ lý Thiết kế Buổi tối thương yêu |
| `t6-l2-green-minutes-map.html` | Bản Đồ Phút Xanh | Bản Đồ 'Tìm Một Phút Xanh' |
| `t8-l2-opportunity-radar.html` | Ra-đa Cơ Hội | Ra-đa Dò Cơ Hội (4 body mentions updated, plus the `<title>` tag) |

Checked and confirmed clean: `t0-archipelago.html`'s `tools` dictionary stores only the English tool name (e.g. "Self-Talk Transcriber") in both its VI and EN blocks — the old Vietnamese H1s never appeared there, so the map needed no edit. `t0-tool-directory.html` and `GPT-BUILD-KIT.html` did carry the old names (baked in at generation time) and were patched to match.

---

## Where each GPT's specification lives

There is no separate spec file per assistant. Each GPT's specification is the frozen Instructions block inside its own L2 page, sha256-guarded by `tools/l2-prompt-baseline.txt`:

- `t1`–`t6`: `<pre id="prompt-vi">` / `<pre id="prompt-en">` (identical content, English by design)
- `t7`, `t8`: `<pre id="inst-vi">` / `<pre id="inst-en">`

`GPT-BUILD-KIT.html` is a mechanical extraction of those blocks plus the three fields the pages never carried — name, description, capability toggles. **Editing the kit does not edit the pages.** If an Instructions block genuinely needs to change, change it in the page, run `perl tools/verify-l2.pl baseline` to re-freeze, regenerate the kit, and update the GPT in ChatGPT to match.

**Description drift, accepted:** Yên rewrote all eight Vietnamese descriptions directly in ChatGPT. The kit's Vietnamese description field holds Claude's superseded draft and is marked as such; ChatGPT holds the true text. The English descriptions are unchanged and match. Descriptions appear only on the ChatGPT card and never on the site, so the drift carries no user-facing cost.

---

## Settings that apply to every one of the eight

- **Sharing:** *Anyone with the link*.
- **Capabilities:** all OFF, with two exceptions — `Trợ lý Thiết kế Buổi tối thương yêu` and `Ra-đa Dò Cơ Hội` need **Web browsing ON**.
- **Instructions language:** English, deliberately. The final rule of every block binds the assistant to the user's own language, Vietnamese included. Translating the block would break that mechanism.
- **Conversation starters:** four per GPT, Vietnamese set.

---

## Log

- `2026-08-03` — Registry created. Audit found **zero built GPTs** across the whole site. `t7-l2` and `t8-l2` carried `href="PASTE-GPT-LINK-HERE"`, which resolved relative and returned 404 on the deployed site; both were changed to `href="#build" data-gpt-slot="pending"` as a safe interim. `t1`–`t6-l2` never promised a ready-built assistant, so they never broke — they also never offered a door.
- `2026-08-03` — Decision: **all eight** get a ready-built Custom GPT and a working link. Platform: **Custom GPT only** (Claude Projects have no public share link and cannot honour a "ready-built" promise).
- `2026-08-03` — **All eight built by Yên.** Four published under Vietnamese names differing from their page H1s; logged above as an open item.
- `2026-08-03` — **All eight wired** per SPEC-12. `t1`–`t6` gained a *Lối 1 · Dùng trợ lý dựng sẵn* panel with the live link; their section heading became *Ba lối lên Đường Mòn* and the old paths renumbered to *Lối 2 · Tự dựng Custom GPT* and *Lối 3 · Claude Project*. `t7`, `t8` had the interim `#build` anchor replaced with the live link. Every link carries `target="_blank" rel="noopener"`. `verify-l2.pl all` → **[PASS] on all eight**; span balance held; render and language-toggle checked at 1000px and 375px with no leakage.
- `2026-08-03` — **Naming drift resolved.** Yên chose to rename the four page H1s to match their published GPT names, rather than rename the GPTs. Patched into the four L2 pages, `t0-tool-directory.html`, and `GPT-BUILD-KIT.html`. `verify-l2.pl all` still **[PASS] ×8** afterward — the rename touched only H1/title/body prose, never the frozen Instructions blocks.
- `2026-08-03` — **`t0-tool-directory.html` shipped** (new page — the flat, filterable list of all 33 tools, grouped by island). `index.html` gained an introduction and link to it. All 33 tool pages gained a matching "Danh mục công cụ · Tool directory" link beside their existing map-back link, across the three footer markup families found on the site (`.backlink` anchor, `p.backlink` wrapper, `.arch-mapback` div) — one insertion per file, verified 33/33. `t8-l4b-rebundle-studio.html` (absent from the map's own data, reachable today only via a link inside `t8-l4a`) is included in the directory as a second Biến Thông lighthouse. **Not yet deployed** — see the file list below.
