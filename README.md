# Naadi — the civic pulse of India

The AP government runs citizen grievances over WhatsApp today. This replaces that with two
proper apps — **a citizen app and an officials portal** — and keeps a permanent public record
of who reported what, who fixed it, and who ignored it.

> 👋 **New here, or new to GitHub?** Start with **[GETTING-STARTED.md](GETTING-STARTED.md)**.

> 🔒 **Private repo.** Please don't make it public or share it outside the family — how this project is *framed* affects whether it survives. See `product/steering/horizons.md` §5.

## 1. See it first

Everything starts from **`index.html`** — pitch deck on the left, product mockups on the right.

> ⚠️ Clicking an `.html` file *on github.com* shows you the source code, not the page. GitHub never renders HTML from a repo. Use either option below instead.

**Option A — in your browser, nothing to install.** On the repo page: **`< > Code` → `Codespaces` → `Create codespace on develop`**. It boots, starts a web server automatically, and pops open the preview. The forwarded port is private — only you, as a collaborator, can reach it.

**Option B — on your machine.**

```bash
git clone https://github.com/csamprajan/naadi.git && cd naadi
open index.html          # macOS   (Linux: xdg-open · Windows: start)
```

Or serve it: `python3 -m http.server 8080` → <http://localhost:8080>

## 2. Then read, in this order

| # | File | Why |
|---|------|-----|
| 1 | `product/steering/vision.md` + `problem.md` | What this is — and what it deliberately is **not** |
| 2 | `product/steering/design/MLP.md` | What ships first, and the 8-week sequence |
| 3 | `product/steering/design/` | Feature set, flows, domain model, technical blocks |

## 3. Start coding

Branch `feature/<name>` off `develop`. Flow: `feature/*` → `develop` → `review` → `stable`. See [CONTRIBUTING.md](CONTRIBUTING.md).

**Phase 1 — the whole job right now: build the screens.** They're already designed; the mockups are the spec. Start in [`engg/frontend/citizen-app/`](engg/frontend/citizen-app/) and read [`engg/README.md`](engg/README.md) first.

Fake all the data. No backend, no login, no uploads. The goal is something you can hold and tap through.

**Phase 2 — later, ignore for now:** real identity (Aadhaar + zero-knowledge proofs), the tamper-evident record, the Go backend. Specced in `product/steering/design/` if you're curious, but starting there will only slow you down.

Questions → Chaitanya.
